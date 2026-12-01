import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../domain/content_translator.dart';

/// A translation service that needs a user-supplied API key.
///
/// The key is read for every call from [readKey] so removing it from the
/// credential store takes effect immediately. It is only ever sent in a
/// request header and never logged. Every failure resolves to null.
abstract base class KeyedContentTranslator implements ContentTranslator {
  KeyedContentTranslator({
    required this.readKey,
    HttpClient Function()? clientFactory,
    this.timeout = const Duration(seconds: 10),
  }) : _client = (clientFactory?.call() ?? HttpClient())
         ..connectionTimeout = const Duration(seconds: 6);

  final Future<String?> Function() readKey;
  final Duration timeout;
  final HttpClient _client;

  /// Posts [body] and returns the decoded JSON object, or null on any failure
  /// (offline, rejected key, quota, malformed response).
  Future<Map<String, Object?>?> postJson(
    Uri uri,
    Map<String, String> headers,
    Map<String, Object?> body,
  ) async {
    try {
      final request = await _client.postUrl(uri).timeout(timeout);
      request.headers.contentType = ContentType.json;
      headers.forEach(request.headers.set);
      request.add(utf8.encode(jsonEncode(body)));
      final response = await request.close().timeout(timeout);
      if (response.statusCode != HttpStatus.ok) {
        await response.drain<void>();
        return null;
      }
      final text = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      final decoded = jsonDecode(text);
      return decoded is Map<String, Object?> ? decoded : null;
    } on Object {
      return null;
    }
  }

  void close() => _client.close(force: true);
}

/// Google Cloud Translation API v2 (`translate.googleapis.com/language/translate/v2`).
final class GoogleCloudContentTranslator extends KeyedContentTranslator {
  GoogleCloudContentTranslator({
    required super.readKey,
    super.clientFactory,
    super.timeout,
  });

  @override
  Future<String?> translate(String text, {required String target}) async {
    final key = (await readKey())?.trim();
    if (key == null || key.isEmpty) return null;
    final json = await postJson(
      Uri.https('translation.googleapis.com', '/language/translate/v2'),
      {'X-goog-api-key': key},
      {
        'q': [text],
        'target': target,
        'format': 'text',
      },
    );
    return parseGoogleCloudResponse(json);
  }

  static String? parseGoogleCloudResponse(Map<String, Object?>? json) {
    final data = json?['data'];
    if (data is! Map) return null;
    final translations = data['translations'];
    if (translations is! List || translations.isEmpty) return null;
    final first = translations.first;
    if (first is! Map) return null;
    final value = first['translatedText'];
    return value is String && value.isNotEmpty ? value : null;
  }
}

/// DeepL API v2. Free-plan keys end in `:fx` and use the `api-free` host.
final class DeepLContentTranslator extends KeyedContentTranslator {
  DeepLContentTranslator({
    required super.readKey,
    super.clientFactory,
    super.timeout,
  });

  static String targetLanguage(String code) => switch (code) {
    'en' => 'EN-US',
    final other => other.toUpperCase(),
  };

  static String hostFor(String key) =>
      key.endsWith(':fx') ? 'api-free.deepl.com' : 'api.deepl.com';

  @override
  Future<String?> translate(String text, {required String target}) async {
    final key = (await readKey())?.trim();
    if (key == null || key.isEmpty) return null;
    final json = await postJson(
      Uri.https(hostFor(key), '/v2/translate'),
      {'Authorization': 'DeepL-Auth-Key $key'},
      {
        'text': [text],
        'target_lang': targetLanguage(target),
      },
    );
    return parseDeepLResponse(json);
  }

  static String? parseDeepLResponse(Map<String, Object?>? json) {
    final translations = json?['translations'];
    if (translations is! List || translations.isEmpty) return null;
    final first = translations.first;
    if (first is! Map) return null;
    final value = first['text'];
    return value is String && value.isNotEmpty ? value : null;
  }
}
