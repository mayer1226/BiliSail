import '../../../domain/shortcut_command.dart';
import '../../../l10n/app_localizations.dart';

extension ShortcutActionLabel on ShortcutAction {
  String localized(AppLocalizations l10n) => switch (this) {
    ShortcutAction.playPause => l10n.settingsShortcutActionPlayPause,
    ShortcutAction.fullscreen => l10n.settingsShortcutActionFullscreen,
    ShortcutAction.exitFullscreen => l10n.settingsShortcutActionExitFullscreen,
    ShortcutAction.fullWindow => l10n.settingsShortcutActionFullWindow,
    ShortcutAction.seekBack => l10n.settingsShortcutActionSeekBack,
    ShortcutAction.seekForward => l10n.settingsShortcutActionSeekForward,
    ShortcutAction.seekLarge => l10n.settingsShortcutActionSeekLarge,
    ShortcutAction.volumeUp => l10n.settingsShortcutActionVolumeUp,
    ShortcutAction.volumeDown => l10n.settingsShortcutActionVolumeDown,
    ShortcutAction.volumeUpTen => l10n.settingsShortcutActionVolumeUpTen,
    ShortcutAction.volumeDownTen => l10n.settingsShortcutActionVolumeDownTen,
    ShortcutAction.mute => l10n.settingsShortcutActionMute,
    ShortcutAction.danmaku => l10n.settingsShortcutActionDanmaku,
    ShortcutAction.composeDanmaku => l10n.settingsShortcutActionComposeDanmaku,
    ShortcutAction.subtitles => l10n.settingsShortcutActionSubtitles,
    ShortcutAction.slower => l10n.settingsShortcutActionSlower,
    ShortcutAction.faster => l10n.settingsShortcutActionFaster,
    ShortcutAction.toggleRate => l10n.settingsShortcutActionToggleRate,
    ShortcutAction.normalRate => l10n.settingsShortcutActionNormalRate,
    ShortcutAction.doubleRate => l10n.settingsShortcutActionDoubleRate,
    ShortcutAction.previousPart => l10n.settingsShortcutActionPreviousPart,
    ShortcutAction.nextPart => l10n.settingsShortcutActionNextPart,
    ShortcutAction.likeVideo => l10n.settingsShortcutActionLikeVideo,
    ShortcutAction.coinVideo => l10n.settingsShortcutActionCoinVideo,
    ShortcutAction.favoriteVideo => l10n.settingsShortcutActionFavoriteVideo,
    ShortcutAction.shareVideo => l10n.settingsShortcutActionShareVideo,
    ShortcutAction.toggleVideoDescription =>
      l10n.settingsShortcutActionToggleVideoDescription,
    ShortcutAction.toggleVideoComments =>
      l10n.settingsShortcutActionToggleVideoComments,
    ShortcutAction.previousPlayback =>
      l10n.settingsShortcutActionPreviousPlayback,
    ShortcutAction.nextPlayback => l10n.settingsShortcutActionNextPlayback,
    ShortcutAction.returnToBrowser =>
      l10n.settingsShortcutActionReturnToBrowser,
    ShortcutAction.switchPlaybackWindow =>
      l10n.settingsShortcutActionSwitchPlaybackWindow,
    ShortcutAction.toggleMaximized =>
      l10n.settingsShortcutActionToggleMaximized,
    ShortcutAction.toggleMiniPlayer =>
      l10n.settingsShortcutActionToggleMiniPlayer,
    ShortcutAction.toggleSidebar => l10n.settingsShortcutActionToggleSidebar,
    ShortcutAction.bossKey => l10n.settingsShortcutActionBossKey,
    ShortcutAction.newTab => l10n.settingsShortcutActionNewTab,
    ShortcutAction.closeTab => l10n.settingsShortcutActionCloseTab,
    ShortcutAction.nextTab => l10n.settingsShortcutActionNextTab,
    ShortcutAction.previousTab => l10n.settingsShortcutActionPreviousTab,
    ShortcutAction.refresh => l10n.settingsShortcutActionRefresh,
  };
}
