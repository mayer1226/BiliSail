import '../../../l10n/l10n.dart';
import '../domain/watch_later_queue.dart';

/// The domain title keeps the Chinese defaults; this maps them for display.
String localizedQueueTitle(WatchLaterQueue queue, AppLocalizations l10n) {
  if (queue.homeSource != null || queue.favoriteTitle != null) {
    return queue.title;
  }
  return switch (queue.profileSource) {
    final source? => l10n.videoUploadsOf(source.name),
    null => l10n.channelWatchLater,
  };
}
