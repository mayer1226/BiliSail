import '../l10n/app_localizations.dart';
import 'workspace_navigation.dart';
import 'workspace_tabs.dart';

extension WorkspaceSectionLabel on WorkspaceSection {
  String localized(AppLocalizations l10n) => switch (this) {
    WorkspaceSection.home => l10n.navHome,
    WorkspaceSection.featured => l10n.navFeatured,
    WorkspaceSection.dynamic => l10n.navDynamic,
    WorkspaceSection.live => l10n.navLive,
    WorkspaceSection.mine => l10n.navMine,
    WorkspaceSection.messages => l10n.navMessages,
    WorkspaceSection.downloads => l10n.navDownloads,
    WorkspaceSection.settings => l10n.navSettings,
  };
}

/// Mirrors [WorkspaceTab.title] with localized copy.
extension WorkspaceTabLabel on WorkspaceTab {
  String localizedTitle(AppLocalizations l10n) {
    if (isFeatured || isStory) return l10n.navFeatured;
    if (isBrowse) return pinned ? l10n.navHome : l10n.tabBrowse;
    if (location.path == '/search') {
      final query = location.queryParameters['q'] ?? '';
      return query.isEmpty ? l10n.tabSearch : l10n.tabSearchQuery(query);
    }
    if (location.path == '/history') return l10n.watchHistory;
    if (location.path == '/messages') return l10n.tabMessages;
    if (location.path == '/settings') return l10n.navSettings;
    if (location.path == '/downloads') return l10n.navDownloads;
    if (location.path == '/me') return l10n.navMine;
    if (isOffline) return l10n.tabOffline;
    final id = location.pathSegments.isEmpty ? '' : location.pathSegments.last;
    if (isVideo) return playbackTitle ?? id;
    if (isCourse) return l10n.tabCourse(id);
    if (isPgc) return playbackTitle ?? l10n.tabPgc(id);
    if (isLive) return playbackTitle ?? l10n.tabLiveRoom(id);
    if (isProfile) return l10n.tabProfile(id);
    if (isTopic) return l10n.tabTopic(id);
    if (isArticle) return l10n.tabArticle(id);
    if (isArticleCollection) return l10n.tabArticleCollection(id);
    if (isDynamicDetail) return l10n.tabDynamicDetail;
    return l10n.tabBrowse;
  }
}
