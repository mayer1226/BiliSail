import '../../../l10n/app_localizations.dart';
import '../domain/library_repository.dart';

extension HistoryCategoryLabel on HistoryCategory {
  String localized(AppLocalizations l10n) => switch (this) {
    HistoryCategory.all => l10n.browseAll,
    HistoryCategory.video => l10n.browseSectionVideo,
    HistoryCategory.live => l10n.channelLive,
    HistoryCategory.article => l10n.browseCategoryArticle,
  };
}

extension HistoryContentTypeLabel on HistoryContentType {
  String localized(AppLocalizations l10n) => switch (this) {
    HistoryContentType.video => l10n.browseSectionVideo,
    HistoryContentType.pgc => l10n.browseCategoryCinema,
    HistoryContentType.live => l10n.channelLive,
    HistoryContentType.article => l10n.browseCategoryArticle,
    HistoryContentType.articleList => l10n.browseCategoryArticleList,
    HistoryContentType.course => l10n.browseCategoryCourse,
  };
}
