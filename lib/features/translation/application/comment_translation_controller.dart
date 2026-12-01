import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../comments/domain/comment_text.dart';
import '../../comments/domain/comments_repository.dart';
import '../domain/content_translator.dart';
import 'content_translation_providers.dart';
import 'content_translation_service.dart';

enum CommentTranslationStatus { loading, translated, failed }

/// The translated text of a comment's plain segments, in order. Emotes,
/// mentions, links and timecodes are not translated and keep their place.
final class CommentTranslationEntry {
  const CommentTranslationEntry(this.status, [this.plainSegments]);
  final CommentTranslationStatus status;
  final List<String>? plainSegments;

  /// Non-null only while the translation is displayed.
  List<String>? get shown =>
      status == CommentTranslationStatus.translated ? plainSegments : null;
}

/// Plain text segments of [comment] as displayed, which are the only parts
/// sent for translation.
List<String> plainCommentSegments(CommentEntry comment) => [
  for (final part in parseCommentText(
    comment.message,
    emoteTokens: comment.emotes.keys,
    mentionedUsers: comment.mentionedUsers,
    linkTitles: comment.linkTitles,
  ))
    if (part.kind == CommentTextKind.plain) part.text,
];

/// Whether any translatable text remains once emotes, mentions, links and
/// timecodes are set aside.
bool commentNeedsTranslation(CommentEntry comment) =>
    plainCommentSegments(comment).any(needsTranslation);

/// Translates [text] while keeping its leading and trailing whitespace, which
/// the service trims. Returns null when the text could not be translated.
Future<String?> translateKeepingEdges(
  ContentTranslationService service,
  String text,
  String target,
) async {
  final result = await service.translate(text, target, force: true);
  if (result == null) return null;
  final start = text.length - text.trimLeft().length;
  final end = text.trimRight().length;
  return '${text.substring(0, start)}$result${text.substring(end)}';
}

/// Per-comment translation state for this run. Original comments are never
/// modified; the translation only replaces what the row displays.
final class CommentTranslationController
    extends Notifier<Map<String, CommentTranslationEntry>> {
  static const _capacity = 200;

  @override
  Map<String, CommentTranslationEntry> build() => const {};

  void _set(String id, CommentTranslationEntry? entry) {
    final next = Map<String, CommentTranslationEntry>.of(state)..remove(id);
    if (entry != null) next[id] = entry;
    while (next.length > _capacity) {
      next.remove(next.keys.first);
    }
    state = Map.unmodifiable(next);
  }

  /// Flips between the original and the translation, translating first when
  /// needed. Repeating a finished translation is instant (service cache).
  Future<void> toggle(CommentEntry comment, String target) async {
    final id = comment.id;
    final current = state[id];
    if (current?.status == CommentTranslationStatus.loading) return;
    if (current?.status == CommentTranslationStatus.translated) {
      // Back to the original; translating again is served from the cache.
      _set(id, null);
      return;
    }
    _set(id, const CommentTranslationEntry(CommentTranslationStatus.loading));
    final service = ref.read(contentTranslationServiceProvider);
    final segments = plainCommentSegments(comment);
    final translated = await Future.wait([
      for (final segment in segments)
        needsTranslation(segment)
            ? translateKeepingEdges(service, segment, target)
            : Future<String?>.value(segment),
    ]);
    if (!ref.mounted) return;
    final ok = !translated.contains(null);
    _set(
      id,
      ok
          ? CommentTranslationEntry(
              CommentTranslationStatus.translated,
              List.unmodifiable(translated.cast<String>()),
            )
          : const CommentTranslationEntry(CommentTranslationStatus.failed),
    );
  }
}

final commentTranslationControllerProvider =
    NotifierProvider<
      CommentTranslationController,
      Map<String, CommentTranslationEntry>
    >(CommentTranslationController.new);
