// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'BiliSail';

  @override
  String get playbackWindowTitle => 'BiliSail · Playback';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionExit => 'Exit';

  @override
  String get optionAutomatic => 'Automatic';

  @override
  String get navHome => 'Home';

  @override
  String get navFeatured => 'Featured';

  @override
  String get navDynamic => 'Feed';

  @override
  String get navLive => 'Live';

  @override
  String get navMine => 'Mine';

  @override
  String get navMessages => 'Messages';

  @override
  String get navDownloads => 'Downloads';

  @override
  String get navSettings => 'Settings';

  @override
  String get watchHistory => 'Watch History';

  @override
  String get channelRecommended => 'Recommended';

  @override
  String get channelPopular => 'Popular';

  @override
  String get channelDynamic => 'Feed';

  @override
  String get channelVideoDynamic => 'Video Feed';

  @override
  String get channelLive => 'Live';

  @override
  String get channelBangumi => 'Anime';

  @override
  String get channelGuochuang => 'Chinese Animation';

  @override
  String get channelCinema => 'Cinema';

  @override
  String get channelCategories => 'Categories';

  @override
  String get channelRanking => 'Rankings';

  @override
  String get channelWatchLater => 'Watch Later';

  @override
  String get channelFavorites => 'My Favorites';

  @override
  String get liveSectionRecommended => 'Recommended Live';

  @override
  String get liveSectionFollowing => 'Following';

  @override
  String get liveSectionHistory => 'Watch History';

  @override
  String get tabBrowse => 'Browse';

  @override
  String get tabSearch => 'Search';

  @override
  String tabSearchQuery(String query) {
    return 'Search: $query';
  }

  @override
  String get tabMessages => 'My Messages';

  @override
  String get tabOffline => 'Offline Playback';

  @override
  String tabCourse(String id) {
    return 'Course · $id';
  }

  @override
  String tabPgc(String id) {
    return 'Movies & Series · $id';
  }

  @override
  String tabLiveRoom(String id) {
    return 'Live · $id';
  }

  @override
  String tabProfile(String id) {
    return 'User Profile · $id';
  }

  @override
  String tabTopic(String id) {
    return 'Topic · $id';
  }

  @override
  String tabArticle(String id) {
    return 'Article · $id';
  }

  @override
  String tabArticleCollection(String id) {
    return 'Article Collection · $id';
  }

  @override
  String get tabDynamicDetail => 'Post Details';

  @override
  String tabBrowsePrefixed(String title) {
    return 'Browse · $title';
  }

  @override
  String tabClose(String title) {
    return 'Close $title';
  }

  @override
  String get tabMute => 'Mute tab';

  @override
  String get tabUnmute => 'Unmute tab';

  @override
  String get tabNew => 'New tab';

  @override
  String tabLimitReached(int count) {
    return 'You can open up to $count tabs. Close an unused tab first.';
  }

  @override
  String get exitTitle => 'Exit BiliSail?';

  @override
  String get exitMessage => 'Are you sure you want to exit the app?';

  @override
  String get playbackWindowFailed =>
      'Couldn\'t open the separate playback window. The current playback page was kept. Try again or switch the navigation mode.';

  @override
  String get backToPlayback => 'Back to playback';

  @override
  String get backToPreviousVideo => 'Back to previous video';

  @override
  String get closePlayback => 'Close playback';

  @override
  String get goToPlayerPage => 'Go to player page';

  @override
  String get backToPreviousPage => 'Back to previous page';

  @override
  String get goToHome => 'Go to home';

  @override
  String get sidebarExpand => 'Expand sidebar';

  @override
  String get sidebarCollapse => 'Collapse sidebar';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsResetDefaults => 'Restore Defaults';

  @override
  String get settingsResetMessage =>
      'All app settings, including shortcuts, will be restored to this platform\'s defaults and saved immediately. Your account, watch history and downloads are not affected.';

  @override
  String get settingsResetConfirm => 'Restore';

  @override
  String get settingsResetDone => 'Restored this platform\'s default settings';

  @override
  String get settingsResetFailed =>
      'Couldn\'t restore default settings. Please try again.';

  @override
  String get settingsSaveFailed => 'Couldn\'t save settings. Please try again.';

  @override
  String get settingsLoadFailed => 'Couldn\'t load settings';

  @override
  String get settingsCategoryAppearance => 'Appearance';

  @override
  String get settingsCategoryCache => 'Cache';

  @override
  String get settingsCategoryRecommendation => 'Recommendations';

  @override
  String get settingsCategoryShortcuts => 'Shortcuts';

  @override
  String get settingsCategoryPlayback => 'Playback';

  @override
  String get settingsCategoryDanmaku => 'Danmaku';

  @override
  String get settingsCategorySubtitles => 'Subtitles';

  @override
  String get settingsCategorySponsorBlock => 'SponsorBlock';

  @override
  String get settingsCategoryAbout => 'About';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSystem => 'System Default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageHint =>
      'System Default follows your device language. English is used when the device language isn\'t supported.';

  @override
  String get appearanceSection => 'Appearance';

  @override
  String get orientationTitle => 'App Orientation';

  @override
  String get orientationPortrait => 'Portrait';

  @override
  String get orientationLandscape => 'Landscape';

  @override
  String get orientationHint =>
      'Automatic keeps portrait for browsing on narrow mobile devices and adapts to the system orientation or window size elsewhere. Portrait or Landscape locks ordinary pages. Fullscreen playback always follows the video orientation.';

  @override
  String get navModeTitle => 'Page Navigation Mode';

  @override
  String get navModeSingle => 'Single tab';

  @override
  String get navModeDual => 'Dual tabs';

  @override
  String get navModeMultiple => 'Multiple tabs';

  @override
  String get predictiveBackTitle => 'Predictive Back Animation';

  @override
  String get predictiveBackDescription =>
      'Preview the previous page during the back gesture. Only applies to the bottom bar layout; back navigation still works when turned off.';

  @override
  String get closeTabTitle => 'Close Tabs (multi-select)';

  @override
  String get closeTabMiddleClick => 'Middle click';

  @override
  String get closeTabRightClick => 'Right click';

  @override
  String get closeTabDoubleClick => 'Double click';

  @override
  String get closeTabHint =>
      'Click a tab at the top with the selected method to close it. Pinned tabs can\'t be closed.';

  @override
  String get navModeHint =>
      'Android and iOS default to a single tab; other platforms default to dual tabs. A single tab goes back in visit order and keeps its state when returning to the player. On Windows and macOS, dual tabs use a separate playback window; on Android and iOS they switch between browsing and playback inside the app. Multiple tabs can keep several pages open. Switching modes keeps open pages. On macOS, restart the app after switching to dual tabs.';

  @override
  String get navBarModeTitle => 'Navigation Bar Mode';

  @override
  String get navBarModeBottom => 'Bottom bar';

  @override
  String get navBarModeSidebar => 'Sidebar';

  @override
  String get navBarModeHint =>
      'Automatic switches between the bottom bar and the sidebar based on window width. You can also pin either one.';

  @override
  String get featuredEntryTitle => 'Show Featured Entry';

  @override
  String get featuredEntryDescription =>
      'Show the Featured entry in the bottom bar and the sidebar.';

  @override
  String get sidebarStyleTitle => 'Sidebar Style';

  @override
  String get sidebarStyleAuto => 'Follow window width';

  @override
  String get sidebarStyleExpanded => 'Full sidebar';

  @override
  String get sidebarStyleCompact => 'Icon above label';

  @override
  String get sidebarStyleHint =>
      'Following the window width expands the sidebar at the thresholds below. Use the top-left button to collapse or expand it. On landscape mobile screens the expand button only appears while the sidebar is collapsed.';

  @override
  String get coverRatioHomeTitle => 'Home Card Cover Ratio';

  @override
  String get coverRatioHomeDescription =>
      'Applies to video and live cards in the home tabs, live and search results.';

  @override
  String get coverRatioDynamicTitle => 'Feed Card Cover Ratio';

  @override
  String get coverRatioDynamicDescription =>
      'Applies to the video card grid in Video Feed.';

  @override
  String get coverRatioMineTitle => 'Mine Card Cover Ratio';

  @override
  String get coverRatioMineDescription =>
      'Applies to Watch Later, My Favorites, Watch History, and videos in favorite folders on profile and uploader pages.';

  @override
  String get playbackSidebarWidthTitle => 'Playback Page Sidebar Width';

  @override
  String get playbackSidebarWidthUnit => ' logical px';

  @override
  String get splitLayoutHint =>
      'Shared by the side-by-side layouts of videos, movies and series, live streams and courses. Defaults to 380. On narrow windows space is reserved for the player.';

  @override
  String get splitVideoTitle => 'Video Page Split Layout';

  @override
  String get splitPgcTitle => 'Series Page Split Layout';

  @override
  String get splitCourseTitle => 'Course Page Split Layout';

  @override
  String get splitLiveTitle => 'Live Page Split Layout';

  @override
  String get splitInfoRight => 'Info on the right';

  @override
  String get splitInfoBelow => 'Info below';

  @override
  String get splitAutoHint =>
      'In the side-by-side layout, Automatic moves the info below the picture when there is enough blank space above and below it.';

  @override
  String get defaultFeedTabTitle => 'Default Feed Tab';

  @override
  String get defaultFeedTabHint =>
      'The selected tab opens the first time you enter the feed page. Manual switches are kept for this session. Changes apply the next time you enter the feed page.';

  @override
  String get themeTitle => 'App Theme';

  @override
  String get themeSystem => 'Follow system';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get interfaceScaleTitle => 'Interface Scale';

  @override
  String get interfaceScaleHint =>
      'Automatic follows the desktop or system scale. A manual scale is relative to the platform\'s original interface size.';

  @override
  String get fontTitle => 'Interface Font';

  @override
  String get fontDouyinSans => 'Douyin Sans';

  @override
  String get fontSystemDefault => 'System default';

  @override
  String get fontPreview => 'Font preview: Bilibili BiliSail · Aa 0123456789';

  @override
  String get scrollAnimationTitle => 'Scroll Animation';

  @override
  String get scrollAnimationSpring => 'Classic spring';

  @override
  String get scrollAnimationChromium => 'Chromium smooth';

  @override
  String get scrollAnimationMultiplatform => 'Multi-platform smooth';

  @override
  String get scrollAnimationHint =>
      'Used for the desktop mouse wheel. The current scroll position is kept when switching.';

  @override
  String get chromiumCurveTitle => 'Chromium Animation Type';

  @override
  String get multiplatformHint =>
      'smooth_scroll_multiplatform: base duration 380 ms and 2× distance. The multipliers below adjust on top of that.';

  @override
  String get scrollDistanceTitle => 'Scroll Distance Multiplier';

  @override
  String get scrollDurationTitle => 'Animation Duration Multiplier';

  @override
  String get scrollDurationHint =>
      'The default multiplier is 1.30; 1.00 is the original animation duration. Higher values give a gentler transition. Only affects the mouse wheel.';

  @override
  String get scrollResetParameters => 'Restore Default Scroll Parameters';

  @override
  String get wheelDampingTitle => 'Wheel Damping Ratio';

  @override
  String get wheelDampingHint =>
      'Used by the classic spring animation and applied when you release the slider. Defaults to 1.30. Below 1 is bouncier; above 1 settles more gently.';

  @override
  String get wheelDampingReset => 'Restore Default Damping Ratio';
}
