import '../../../l10n/l10n.dart';
import '../domain/search_result.dart';

// The domain labels double as API and query values; these only drive display.
extension SearchCategoryLabel on SearchCategory {
  String localized(AppLocalizations l10n) => switch (this) {
    SearchCategory.all => l10n.searchCategoryAll,
    SearchCategory.video => l10n.searchCategoryVideo,
    SearchCategory.bangumi => l10n.searchCategoryAnime,
    SearchCategory.film => l10n.searchCategoryFilm,
    SearchCategory.live => l10n.searchCategoryLive,
    SearchCategory.article => l10n.searchCategoryArticle,
    SearchCategory.user => l10n.searchCategoryUser,
  };
}

extension SearchOrderLabel on SearchOrder {
  String localized(AppLocalizations l10n) => switch (this) {
    SearchOrder.relevance => l10n.searchOrderRelevance,
    SearchOrder.views => l10n.searchOrderViews,
    SearchOrder.latest => l10n.searchOrderLatest,
    SearchOrder.danmaku => l10n.searchOrderDanmaku,
    SearchOrder.favorites => l10n.searchOrderFavorites,
    SearchOrder.reads => l10n.searchOrderReads,
    SearchOrder.likes => l10n.searchOrderLikes,
    SearchOrder.comments => l10n.searchOrderComments,
    SearchOrder.fansDescending => l10n.searchOrderFansDescending,
    SearchOrder.fansAscending => l10n.searchOrderFansAscending,
    SearchOrder.levelDescending => l10n.searchOrderLevelDescending,
    SearchOrder.levelAscending => l10n.searchOrderLevelAscending,
  };
}

extension SearchDurationLabel on SearchDuration {
  String localized(AppLocalizations l10n) => switch (this) {
    SearchDuration.any => l10n.searchDurationAny,
    SearchDuration.underTen => l10n.searchDurationUnderTen,
    SearchDuration.tenToThirty => l10n.searchDurationTenToThirty,
    SearchDuration.thirtyToSixty => l10n.searchDurationThirtyToSixty,
    SearchDuration.overSixty => l10n.searchDurationOverSixty,
  };
}

extension SearchUserTypeLabel on SearchUserType {
  String localized(AppLocalizations l10n) => switch (this) {
    SearchUserType.any => l10n.searchUserTypeAny,
    SearchUserType.uploader => l10n.searchUserTypeUploader,
    SearchUserType.ordinary => l10n.searchUserTypeOrdinary,
    SearchUserType.verified => l10n.searchUserTypeVerified,
  };
}

extension SearchVideoZoneLabel on SearchVideoZone {
  String localized(AppLocalizations l10n) => switch (this) {
    SearchVideoZone.any => l10n.searchZoneAny,
    SearchVideoZone.animation => l10n.searchZoneAnimation,
    SearchVideoZone.anime => l10n.searchZoneAnime,
    SearchVideoZone.chineseAnimation => l10n.searchZoneChineseAnimation,
    SearchVideoZone.music => l10n.searchZoneMusic,
    SearchVideoZone.dance => l10n.searchZoneDance,
    SearchVideoZone.gaming => l10n.searchZoneGaming,
    SearchVideoZone.knowledge => l10n.searchZoneKnowledge,
    SearchVideoZone.technology => l10n.searchZoneTechnology,
    SearchVideoZone.sports => l10n.searchZoneSports,
    SearchVideoZone.cars => l10n.searchZoneCars,
    SearchVideoZone.life => l10n.searchZoneLife,
    SearchVideoZone.food => l10n.searchZoneFood,
    SearchVideoZone.animals => l10n.searchZoneAnimals,
    SearchVideoZone.remix => l10n.searchZoneRemix,
    SearchVideoZone.fashion => l10n.searchZoneFashion,
    SearchVideoZone.news => l10n.searchZoneNews,
    SearchVideoZone.entertainment => l10n.searchZoneEntertainment,
    SearchVideoZone.filmAndTv => l10n.searchZoneFilmAndTv,
    SearchVideoZone.documentary => l10n.searchZoneDocumentary,
    SearchVideoZone.movies => l10n.searchZoneMovies,
    SearchVideoZone.television => l10n.searchZoneTelevision,
  };
}

extension SearchArticleZoneLabel on SearchArticleZone {
  String localized(AppLocalizations l10n) => switch (this) {
    SearchArticleZone.any => l10n.searchZoneAny,
    SearchArticleZone.animation => l10n.searchZoneAnimation,
    SearchArticleZone.gaming => l10n.searchZoneGaming,
    SearchArticleZone.filmAndTv => l10n.searchZoneFilmAndTv,
    SearchArticleZone.life => l10n.searchZoneLife,
    SearchArticleZone.interests => l10n.searchZoneInterests,
    SearchArticleZone.lightNovels => l10n.searchZoneLightNovels,
    SearchArticleZone.technology => l10n.searchZoneTechnology,
    SearchArticleZone.notes => l10n.searchZoneNotes,
  };
}

extension SearchPublicationPeriodLabel on SearchPublicationPeriod {
  String localized(AppLocalizations l10n) => switch (this) {
    SearchPublicationPeriod.any => l10n.searchPeriodAny,
    SearchPublicationPeriod.day => l10n.searchPeriodDay,
    SearchPublicationPeriod.week => l10n.searchPeriodWeek,
    SearchPublicationPeriod.halfYear => l10n.searchPeriodHalfYear,
    SearchPublicationPeriod.customRange => l10n.searchPeriodCustomRange,
  };
}
