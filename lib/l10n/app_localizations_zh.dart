// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => '哔帆';

  @override
  String get playbackWindowTitle => '哔帆 · 播放';

  @override
  String get actionCancel => '取消';

  @override
  String get actionExit => '退出';

  @override
  String get optionAutomatic => '自动';

  @override
  String get navHome => '首页';

  @override
  String get navFeatured => '精选';

  @override
  String get navDynamic => '动态';

  @override
  String get navLive => '直播';

  @override
  String get navMine => '我的';

  @override
  String get navMessages => '消息';

  @override
  String get navDownloads => '下载';

  @override
  String get navSettings => '设置';

  @override
  String get watchHistory => '观看历史';

  @override
  String get channelRecommended => '推荐';

  @override
  String get channelPopular => '热门';

  @override
  String get channelDynamic => '动态';

  @override
  String get channelVideoDynamic => '视频动态';

  @override
  String get channelLive => '直播';

  @override
  String get channelBangumi => '番剧';

  @override
  String get channelGuochuang => '国创';

  @override
  String get channelCinema => '放映厅';

  @override
  String get channelCategories => '分区';

  @override
  String get channelRanking => '排行榜';

  @override
  String get channelWatchLater => '稍后再看';

  @override
  String get channelFavorites => '我的收藏';

  @override
  String get liveSectionRecommended => '推荐直播';

  @override
  String get liveSectionFollowing => '我的关注';

  @override
  String get liveSectionHistory => '观看记录';

  @override
  String get tabBrowse => '浏览';

  @override
  String get tabSearch => '搜索';

  @override
  String tabSearchQuery(String query) {
    return '搜索：$query';
  }

  @override
  String get tabMessages => '我的消息';

  @override
  String get tabOffline => '离线播放';

  @override
  String tabCourse(String id) {
    return '课程 · $id';
  }

  @override
  String tabPgc(String id) {
    return '影视 · $id';
  }

  @override
  String tabLiveRoom(String id) {
    return '直播 · $id';
  }

  @override
  String tabProfile(String id) {
    return '用户主页 · $id';
  }

  @override
  String tabTopic(String id) {
    return '话题 · $id';
  }

  @override
  String tabArticle(String id) {
    return '专栏 · $id';
  }

  @override
  String tabArticleCollection(String id) {
    return '文集 · $id';
  }

  @override
  String get tabDynamicDetail => '动态详情';

  @override
  String tabBrowsePrefixed(String title) {
    return '浏览 · $title';
  }

  @override
  String tabClose(String title) {
    return '关闭$title';
  }

  @override
  String get tabMute => '将标签页静音';

  @override
  String get tabUnmute => '取消标签页静音';

  @override
  String get tabNew => '新建标签页';

  @override
  String tabLimitReached(int count) {
    return '最多打开 $count 个标签页，请先关闭不用的标签';
  }

  @override
  String get exitTitle => '退出哔帆？';

  @override
  String get exitMessage => '确定要退出应用吗？';

  @override
  String get playbackWindowFailed => '独立播放窗口未能打开，已保留当前播放页面，请重试或切换导航模式';

  @override
  String get backToPlayback => '返回播放';

  @override
  String get backToPreviousVideo => '返回上一视频';

  @override
  String get closePlayback => '关闭播放';

  @override
  String get goToPlayerPage => '回到播放页';

  @override
  String get backToPreviousPage => '返回上一页';

  @override
  String get goToHome => '回到主页';

  @override
  String get sidebarExpand => '展开侧栏';

  @override
  String get sidebarCollapse => '收起侧栏';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsResetDefaults => '恢复默认设置';

  @override
  String get settingsResetMessage =>
      '将所有应用设置（包括快捷键）恢复为当前平台的默认值，并立即保存。账号、观看记录和下载内容不受影响。';

  @override
  String get settingsResetConfirm => '确认恢复';

  @override
  String get settingsResetDone => '已恢复当前平台的默认设置';

  @override
  String get settingsResetFailed => '恢复默认设置失败，请重试';

  @override
  String get settingsSaveFailed => '设置保存失败，请重试';

  @override
  String get settingsLoadFailed => '设置加载失败';

  @override
  String get settingsCategoryAppearance => '外观';

  @override
  String get settingsCategoryCache => '缓存';

  @override
  String get settingsCategoryRecommendation => '推荐流';

  @override
  String get settingsCategoryShortcuts => '快捷键';

  @override
  String get settingsCategoryPlayback => '播放';

  @override
  String get settingsCategoryDanmaku => '弹幕';

  @override
  String get settingsCategorySubtitles => '字幕';

  @override
  String get settingsCategorySponsorBlock => '空降助手';

  @override
  String get settingsCategoryAbout => '关于';

  @override
  String get languageTitle => '语言';

  @override
  String get languageSystem => '系统语言';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageHint => '跟随系统时使用设备语言；设备语言不受支持时使用英文。';

  @override
  String get appearanceSection => '外观';

  @override
  String get orientationTitle => '应用方向';

  @override
  String get orientationPortrait => '竖屏';

  @override
  String get orientationLandscape => '横屏';

  @override
  String get orientationHint =>
      '自动：窄屏移动设备浏览时保持竖屏，其他设备按系统方向或窗口尺寸自适应；竖屏或横屏：固定普通页面方向。播放全屏始终按视频方向自动选择。';

  @override
  String get navModeTitle => '页面导航模式';

  @override
  String get navModeSingle => '单标签页';

  @override
  String get navModeDual => '双标签页';

  @override
  String get navModeMultiple => '多标签页';

  @override
  String get predictiveBackTitle => '预测式返回动画';

  @override
  String get predictiveBackDescription => '返回手势时预览上一页，仅底栏布局生效；关闭后仍可正常返回。';

  @override
  String get closeTabTitle => '关闭标签页（可多选）';

  @override
  String get closeTabMiddleClick => '鼠标中键';

  @override
  String get closeTabRightClick => '鼠标右键';

  @override
  String get closeTabDoubleClick => '鼠标双击';

  @override
  String get closeTabHint => '使用所选方式点击顶部标签页即可关闭该页；固定标签页无法关闭。';

  @override
  String get navModeHint =>
      'Android 和 iOS 默认单标签页，其他平台默认双标签页。单标签页按访问顺序返回，回到播放页时保留状态。双标签页在 Windows 和 macOS 使用独立播放窗口，在 Android 和 iOS 应用内切换浏览与播放。多标签页可保留多个页面。切换模式保留未关闭页面。macOS 切换到双标签页后需重启应用。';

  @override
  String get navBarModeTitle => '导航栏模式';

  @override
  String get navBarModeBottom => '底栏';

  @override
  String get navBarModeSidebar => '侧边栏';

  @override
  String get navBarModeHint => '自动模式根据窗口宽度切换底栏和侧边栏；也可固定使用底栏或侧边栏。';

  @override
  String get featuredEntryTitle => '显示精选入口';

  @override
  String get featuredEntryDescription => '在底栏和侧边栏显示精选入口。';

  @override
  String get sidebarStyleTitle => '侧栏样式';

  @override
  String get sidebarStyleAuto => '随窗口宽度';

  @override
  String get sidebarStyleExpanded => '完整侧栏';

  @override
  String get sidebarStyleCompact => '图标文字上下';

  @override
  String get sidebarStyleHint =>
      '随窗口宽度模式按下方阈值展开。左上角可收放侧栏，移动端横屏时仅在侧栏已收起时显示展开按钮。';

  @override
  String get coverRatioHomeTitle => '首页卡片封面比例';

  @override
  String get coverRatioHomeDescription => '用于首页各子标签、直播和搜索结果中的视频卡与直播卡。';

  @override
  String get coverRatioDynamicTitle => '动态卡片封面比例';

  @override
  String get coverRatioDynamicDescription => '用于「视频动态」的视频卡网格。';

  @override
  String get coverRatioMineTitle => '我的卡片封面比例';

  @override
  String get coverRatioMineDescription =>
      '用于稍后再看、我的收藏、历史记录，以及个人空间和 UP 主空间收藏夹里的视频。';

  @override
  String get playbackSidebarWidthTitle => '播放页右侧栏宽度';

  @override
  String get playbackSidebarWidthUnit => ' 逻辑像素';

  @override
  String get splitLayoutHint => '视频、影视、直播和课程的左右布局共用，默认 380。窗口较窄时会为播放器保留空间。';

  @override
  String get splitVideoTitle => '视频页左右布局样式';

  @override
  String get splitPgcTitle => '番剧页左右布局样式';

  @override
  String get splitCourseTitle => '课程页左右布局样式';

  @override
  String get splitLiveTitle => '直播页左右布局样式';

  @override
  String get splitInfoRight => '信息在右侧';

  @override
  String get splitInfoBelow => '信息在下方';

  @override
  String get splitAutoHint => '进入左右布局后，自动模式会在画面上下留白足够时将信息放到画面下方。';

  @override
  String get defaultFeedTabTitle => '动态页默认标签';

  @override
  String get defaultFeedTabHint =>
      '首次进入动态页时打开所选标签，本次运行内保留手动切换；修改此设置后，下次进入动态页生效。';

  @override
  String get themeTitle => '应用主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get interfaceScaleTitle => '界面缩放';

  @override
  String get interfaceScaleHint => '自动跟随桌面或系统缩放。手动倍率基于平台原有的界面大小。';

  @override
  String get fontTitle => '界面字体';

  @override
  String get fontDouyinSans => '抖音美好体';

  @override
  String get fontSystemDefault => '系统默认';

  @override
  String get fontPreview => '字体预览：哔哩哔哩 BiliSail（哔帆） · Aa 0123456789';

  @override
  String get scrollAnimationTitle => '滚动动画';

  @override
  String get scrollAnimationSpring => '原有弹簧';

  @override
  String get scrollAnimationChromium => 'Chromium 平滑';

  @override
  String get scrollAnimationMultiplatform => '多平台平滑';

  @override
  String get scrollAnimationHint => '用于桌面鼠标滚轮，切换时保留当前滚动位置。';

  @override
  String get chromiumCurveTitle => 'Chromium 动画类型';

  @override
  String get multiplatformHint =>
      'smooth_scroll_multiplatform：基础时长 380 毫秒、距离 2 倍；下方倍率在此基础上调整。';

  @override
  String get scrollDistanceTitle => '滚动距离倍率';

  @override
  String get scrollDurationTitle => '动画时长倍率';

  @override
  String get scrollDurationHint => '默认倍率 1.30；1.00 为原始动画时长。数值越大，过渡越舒缓。只影响鼠标滚轮。';

  @override
  String get scrollResetParameters => '恢复默认滚动参数';

  @override
  String get wheelDampingTitle => '滚轮阻尼比';

  @override
  String get wheelDampingHint =>
      '用于原有弹簧动画，释放滑块后生效，默认 1.30。小于 1 更有弹性，大于 1 收尾更缓和。';

  @override
  String get wheelDampingReset => '恢复默认阻尼比';
}
