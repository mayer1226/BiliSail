/// Translates server-provided text (titles, descriptions) on demand.
abstract interface class ContentTranslator {
  /// Returns the translation, or null when the service is unavailable or
  /// produced nothing usable. Implementations must not throw for network
  /// failures.
  Future<String?> translate(String text, {required String target});
}

final _han = RegExp(r'[\u4e00-\u9fff]');

/// Only text containing Chinese characters is worth translating; anything else
/// (numbers, Latin titles, emoji) is shown as is without a network request.
bool needsTranslation(String text) => _han.hasMatch(text);
