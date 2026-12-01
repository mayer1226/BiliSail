import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// Product name shown in the app shell.
  ///
  /// In en, this message translates to:
  /// **'BiliSail'**
  String get appName;

  /// No description provided for @playbackWindowTitle.
  ///
  /// In en, this message translates to:
  /// **'BiliSail · Playback'**
  String get playbackWindowTitle;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionExit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get actionExit;

  /// No description provided for @optionAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get optionAutomatic;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get navFeatured;

  /// No description provided for @navDynamic.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get navDynamic;

  /// No description provided for @navLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get navLive;

  /// No description provided for @navMine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get navMine;

  /// No description provided for @navMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get navMessages;

  /// No description provided for @navDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get navDownloads;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @watchHistory.
  ///
  /// In en, this message translates to:
  /// **'Watch History'**
  String get watchHistory;

  /// No description provided for @channelRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get channelRecommended;

  /// No description provided for @channelPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get channelPopular;

  /// No description provided for @channelDynamic.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get channelDynamic;

  /// No description provided for @channelVideoDynamic.
  ///
  /// In en, this message translates to:
  /// **'Video Feed'**
  String get channelVideoDynamic;

  /// No description provided for @channelLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get channelLive;

  /// No description provided for @channelBangumi.
  ///
  /// In en, this message translates to:
  /// **'Anime'**
  String get channelBangumi;

  /// No description provided for @channelGuochuang.
  ///
  /// In en, this message translates to:
  /// **'Chinese Animation'**
  String get channelGuochuang;

  /// No description provided for @channelCinema.
  ///
  /// In en, this message translates to:
  /// **'Cinema'**
  String get channelCinema;

  /// No description provided for @channelCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get channelCategories;

  /// No description provided for @channelRanking.
  ///
  /// In en, this message translates to:
  /// **'Rankings'**
  String get channelRanking;

  /// No description provided for @channelWatchLater.
  ///
  /// In en, this message translates to:
  /// **'Watch Later'**
  String get channelWatchLater;

  /// No description provided for @channelFavorites.
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get channelFavorites;

  /// No description provided for @liveSectionRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended Live'**
  String get liveSectionRecommended;

  /// No description provided for @liveSectionFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get liveSectionFollowing;

  /// No description provided for @liveSectionHistory.
  ///
  /// In en, this message translates to:
  /// **'Watch History'**
  String get liveSectionHistory;

  /// No description provided for @tabBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get tabBrowse;

  /// No description provided for @tabSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get tabSearch;

  /// No description provided for @tabSearchQuery.
  ///
  /// In en, this message translates to:
  /// **'Search: {query}'**
  String tabSearchQuery(String query);

  /// No description provided for @tabMessages.
  ///
  /// In en, this message translates to:
  /// **'My Messages'**
  String get tabMessages;

  /// No description provided for @tabOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline Playback'**
  String get tabOffline;

  /// No description provided for @tabCourse.
  ///
  /// In en, this message translates to:
  /// **'Course · {id}'**
  String tabCourse(String id);

  /// No description provided for @tabPgc.
  ///
  /// In en, this message translates to:
  /// **'Movies & Series · {id}'**
  String tabPgc(String id);

  /// No description provided for @tabLiveRoom.
  ///
  /// In en, this message translates to:
  /// **'Live · {id}'**
  String tabLiveRoom(String id);

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'User Profile · {id}'**
  String tabProfile(String id);

  /// No description provided for @tabTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic · {id}'**
  String tabTopic(String id);

  /// No description provided for @tabArticle.
  ///
  /// In en, this message translates to:
  /// **'Article · {id}'**
  String tabArticle(String id);

  /// No description provided for @tabArticleCollection.
  ///
  /// In en, this message translates to:
  /// **'Article Collection · {id}'**
  String tabArticleCollection(String id);

  /// No description provided for @tabDynamicDetail.
  ///
  /// In en, this message translates to:
  /// **'Post Details'**
  String get tabDynamicDetail;

  /// No description provided for @tabBrowsePrefixed.
  ///
  /// In en, this message translates to:
  /// **'Browse · {title}'**
  String tabBrowsePrefixed(String title);

  /// No description provided for @tabClose.
  ///
  /// In en, this message translates to:
  /// **'Close {title}'**
  String tabClose(String title);

  /// No description provided for @tabMute.
  ///
  /// In en, this message translates to:
  /// **'Mute tab'**
  String get tabMute;

  /// No description provided for @tabUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute tab'**
  String get tabUnmute;

  /// No description provided for @tabNew.
  ///
  /// In en, this message translates to:
  /// **'New tab'**
  String get tabNew;

  /// No description provided for @tabLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You can open up to {count} tabs. Close an unused tab first.'**
  String tabLimitReached(int count);

  /// No description provided for @exitTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit BiliSail?'**
  String get exitTitle;

  /// No description provided for @exitMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit the app?'**
  String get exitMessage;

  /// No description provided for @playbackWindowFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the separate playback window. The current playback page was kept. Try again or switch the navigation mode.'**
  String get playbackWindowFailed;

  /// No description provided for @backToPlayback.
  ///
  /// In en, this message translates to:
  /// **'Back to playback'**
  String get backToPlayback;

  /// No description provided for @backToPreviousVideo.
  ///
  /// In en, this message translates to:
  /// **'Back to previous video'**
  String get backToPreviousVideo;

  /// No description provided for @closePlayback.
  ///
  /// In en, this message translates to:
  /// **'Close playback'**
  String get closePlayback;

  /// No description provided for @goToPlayerPage.
  ///
  /// In en, this message translates to:
  /// **'Go to player page'**
  String get goToPlayerPage;

  /// No description provided for @backToPreviousPage.
  ///
  /// In en, this message translates to:
  /// **'Back to previous page'**
  String get backToPreviousPage;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goToHome;

  /// No description provided for @sidebarExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand sidebar'**
  String get sidebarExpand;

  /// No description provided for @sidebarCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse sidebar'**
  String get sidebarCollapse;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsResetDefaults.
  ///
  /// In en, this message translates to:
  /// **'Restore Defaults'**
  String get settingsResetDefaults;

  /// No description provided for @settingsResetMessage.
  ///
  /// In en, this message translates to:
  /// **'All app settings, including shortcuts, will be restored to this platform\'s defaults and saved immediately. Your account, watch history and downloads are not affected.'**
  String get settingsResetMessage;

  /// No description provided for @settingsResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get settingsResetConfirm;

  /// No description provided for @settingsResetDone.
  ///
  /// In en, this message translates to:
  /// **'Restored this platform\'s default settings'**
  String get settingsResetDone;

  /// No description provided for @settingsResetFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t restore default settings. Please try again.'**
  String get settingsResetFailed;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save settings. Please try again.'**
  String get settingsSaveFailed;

  /// No description provided for @settingsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load settings'**
  String get settingsLoadFailed;

  /// No description provided for @settingsCategoryAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsCategoryAppearance;

  /// No description provided for @settingsCategoryCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get settingsCategoryCache;

  /// No description provided for @settingsCategoryRecommendation.
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get settingsCategoryRecommendation;

  /// No description provided for @settingsCategoryShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get settingsCategoryShortcuts;

  /// No description provided for @settingsCategoryPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get settingsCategoryPlayback;

  /// No description provided for @settingsCategoryDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Danmaku'**
  String get settingsCategoryDanmaku;

  /// No description provided for @settingsCategorySubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get settingsCategorySubtitles;

  /// No description provided for @settingsCategorySponsorBlock.
  ///
  /// In en, this message translates to:
  /// **'SponsorBlock'**
  String get settingsCategorySponsorBlock;

  /// No description provided for @settingsCategoryAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsCategoryAbout;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageVietnamese.
  ///
  /// In en, this message translates to:
  /// **'Tiếng Việt'**
  String get languageVietnamese;

  /// No description provided for @languageHint.
  ///
  /// In en, this message translates to:
  /// **'System Default follows your device language. English is used when the device language isn\'t supported.'**
  String get languageHint;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSection;

  /// No description provided for @orientationTitle.
  ///
  /// In en, this message translates to:
  /// **'App Orientation'**
  String get orientationTitle;

  /// No description provided for @orientationPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get orientationPortrait;

  /// No description provided for @orientationLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get orientationLandscape;

  /// No description provided for @orientationHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic keeps portrait for browsing on narrow mobile devices and adapts to the system orientation or window size elsewhere. Portrait or Landscape locks ordinary pages. Fullscreen playback always follows the video orientation.'**
  String get orientationHint;

  /// No description provided for @navModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Page Navigation Mode'**
  String get navModeTitle;

  /// No description provided for @navModeSingle.
  ///
  /// In en, this message translates to:
  /// **'Single tab'**
  String get navModeSingle;

  /// No description provided for @navModeDual.
  ///
  /// In en, this message translates to:
  /// **'Dual tabs'**
  String get navModeDual;

  /// No description provided for @navModeMultiple.
  ///
  /// In en, this message translates to:
  /// **'Multiple tabs'**
  String get navModeMultiple;

  /// No description provided for @predictiveBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Predictive Back Animation'**
  String get predictiveBackTitle;

  /// No description provided for @predictiveBackDescription.
  ///
  /// In en, this message translates to:
  /// **'Preview the previous page during the back gesture. Only applies to the bottom bar layout; back navigation still works when turned off.'**
  String get predictiveBackDescription;

  /// No description provided for @closeTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Close Tabs (multi-select)'**
  String get closeTabTitle;

  /// No description provided for @closeTabMiddleClick.
  ///
  /// In en, this message translates to:
  /// **'Middle click'**
  String get closeTabMiddleClick;

  /// No description provided for @closeTabRightClick.
  ///
  /// In en, this message translates to:
  /// **'Right click'**
  String get closeTabRightClick;

  /// No description provided for @closeTabDoubleClick.
  ///
  /// In en, this message translates to:
  /// **'Double click'**
  String get closeTabDoubleClick;

  /// No description provided for @closeTabHint.
  ///
  /// In en, this message translates to:
  /// **'Click a tab at the top with the selected method to close it. Pinned tabs can\'t be closed.'**
  String get closeTabHint;

  /// No description provided for @navModeHint.
  ///
  /// In en, this message translates to:
  /// **'Android and iOS default to a single tab; other platforms default to dual tabs. A single tab goes back in visit order and keeps its state when returning to the player. On Windows and macOS, dual tabs use a separate playback window; on Android and iOS they switch between browsing and playback inside the app. Multiple tabs can keep several pages open. Switching modes keeps open pages. On macOS, restart the app after switching to dual tabs.'**
  String get navModeHint;

  /// No description provided for @navBarModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar Mode'**
  String get navBarModeTitle;

  /// No description provided for @navBarModeBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom bar'**
  String get navBarModeBottom;

  /// No description provided for @navBarModeSidebar.
  ///
  /// In en, this message translates to:
  /// **'Sidebar'**
  String get navBarModeSidebar;

  /// No description provided for @navBarModeHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic switches between the bottom bar and the sidebar based on window width. You can also pin either one.'**
  String get navBarModeHint;

  /// No description provided for @featuredEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Featured Entry'**
  String get featuredEntryTitle;

  /// No description provided for @featuredEntryDescription.
  ///
  /// In en, this message translates to:
  /// **'Show the Featured entry in the bottom bar and the sidebar.'**
  String get featuredEntryDescription;

  /// No description provided for @sidebarStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'Sidebar Style'**
  String get sidebarStyleTitle;

  /// No description provided for @sidebarStyleAuto.
  ///
  /// In en, this message translates to:
  /// **'Follow window width'**
  String get sidebarStyleAuto;

  /// No description provided for @sidebarStyleExpanded.
  ///
  /// In en, this message translates to:
  /// **'Full sidebar'**
  String get sidebarStyleExpanded;

  /// No description provided for @sidebarStyleCompact.
  ///
  /// In en, this message translates to:
  /// **'Icon above label'**
  String get sidebarStyleCompact;

  /// No description provided for @sidebarStyleHint.
  ///
  /// In en, this message translates to:
  /// **'Following the window width expands the sidebar at the thresholds below. Use the top-left button to collapse or expand it. On landscape mobile screens the expand button only appears while the sidebar is collapsed.'**
  String get sidebarStyleHint;

  /// No description provided for @coverRatioHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home Card Cover Ratio'**
  String get coverRatioHomeTitle;

  /// No description provided for @coverRatioHomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Applies to video and live cards in the home tabs, live and search results.'**
  String get coverRatioHomeDescription;

  /// No description provided for @coverRatioDynamicTitle.
  ///
  /// In en, this message translates to:
  /// **'Feed Card Cover Ratio'**
  String get coverRatioDynamicTitle;

  /// No description provided for @coverRatioDynamicDescription.
  ///
  /// In en, this message translates to:
  /// **'Applies to the video card grid in Video Feed.'**
  String get coverRatioDynamicDescription;

  /// No description provided for @coverRatioMineTitle.
  ///
  /// In en, this message translates to:
  /// **'Mine Card Cover Ratio'**
  String get coverRatioMineTitle;

  /// No description provided for @coverRatioMineDescription.
  ///
  /// In en, this message translates to:
  /// **'Applies to Watch Later, My Favorites, Watch History, and videos in favorite folders on profile and uploader pages.'**
  String get coverRatioMineDescription;

  /// No description provided for @playbackSidebarWidthTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback Page Sidebar Width'**
  String get playbackSidebarWidthTitle;

  /// No description provided for @playbackSidebarWidthUnit.
  ///
  /// In en, this message translates to:
  /// **' logical px'**
  String get playbackSidebarWidthUnit;

  /// No description provided for @splitLayoutHint.
  ///
  /// In en, this message translates to:
  /// **'Shared by the side-by-side layouts of videos, movies and series, live streams and courses. Defaults to 380. On narrow windows space is reserved for the player.'**
  String get splitLayoutHint;

  /// No description provided for @splitVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Video Page Split Layout'**
  String get splitVideoTitle;

  /// No description provided for @splitPgcTitle.
  ///
  /// In en, this message translates to:
  /// **'Series Page Split Layout'**
  String get splitPgcTitle;

  /// No description provided for @splitCourseTitle.
  ///
  /// In en, this message translates to:
  /// **'Course Page Split Layout'**
  String get splitCourseTitle;

  /// No description provided for @splitLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Page Split Layout'**
  String get splitLiveTitle;

  /// No description provided for @splitInfoRight.
  ///
  /// In en, this message translates to:
  /// **'Info on the right'**
  String get splitInfoRight;

  /// No description provided for @splitInfoBelow.
  ///
  /// In en, this message translates to:
  /// **'Info below'**
  String get splitInfoBelow;

  /// No description provided for @splitAutoHint.
  ///
  /// In en, this message translates to:
  /// **'In the side-by-side layout, Automatic moves the info below the picture when there is enough blank space above and below it.'**
  String get splitAutoHint;

  /// No description provided for @defaultFeedTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Default Feed Tab'**
  String get defaultFeedTabTitle;

  /// No description provided for @defaultFeedTabHint.
  ///
  /// In en, this message translates to:
  /// **'The selected tab opens the first time you enter the feed page. Manual switches are kept for this session. Changes apply the next time you enter the feed page.'**
  String get defaultFeedTabHint;

  /// No description provided for @themeTitle.
  ///
  /// In en, this message translates to:
  /// **'App Theme'**
  String get themeTitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @interfaceScaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Interface Scale'**
  String get interfaceScaleTitle;

  /// No description provided for @interfaceScaleHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic follows the desktop or system scale. A manual scale is relative to the platform\'s original interface size.'**
  String get interfaceScaleHint;

  /// No description provided for @fontTitle.
  ///
  /// In en, this message translates to:
  /// **'Interface Font'**
  String get fontTitle;

  /// No description provided for @fontDouyinSans.
  ///
  /// In en, this message translates to:
  /// **'Douyin Sans'**
  String get fontDouyinSans;

  /// No description provided for @fontSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get fontSystemDefault;

  /// No description provided for @fontPreview.
  ///
  /// In en, this message translates to:
  /// **'Font preview: Bilibili BiliSail · Aa 0123456789'**
  String get fontPreview;

  /// No description provided for @scrollAnimationTitle.
  ///
  /// In en, this message translates to:
  /// **'Scroll Animation'**
  String get scrollAnimationTitle;

  /// No description provided for @scrollAnimationSpring.
  ///
  /// In en, this message translates to:
  /// **'Classic spring'**
  String get scrollAnimationSpring;

  /// No description provided for @scrollAnimationChromium.
  ///
  /// In en, this message translates to:
  /// **'Chromium smooth'**
  String get scrollAnimationChromium;

  /// No description provided for @scrollAnimationMultiplatform.
  ///
  /// In en, this message translates to:
  /// **'Multi-platform smooth'**
  String get scrollAnimationMultiplatform;

  /// No description provided for @scrollAnimationHint.
  ///
  /// In en, this message translates to:
  /// **'Used for the desktop mouse wheel. The current scroll position is kept when switching.'**
  String get scrollAnimationHint;

  /// No description provided for @chromiumCurveTitle.
  ///
  /// In en, this message translates to:
  /// **'Chromium Animation Type'**
  String get chromiumCurveTitle;

  /// No description provided for @multiplatformHint.
  ///
  /// In en, this message translates to:
  /// **'smooth_scroll_multiplatform: base duration 380 ms and 2× distance. The multipliers below adjust on top of that.'**
  String get multiplatformHint;

  /// No description provided for @scrollDistanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Scroll Distance Multiplier'**
  String get scrollDistanceTitle;

  /// No description provided for @scrollDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Animation Duration Multiplier'**
  String get scrollDurationTitle;

  /// No description provided for @scrollDurationHint.
  ///
  /// In en, this message translates to:
  /// **'The default multiplier is 1.30; 1.00 is the original animation duration. Higher values give a gentler transition. Only affects the mouse wheel.'**
  String get scrollDurationHint;

  /// No description provided for @scrollResetParameters.
  ///
  /// In en, this message translates to:
  /// **'Restore Default Scroll Parameters'**
  String get scrollResetParameters;

  /// No description provided for @wheelDampingTitle.
  ///
  /// In en, this message translates to:
  /// **'Wheel Damping Ratio'**
  String get wheelDampingTitle;

  /// No description provided for @wheelDampingHint.
  ///
  /// In en, this message translates to:
  /// **'Used by the classic spring animation and applied when you release the slider. Defaults to 1.30. Below 1 is bouncier; above 1 settles more gently.'**
  String get wheelDampingHint;

  /// No description provided for @wheelDampingReset.
  ///
  /// In en, this message translates to:
  /// **'Restore Default Damping Ratio'**
  String get wheelDampingReset;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
