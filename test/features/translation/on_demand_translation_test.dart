import 'package:bilisail/features/comments/domain/comments_repository.dart';
import 'package:bilisail/features/settings/application/settings_controller.dart';
import 'package:bilisail/features/settings/domain/app_settings.dart';
import 'package:bilisail/features/settings/domain/settings_repository.dart';
import 'package:bilisail/features/translation/application/comment_translation_controller.dart';
import 'package:bilisail/features/translation/application/content_translation_providers.dart';
import 'package:bilisail/features/translation/application/content_translation_service.dart';
import 'package:bilisail/features/translation/data/keyed_content_translators.dart';
import 'package:bilisail/features/translation/domain/content_translator.dart';
import 'package:bilisail/features/translation/presentation/translatable_text.dart';
import 'package:bilisail/app/app_locale.dart';
import 'package:bilisail/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final class _Translator implements ContentTranslator {
  final calls = <String>[];
  bool fail = false;

  @override
  Future<String?> translate(String text, {required String target}) async {
    calls.add(text);
    return fail ? null : '«$text»';
  }
}

final class _Repository implements SettingsRepository {
  AppSettings settings = const AppSettings.defaults();

  @override
  Future<AppSettings> load() async => settings;

  @override
  Future<void> save(AppSettings value) async => settings = value;
}

CommentEntry _comment(String message, {Map<String, Uri> emotes = const {}}) =>
    CommentEntry(id: 'c1', author: 'a', message: message, emotes: emotes);

ProviderContainer _container(_Translator translator) {
  final container = ProviderContainer(
    overrides: [
      settingsRepositoryProvider.overrideWithValue(_Repository()),
      contentTranslationServiceProvider.overrideWithValue(
        ContentTranslationService(translator),
      ),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('comment translation', () {
    test(
      'translates only plain segments and keeps the others in place',
      () async {
        final translator = _Translator();
        final container = _container(translator);
        final comment = _comment(
          '好看 [笑哭] 在 01:23 处很棒 BV1xx411c7mD',
          emotes: {'[笑哭]': Uri.parse('https://example.com/a.png')},
        );
        expect(plainCommentSegments(comment), ['好看 ', ' 在 ', ' 处很棒 ']);
        final notifier = container.read(
          commentTranslationControllerProvider.notifier,
        );
        await notifier.toggle(comment, 'vi');
        final entry = container.read(
          commentTranslationControllerProvider,
        )['c1'];
        expect(entry?.status, CommentTranslationStatus.translated);
        // Whitespace around each segment survives the trimmed service call.
        expect(entry?.shown, ['«好看» ', ' «在» ', ' «处很棒» ']);
        expect(translator.calls, ['好看', '在', '处很棒']);
      },
    );

    test('segments without Chinese are never sent', () async {
      final translator = _Translator();
      final container = _container(translator);
      await container
          .read(commentTranslationControllerProvider.notifier)
          .toggle(_comment('nice https://example.com 你好'), 'en');
      expect(translator.calls, ['你好']);
      expect(commentNeedsTranslation(_comment('just english')), isFalse);
    });

    test('a failed segment fails the whole comment, then retries', () async {
      final translator = _Translator()..fail = true;
      final container = _container(translator);
      final notifier = container.read(
        commentTranslationControllerProvider.notifier,
      );
      await notifier.toggle(_comment('你好'), 'en');
      expect(
        container.read(commentTranslationControllerProvider)['c1']?.status,
        CommentTranslationStatus.failed,
      );
      expect(
        container.read(commentTranslationControllerProvider)['c1']?.shown,
        isNull,
      );
      translator.fail = false;
      await notifier.toggle(_comment('你好'), 'en');
      expect(
        container.read(commentTranslationControllerProvider)['c1']?.shown,
        ['«你好»'],
      );
    });

    test(
      'toggling again returns to the original without a new request',
      () async {
        final translator = _Translator();
        final container = _container(translator);
        final notifier = container.read(
          commentTranslationControllerProvider.notifier,
        );
        final comment = _comment('你好');
        await notifier.toggle(comment, 'en');
        await notifier.toggle(comment, 'en');
        expect(container.read(commentTranslationControllerProvider), isEmpty);
        await notifier.toggle(comment, 'en');
        expect(translator.calls, ['你好']);
        expect(
          container.read(commentTranslationControllerProvider)['c1']?.shown,
          ['«你好»'],
        );
      },
    );
  });

  group('TranslatableText', () {
    Future<_Translator> pump(
      WidgetTester tester, {
      String text = '你好世界',
      Locale locale = const Locale('vi'),
      bool consented = false,
    }) async {
      final translator = _Translator();
      final repository = _Repository()
        ..settings = AppSettings(translationConsented: consented);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            settingsRepositoryProvider.overrideWithValue(repository),
            contentTranslationServiceProvider.overrideWithValue(
              ContentTranslationService(translator),
            ),
          ],
          child: MaterialApp(
            locale: locale,
            supportedLocales: [...supportedAppLocales, const Locale('zh')],
            localizationsDelegates: [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            home: Scaffold(
              body: TranslatableText(
                text: text,
                builder: (context, shown) => Text(shown),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return translator;
    }

    testWidgets('asks once, translates on tap and can show the original', (
      tester,
    ) async {
      final translator = await pump(tester);
      expect(find.text('你好世界'), findsOneWidget);
      expect(translator.calls, isEmpty);
      await tester.tap(find.text('Dịch'));
      await tester.pumpAndSettle();
      expect(find.text('Gửi văn bản để dịch?'), findsOneWidget);
      expect(translator.calls, isEmpty);
      await tester.tap(find.widgetWithText(FilledButton, 'Dịch'));
      await tester.pumpAndSettle();
      expect(find.text('«你好世界»'), findsOneWidget);
      expect(find.text('Xem bản gốc'), findsOneWidget);
      await tester.tap(find.text('Xem bản gốc'));
      await tester.pumpAndSettle();
      expect(find.text('你好世界'), findsOneWidget);
      // Consent is remembered, and the cached result is reused.
      await tester.tap(find.text('Dịch'));
      await tester.pumpAndSettle();
      expect(find.text('Gửi văn bản để dịch?'), findsNothing);
      expect(find.text('«你好世界»'), findsOneWidget);
      expect(translator.calls, hasLength(1));
    });

    testWidgets('declining sends nothing', (tester) async {
      final translator = await pump(tester);
      await tester.tap(find.text('Dịch'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hủy'));
      await tester.pumpAndSettle();
      expect(find.text('你好世界'), findsOneWidget);
      expect(translator.calls, isEmpty);
    });

    testWidgets('offers no button for Chinese UI or non-Chinese text', (
      tester,
    ) async {
      await pump(tester, locale: const Locale('zh'));
      expect(find.byType(TextButton), findsNothing);
      expect(find.text('Dịch'), findsNothing);
      await pump(tester, text: 'hello');
      expect(find.text('Dịch'), findsNothing);
    });
  });

  group('keyed providers', () {
    test('parses Google Cloud responses', () {
      expect(
        GoogleCloudContentTranslator.parseGoogleCloudResponse({
          'data': {
            'translations': [
              {'translatedText': 'Xin chào'},
            ],
          },
        }),
        'Xin chào',
      );
      for (final bad in <Map<String, Object?>?>[
        null,
        {},
        {'data': {}},
        {
          'data': {'translations': []},
        },
        {
          'data': {
            'translations': [
              {'translatedText': ''},
            ],
          },
        },
      ]) {
        expect(
          GoogleCloudContentTranslator.parseGoogleCloudResponse(bad),
          isNull,
        );
      }
    });

    test('parses DeepL responses and picks the right host and language', () {
      expect(
        DeepLContentTranslator.parseDeepLResponse({
          'translations': [
            {'text': 'Hello'},
          ],
        }),
        'Hello',
      );
      expect(
        DeepLContentTranslator.parseDeepLResponse({'translations': []}),
        isNull,
      );
      expect(DeepLContentTranslator.hostFor('abc:fx'), 'api-free.deepl.com');
      expect(DeepLContentTranslator.hostFor('abc'), 'api.deepl.com');
      expect(DeepLContentTranslator.targetLanguage('en'), 'EN-US');
      expect(DeepLContentTranslator.targetLanguage('vi'), 'VI');
    });

    test('a missing key resolves to null without any request', () async {
      final translator = GoogleCloudContentTranslator(
        readKey: () async => '  ',
      );
      addTearDown(translator.close);
      expect(await translator.translate('你好', target: 'en'), isNull);
    });
  });
}
