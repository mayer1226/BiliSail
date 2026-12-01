import 'dart:async';

import 'package:bilisail/features/translation/application/content_translation_service.dart';
import 'package:bilisail/features/translation/data/google_content_translator.dart';
import 'package:bilisail/features/translation/domain/content_translator.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Translator implements ContentTranslator {
  final calls = <String>[];
  final gates = <Completer<String?>>[];
  String? Function(String text)? answer;
  var active = 0;
  var peak = 0;

  @override
  Future<String?> translate(String text, {required String target}) async {
    calls.add('$target:$text');
    active++;
    if (active > peak) peak = active;
    try {
      if (answer != null) return answer!(text);
      final gate = Completer<String?>();
      gates.add(gate);
      return await gate.future;
    } finally {
      active--;
    }
  }
}

void main() {
  test('only text with Chinese characters needs translation', () {
    expect(needsTranslation('今晚的故事'), isTrue);
    expect(needsTranslation('Hello 世界'), isTrue);
    expect(needsTranslation('Hello 123 😀'), isFalse);
  });

  test('skips the network for text without Chinese characters', () async {
    final translator = _Translator();
    final service = ContentTranslationService(translator);
    expect(await service.translate('Hello', 'vi'), isNull);
    expect(translator.calls, isEmpty);
  });

  test('caches results and shares identical in-flight requests', () async {
    final translator = _Translator()..answer = (text) => 'T($text)';
    final service = ContentTranslationService(translator);
    final results = await Future.wait([
      service.translate('你好', 'vi'),
      service.translate(' 你好 ', 'vi'),
    ]);
    expect(results, ['T(你好)', 'T(你好)']);
    expect(translator.calls, ['vi:你好']);
    expect(service.cached('你好', 'vi'), 'T(你好)');
    expect(service.cached('你好', 'en'), isNull);
    expect(await service.translate('你好', 'vi'), 'T(你好)');
    expect(translator.calls, hasLength(1));
  });

  test('limits concurrent requests and drains the queue', () async {
    final translator = _Translator();
    final service = ContentTranslationService(translator, maxConcurrent: 2);
    final futures = [
      for (var i = 0; i < 5; i++) service.translate('文$i', 'en'),
    ];
    await Future<void>.delayed(Duration.zero);
    expect(translator.calls, hasLength(2));
    while (translator.gates.any((gate) => !gate.isCompleted) ||
        translator.calls.length < 5) {
      for (final gate in translator.gates) {
        if (!gate.isCompleted) gate.complete('ok');
      }
      await Future<void>.delayed(Duration.zero);
    }
    expect(
      (await Future.wait(futures)).every((value) => value == 'ok'),
      isTrue,
    );
    expect(translator.peak, 2);
  });

  test('failures are not cached and back off before retrying', () async {
    var now = DateTime(2026);
    final translator = _Translator()..answer = (_) => null;
    final service = ContentTranslationService(translator, now: () => now);
    expect(await service.translate('失败', 'en'), isNull);
    expect(await service.translate('失败', 'en'), isNull);
    expect(translator.calls, hasLength(1));
    now = now.add(const Duration(minutes: 2));
    translator.answer = (_) => 'ok';
    expect(await service.translate('失败', 'en'), 'ok');
    expect(translator.calls, hasLength(2));
  });

  test('an explicit retry right after a failure sends a new request', () async {
    final translator = _Translator()..answer = (_) => null;
    final service = ContentTranslationService(translator);
    expect(await service.translate('失败', 'en', force: true), isNull);
    translator.answer = (_) => 'ok';
    expect(await service.translate('失败', 'en', force: true), 'ok');
    expect(translator.calls, hasLength(2));
  });

  test('evicts the least recently used result', () async {
    final translator = _Translator()..answer = (text) => 'T$text';
    final service = ContentTranslationService(translator, cacheCapacity: 2);
    await service.translate('一', 'en');
    await service.translate('二', 'en');
    service.cached('一', 'en');
    await service.translate('三', 'en');
    expect(service.cached('一', 'en'), isNotNull);
    expect(service.cached('二', 'en'), isNull);
  });

  group('Google response and chunking', () {
    test('joins translated segments', () {
      expect(
        GoogleContentTranslator.parseGoogleResponse(
          '[[["Xin chào ","你好",null,null,1],["thế giới","世界",null,null,1]],null,"zh-CN"]',
        ),
        'Xin chào thế giới',
      );
    });

    test('rejects malformed responses', () {
      for (final body in ['', 'not json', '{}', '[]', '[null]', '[[]]']) {
        expect(GoogleContentTranslator.parseGoogleResponse(body), isNull);
      }
    });

    test('splits long text without losing content', () {
      final text = List.generate(30, (i) => '第$i行${'字' * 60}').join('\n');
      final chunks = GoogleContentTranslator.splitForTranslation(text);
      expect(chunks.length, greaterThan(1));
      expect(chunks.every((chunk) => chunk.length <= 900), isTrue);
      expect(chunks.join('\n'), text);
      final single = '长' * 2000;
      expect(
        GoogleContentTranslator.splitForTranslation(single).join(),
        single,
      );
    });
  });
}
