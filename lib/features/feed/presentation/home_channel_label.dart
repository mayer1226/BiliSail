import '../../../l10n/app_localizations.dart';
import '../domain/home_channel.dart';
import '../domain/popular_feed.dart';

/// Display text for a section key. Section keys stay Chinese because they are
/// used as identifiers in routes, queries and selection state.
String localizedHomeSection(AppLocalizations l10n, String section) =>
    switch (section) {
      '综合热门' => l10n.browseSectionPopularAll,
      '每周必看' => l10n.browseSectionWeekly,
      '入站必刷' => l10n.browseSectionPrecious,
      '排行榜' => l10n.channelRanking,
      '全部' => l10n.browseAll,
      '视频' => l10n.browseSectionVideo,
      '图文' => l10n.browseSectionImageText,
      '最新视频' => l10n.browseSectionLatestVideos,
      '推荐' => l10n.channelRecommended,
      '时间表' => l10n.browseSectionSchedule,
      '番剧索引' => l10n.browseSectionAnimeIndex,
      '国创索引' => l10n.browseSectionGuochuangIndex,
      '我的追番' => l10n.browseSectionMyAnime,
      '我的追剧' => l10n.browseSectionMyDrama,
      '推荐直播' => l10n.liveSectionRecommended,
      '我的关注' => l10n.liveSectionFollowing,
      '观看记录' => l10n.liveSectionHistory,
      '电影' => l10n.browseSectionMovies,
      '电视剧' => l10n.browseSectionTv,
      '纪录片' => l10n.browseSectionDocumentary,
      '综艺' => l10n.browseSectionVariety,
      '未看完' => l10n.browseSectionUnfinished,
      '默认收藏夹' => l10n.browseSectionDefaultFolder,
      '我创建的收藏夹' => l10n.browseSectionMyFolders,
      '我的收藏与订阅' => l10n.browseSectionSubscriptions,
      _ => section,
    };

extension PopularSectionLabel on PopularSection {
  String localized(AppLocalizations l10n) => localizedHomeSection(l10n, label);
}

extension HomeChannelLabel on HomeChannel {
  String localized(AppLocalizations l10n) => switch (this) {
    HomeChannel.recommended => l10n.channelRecommended,
    HomeChannel.popular => l10n.channelPopular,
    HomeChannel.dynamic => l10n.channelDynamic,
    HomeChannel.videoDynamic => l10n.channelVideoDynamic,
    HomeChannel.live => l10n.channelLive,
    HomeChannel.bangumi => l10n.channelBangumi,
    HomeChannel.guochuang => l10n.channelGuochuang,
    HomeChannel.cinema => l10n.channelCinema,
    HomeChannel.categories => l10n.channelCategories,
    HomeChannel.ranking => l10n.channelRanking,
    HomeChannel.watchLater => l10n.channelWatchLater,
    HomeChannel.favorites => l10n.channelFavorites,
  };
}
