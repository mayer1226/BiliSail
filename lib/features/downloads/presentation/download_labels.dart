import '../../../l10n/l10n.dart';
import '../domain/download_models.dart';
import '../domain/offline_library.dart';

extension DownloadOutputLabel on DownloadOutput {
  String localized(AppLocalizations l10n) => switch (this) {
    DownloadOutput.separate => l10n.downloadOutputSeparate,
    DownloadOutput.mp4 => l10n.downloadOutputMp4,
    DownloadOutput.mkv => l10n.downloadOutputMkv,
  };
}

extension DownloadCategoryLabel on DownloadCategory {
  String localized(AppLocalizations l10n) => switch (this) {
    DownloadCategory.all => l10n.downloadCategoryAll,
    DownloadCategory.video => l10n.downloadCategoryVideo,
    DownloadCategory.bangumi => l10n.downloadCategoryBangumi,
    DownloadCategory.guochuang => l10n.downloadCategoryGuochuang,
    DownloadCategory.cinema => l10n.downloadCategoryCinema,
  };
}

extension OfflineGroupLabel on OfflineGroup {
  String localizedLabel(AppLocalizations l10n) => switch (kind) {
    OfflineGroupKind.season => l10n.downloadGroupSeason,
    OfflineGroupKind.collection => l10n.downloadGroupCollection,
    OfflineGroupKind.video => l10n.downloadGroupVideo,
  };

  String localizedCount(AppLocalizations l10n) => switch (kind) {
    OfflineGroupKind.season => l10n.downloadCountEpisodes(entries.length),
    OfflineGroupKind.collection => l10n.downloadCountCollection(
      entries.map((e) => e.task.item.video.id).toSet().length,
      entries.length,
    ),
    OfflineGroupKind.video =>
      multipart
          ? l10n.downloadCountParts(entries.length)
          : l10n.downloadCountOneVideo,
  };
}

extension DownloadItemLabel on DownloadItem {
  /// Mirrors [DownloadItem.displayPartTitle] with a localized episode number.
  String localizedPartTitle(AppLocalizations l10n) {
    final short = episodeTitle?.trim() ?? '',
        long = episodeLongTitle?.trim() ?? '';
    if (short.isEmpty) return long.isEmpty ? part.title : long;
    final label = RegExp(r'^[0-9]+$').hasMatch(short)
        ? l10n.downloadEpisodeNumber(short)
        : short;
    return long.isEmpty || short == long ? label : '$label · $long';
  }
}
