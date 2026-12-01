import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import '../domain/content_translator.dart';

/// Uses Google's public translate endpoint. It needs no key but is an
/// unofficial interface, so every failure degrades to showing the original.
final class GoogleContentTranslator implements ContentTranslator {
  GoogleContentTranslator({
    HttpClient Function()? clientFactory,
    this.timeout = const Duration(seconds: 8),
  }) : _client = (clientFactory?.call() ?? HttpClient())
         ..connectionTimeout = const Duration(seconds: 6);

  static const _host = 'translate.googleapis.com';
  static const _chunkLimit = 900;

  final HttpClient _client;
  final Duration timeout;

  @override
  Future<String?> translate(String text, {required String target}) async {
    final parts = <String>[];
    for (final chunk in splitForTranslation(text)) {
      final translated = await _translateChunk(chunk, target);
      if (translated == null) return null;
      parts.add(translated);
    }
    return parts.isEmpty ? null : parts.join('\n');
  }

  /// Packs lines into requests below the GET query limit; a single over-long
  /// line is cut at the limit.
  static List<String> splitForTranslation(String text) {
    final chunks = <String>[];
    var current = '';
    void add(String piece) {
      if (current.isNotEmpty &&
          current.length + piece.length + 1 > _chunkLimit) {
        chunks.add(current);
        current = '';
      }
      current = current.isEmpty ? piece : '$current\n$piece';
    }

    for (final line in text.split('\n')) {
      if (line.length <= _chunkLimit) {
        add(line);
        continue;
      }
      for (var start = 0; start < line.length; start += _chunkLimit) {
        add(line.substring(start, math.min(start + _chunkLimit, line.length)));
      }
    }
    if (current.isNotEmpty) chunks.add(current);
    return chunks;
  }

  Future<String?> _translateChunk(String chunk, String target) async {
    if (chunk.trim().isEmpty) return chunk;
    try {
      final uri = Uri.https(_host, '/translate_a/single', {
        'client': 'gtx',
        'sl': 'auto',
        'tl': target,
        'dt': 't',
        'q': chunk,
      });
      final request = await _client.getUrl(uri).timeout(timeout);
      final response = await request.close().timeout(timeout);
      if (response.statusCode != HttpStatus.ok) {
        await response.drain<void>();
        return null;
      }
      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);
      return parseGoogleResponse(body);
    } on Object {
      return null;
    }
  }

  static String? parseGoogleResponse(String body) {
    final Object? decoded;
    try {
      decoded = jsonDecode(body);
    } on FormatException {
      return null;
    }
    if (decoded is! List || decoded.isEmpty || decoded.first is! List) {
      return null;
    }
    final buffer = StringBuffer();
    for (final segment in decoded.first as List) {
      if (segment is List && segment.isNotEmpty && segment.first is String) {
        buffer.write(segment.first as String);
      }
    }
    final result = buffer.toString();
    return result.isEmpty ? null : result;
  }

  void close() => _client.close(force: true);
}
