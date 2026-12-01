import 'dart:async';
import 'dart:collection' show Queue;

import '../domain/content_translator.dart';

/// Queues, deduplicates and caches translations so list scrolling stays cheap:
/// at most [maxConcurrent] requests run at once, identical in-flight texts
/// share one request, and finished results are served from a bounded LRU.
final class ContentTranslationService {
  ContentTranslationService(
    this._translator, {
    this.cacheCapacity = 512,
    this.maxConcurrent = 2,
    this.failureBackoff = const Duration(minutes: 1),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final ContentTranslator _translator;
  final int cacheCapacity;
  final int maxConcurrent;
  final Duration failureBackoff;
  final DateTime Function() _now;

  final _cache = <String, String>{};
  final _inFlight = <String, Future<String?>>{};
  final _failedUntil = <String, DateTime>{};
  final _waiting = Queue<Completer<void>>();
  var _running = 0;
  var _closed = false;

  static String _key(String text, String target) => '$target\u0000$text';

  /// A previously translated result, without starting a request.
  String? cached(String text, String target) {
    final key = _key(text, target);
    final value = _cache.remove(key);
    if (value != null) _cache[key] = value;
    return value;
  }

  /// [force] is for explicit user retries, which skip the failure backoff.
  Future<String?> translate(String text, String target, {bool force = false}) {
    final trimmed = text.trim();
    if (_closed || !needsTranslation(trimmed)) return Future.value();
    final key = _key(trimmed, target);
    final hit = cached(trimmed, target);
    if (hit != null) return Future.value(hit);
    final failedUntil = _failedUntil[key];
    if (!force && failedUntil != null && _now().isBefore(failedUntil)) {
      return Future.value();
    }
    return _inFlight[key] ??= _run(trimmed, target, key);
  }

  Future<String?> _run(String text, String target, String key) async {
    try {
      await _acquire();
      try {
        if (_closed) return null;
        final result = await _translator.translate(text, target: target);
        if (result == null || result.trim().isEmpty) {
          _failedUntil[key] = _now().add(failureBackoff);
          return null;
        }
        _failedUntil.remove(key);
        _cache[key] = result;
        if (_cache.length > cacheCapacity) _cache.remove(_cache.keys.first);
        return result;
      } finally {
        _release();
      }
    } finally {
      // _run always yields at its first await, so the caller has stored this
      // future in _inFlight by the time we get here.
      _inFlight.remove(key);
    }
  }

  Future<void> _acquire() {
    if (_running < maxConcurrent) {
      _running++;
      return Future.value();
    }
    final waiter = Completer<void>();
    _waiting.add(waiter);
    return waiter.future;
  }

  void _release() {
    if (_waiting.isNotEmpty) {
      _waiting.removeFirst().complete();
    } else {
      _running--;
    }
  }

  void close() {
    _closed = true;
    while (_waiting.isNotEmpty) {
      _waiting.removeFirst().complete();
    }
    _cache.clear();
  }
}
