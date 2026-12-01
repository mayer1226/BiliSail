import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/ui/page_tab_style.dart';
import '../../../shared/ui/paging_tab_strip.dart';
import '../../../shared/ui/smooth_scroll_behavior.dart';
import '../../../shared/ui/state_view.dart';
import '../../../shared/ui/retained_tab_view.dart';
import '../../../shared/ui/system_font_picker.dart';
import '../../../shared/ui/danmaku_settings_controls.dart';
import '../../../shared/ui/android_audio_output_settings.dart';
import '../../../shared/ui/player_controls_mode_setting.dart';
import '../../../shared/ui/app_notice.dart';
import '../../../shared/ui/app_dialog.dart';
import '../../../shared/ui/playback_rate_options_setting.dart';
import '../application/settings_controller.dart';
import '../application/app_update_controller.dart';
import '../domain/app_update.dart';
import '../../../domain/responsive_layout_settings.dart';
import '../domain/app_settings.dart';
import '../domain/settings_category.dart';
import 'shortcut_settings_section.dart';
import 'settings_category_label.dart';
import '../../../l10n/l10n.dart';
import 'app_icon_settings.dart';
import 'recommendation_settings_section.dart';
import 'responsive_layout_settings_controls.dart';
import 'cdn_settings_tile.dart';
import 'playback_cache_settings_tile.dart';
import 'log_export_button.dart';

const _usageNotice = <Widget>[
  Text('本应用是哔哩哔哩第三方客户端，视频、影视、直播、课程及相关内容均来自哔哩哔哩，与官方无隶属关系。'),
  SizedBox(height: 8),
  Text('本程序仅供学习交流与编程技术研究使用。'),
  SizedBox(height: 8),
  Text('如果侵犯了您的合法权益，请及时联系开发者，我们会第一时间处理并删除相关内容。'),
];

final class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({
    super.key,
    this.category = SettingsCategory.appearance,
    this.onCategoryChanged,
  });
  final SettingsCategory category;
  final ValueChanged<SettingsCategory>? onCategoryChanged;

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

final class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late SettingsCategory _category = widget.category;
  final _categoryPages = <SettingsCategory, Widget>{};
  bool _resetting = false;
  // The retained settings page must not own the home channel strip's progress.
  late final _progress = TabPagingProgress(widget.category.index.toDouble());

  @override
  void didUpdateWidget(SettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.category != widget.category) _category = widget.category;
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  void _selectCategory(SettingsCategory category) {
    final onChanged = widget.onCategoryChanged;
    if (onChanged == null) {
      setState(() => _category = category);
    } else {
      onChanged(category);
    }
  }

  Future<void> _resetSettings() async {
    setState(() => _resetting = true);
    try {
      final confirmed = await showAppDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(context.l10n.settingsResetDefaults),
          content: Text(context.l10n.settingsResetMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l10n.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.l10n.settingsResetConfirm),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
      await ref.read(settingsControllerProvider.notifier).resetToDefaults();
      if (mounted) showAppNotice(context, context.l10n.settingsResetDone);
    } catch (_) {
      if (mounted) showAppNotice(context, context.l10n.settingsResetFailed);
    } finally {
      if (mounted) setState(() => _resetting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
            final compact = constraints.maxWidth < 600 * textScale;
            final resetEnabled =
                !_resetting && ref.watch(settingsControllerProvider).hasValue;
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
              // Keep the button elements mounted when resizing during export.
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.settingsTitle,
                      key: const ValueKey('settings-page-title'),
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(height: 20 / 16),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 24),
                  if (compact)
                    IconButton(
                      key: const ValueKey('reset-settings'),
                      tooltip: context.l10n.settingsResetDefaults,
                      constraints: const BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                      onPressed: resetEnabled ? _resetSettings : null,
                      icon: const Icon(Icons.restore),
                    )
                  else
                    TextButton.icon(
                      key: const ValueKey('reset-settings'),
                      onPressed: resetEnabled ? _resetSettings : null,
                      icon: const Icon(Icons.restore),
                      label: Text(context.l10n.settingsResetDefaults),
                    ),
                  const SizedBox(width: 8),
                  LogExportButton(compact: compact),
                ],
              ),
            );
          },
        ),
        SizedBox(
          height: PageTabStyle.barHeight,
          child: ScrollConfiguration(
            behavior: const SmoothScrollBehavior(horizontalMouseWheel: true),
            child: SingleChildScrollView(
              key: const ValueKey('settings-category-strip'),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: PagingTabStrip<SettingsCategory>(
                tabs: SettingsCategory.values,
                value: _category,
                progress: _progress,
                itemKey: (category) =>
                    ValueKey('settings-category-${category.name}'),
                buttonStyle: PageTabStyle.buttonStyle(context, fontSize: 14),
                labelBuilder: (context, category) =>
                    PageTabStyle.label(category.localized(context.l10n)),
                onSelected: _selectCategory,
              ),
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: RetainedTabView<SettingsCategory>(
            tabs: SettingsCategory.values,
            value: _category,
            viewKey: const ValueKey('settings-category-swipe'),
            progress: _progress,
            onChanged: _selectCategory,
            // Categories read settings through their own Consumer. Navigation
            // changes the selection, not the retained form's configuration.
            pageBuilder: (context, category, active) =>
                _categoryPages.putIfAbsent(
                  category,
                  () => _SettingsCategoryPage(category: category),
                ),
          ),
        ),
      ],
    );
  }
}

final class _SettingsCategoryPage extends ConsumerStatefulWidget {
  const _SettingsCategoryPage({required this.category});
  final SettingsCategory category;
  @override
  ConsumerState<_SettingsCategoryPage> createState() =>
      _SettingsCategoryPageState();
}

final class _SettingsCategoryPageState
    extends ConsumerState<_SettingsCategoryPage> {
  Future<void> _save(Future<void> Function() action) async {
    try {
      await action();
    } catch (_) {
      if (mounted) {
        showAppNotice(context, context.l10n.settingsSaveFailed);
      }
    }
  }

  Widget _toggle(
    String title,
    bool value,
    Future<void> Function(bool)? save, [
    String? description,
  ]) => SwitchListTile.adaptive(
    contentPadding: EdgeInsets.zero,
    title: Text(title),
    subtitle: description == null ? null : Text(description),
    value: value,
    onChanged: save == null ? null : (v) => _save(() => save(v)),
  );
  Widget _choices<T>(
    String title,
    T value,
    Map<T, String> choices,
    Future<void> Function(T) save, {
    bool enabled = true,
  }) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final entry in choices.entries)
              ChoiceChip(
                label: Text(entry.value),
                selected: value == entry.key,
                onSelected: enabled
                    ? (_) => _save(() => save(entry.key))
                    : null,
              ),
          ],
        ),
      ],
    ),
  );
  Widget _slider(
    String title,
    double value,
    double min,
    double max,
    Future<void> Function(double) save, [
    String suffix = '',
    bool continuous = false,
    bool enabled = true,
    int? divisions,
  ]) => _SettingSlider(
    title: title,
    value: value,
    min: min,
    max: max,
    suffix: suffix,
    continuous: continuous,
    enabled: enabled,
    divisions: divisions,
    save: (v) => _save(() => save(v)),
  );
  Widget _section(String title, List<Widget> children) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Material(
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Theme.of(context).dividerColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    ),
  );
  @override
  Widget build(BuildContext context) {
    final controller = ref.read(settingsControllerProvider.notifier);
    return ListView(
      key: PageStorageKey('settings-${widget.category.name}'),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      children: [
        ref
            .watch(settingsControllerProvider)
            .when(
              loading: () => const StateView.loading(),
              error: (_, _) => StateView.error(
                message: context.l10n.settingsLoadFailed,
                onAction: () => ref.invalidate(settingsControllerProvider),
              ),
              data: (s) => Align(
                alignment: Alignment.topLeft,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (widget.category == SettingsCategory.appearance)
                        _section(context.l10n.appearanceSection, [
                          AppIconSettings(value: s.appIcon),
                          _choices(context.l10n.languageTitle, s.language, {
                            AppLanguagePreference.system:
                                context.l10n.languageSystem,
                            AppLanguagePreference.english:
                                context.l10n.languageEnglish,
                            AppLanguagePreference.vietnamese:
                                context.l10n.languageVietnamese,
                          }, controller.setLanguage),
                          Text(
                            context.l10n.languageHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(
                            context.l10n.orientationTitle,
                            s.orientation,
                            {
                              AppOrientationPreference.automatic:
                                  context.l10n.optionAutomatic,
                              AppOrientationPreference.portrait:
                                  context.l10n.orientationPortrait,
                              AppOrientationPreference.landscape:
                                  context.l10n.orientationLandscape,
                            },
                            controller.setOrientation,
                          ),
                          Text(
                            context.l10n.orientationHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(
                            context.l10n.navModeTitle,
                            s.navigationMode,
                            {
                              WorkspaceNavigationMode.singlePage:
                                  context.l10n.navModeSingle,
                              WorkspaceNavigationMode.dualTabs:
                                  context.l10n.navModeDual,
                              WorkspaceNavigationMode.multipleTabs:
                                  context.l10n.navModeMultiple,
                            },
                            controller.setNavigationMode,
                          ),
                          if (defaultTargetPlatform == TargetPlatform.android)
                            _toggle(
                              context.l10n.predictiveBackTitle,
                              s.predictiveBackEnabled,
                              controller.setPredictiveBackEnabled,
                              context.l10n.predictiveBackDescription,
                            ),
                          if (s.navigationMode ==
                              WorkspaceNavigationMode.multipleTabs)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(context.l10n.closeTabTitle),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      for (final (label, selected, save) in [
                                        (
                                          context.l10n.closeTabMiddleClick,
                                          s.closeTabOnMiddleClick,
                                          controller.setCloseTabOnMiddleClick,
                                        ),
                                        (
                                          context.l10n.closeTabRightClick,
                                          s.closeTabOnRightClick,
                                          controller.setCloseTabOnRightClick,
                                        ),
                                        (
                                          context.l10n.closeTabDoubleClick,
                                          s.closeTabOnDoubleClick,
                                          controller.setCloseTabOnDoubleClick,
                                        ),
                                      ])
                                        FilterChip(
                                          label: Text(label),
                                          selected: selected,
                                          onSelected: (value) =>
                                              _save(() => save(value)),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    context.l10n.closeTabHint,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          Text(
                            context.l10n.navModeHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(
                            context.l10n.navBarModeTitle,
                            s.navigationBarMode,
                            {
                              NavigationBarMode.automatic:
                                  context.l10n.optionAutomatic,
                              NavigationBarMode.bottom:
                                  context.l10n.navBarModeBottom,
                              NavigationBarMode.sidebar:
                                  context.l10n.navBarModeSidebar,
                            },
                            controller.setNavigationBarMode,
                          ),
                          Text(
                            context.l10n.navBarModeHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _toggle(
                            context.l10n.featuredEntryTitle,
                            s.showFeaturedNavigation,
                            controller.setShowFeaturedNavigation,
                            context.l10n.featuredEntryDescription,
                          ),
                          _choices(
                            context.l10n.sidebarStyleTitle,
                            s.sidebarStyle,
                            {
                              SidebarStyle.automatic:
                                  context.l10n.sidebarStyleAuto,
                              SidebarStyle.expanded:
                                  context.l10n.sidebarStyleExpanded,
                              SidebarStyle.compact:
                                  context.l10n.sidebarStyleCompact,
                            },
                            controller.setSidebarStyle,
                          ),
                          Text(
                            context.l10n.sidebarStyleHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          for (final (group, label, description) in [
                            (
                              CardCoverGroup.home,
                              context.l10n.coverRatioHomeTitle,
                              context.l10n.coverRatioHomeDescription,
                            ),
                            (
                              CardCoverGroup.videoDynamic,
                              context.l10n.coverRatioDynamicTitle,
                              context.l10n.coverRatioDynamicDescription,
                            ),
                            (
                              CardCoverGroup.mine,
                              context.l10n.coverRatioMineTitle,
                              context.l10n.coverRatioMineDescription,
                            ),
                          ]) ...[
                            _choices(
                              label,
                              s.responsiveLayout.cardCoverRatioFor(group),
                              const {
                                CardCoverRatio.widescreen: '16:9',
                                CardCoverRatio.standard: '4:3',
                              },
                              (ratio) =>
                                  controller.setCardCoverRatio(group, ratio),
                            ),
                            Text(
                              description,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                          ResponsiveLayoutSettingsControls(
                            settings: s.responsiveLayout,
                            onVideoGridChanged:
                                controller.setVideoGridMinWidths,
                            onNavigationChanged:
                                controller.setNavigationBreakpoints,
                            onPlaybackChanged:
                                controller.setPlaybackSideBySideWidth,
                          ),
                          _slider(
                            context.l10n.playbackSidebarWidthTitle,
                            s.responsiveLayout.playbackSidebarWidth,
                            ResponsiveLayoutSettings.minPlaybackSidebarWidth,
                            ResponsiveLayoutSettings.maxPlaybackSidebarWidth,
                            controller.setPlaybackSidebarWidth,
                            context.l10n.playbackSidebarWidthUnit,
                            false,
                            true,
                            (ResponsiveLayoutSettings.maxPlaybackSidebarWidth -
                                    ResponsiveLayoutSettings
                                        .minPlaybackSidebarWidth) ~/
                                10,
                          ),
                          Text(
                            context.l10n.splitLayoutHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          for (final (page, label) in [
                            (
                              PlaybackSplitPage.video,
                              context.l10n.splitVideoTitle,
                            ),
                            (PlaybackSplitPage.pgc, context.l10n.splitPgcTitle),
                            (
                              PlaybackSplitPage.course,
                              context.l10n.splitCourseTitle,
                            ),
                            (
                              PlaybackSplitPage.live,
                              context.l10n.splitLiveTitle,
                            ),
                          ])
                            _choices(
                              label,
                              s.responsiveLayout.playbackSplitStyleFor(page),
                              {
                                PlaybackSplitStyle.automatic:
                                    context.l10n.optionAutomatic,
                                PlaybackSplitStyle.right:
                                    context.l10n.splitInfoRight,
                                PlaybackSplitStyle.below:
                                    context.l10n.splitInfoBelow,
                              },
                              (style) =>
                                  controller.setPlaybackSplitStyle(page, style),
                            ),
                          Text(
                            context.l10n.splitAutoHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(
                            context.l10n.defaultFeedTabTitle,
                            s.defaultDynamicTab,
                            {
                              DynamicPageTab.dynamic:
                                  context.l10n.channelDynamic,
                              DynamicPageTab.videoDynamic:
                                  context.l10n.channelVideoDynamic,
                            },
                            controller.setDefaultDynamicTab,
                          ),
                          Text(
                            context.l10n.defaultFeedTabHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(context.l10n.themeTitle, s.theme, {
                            AppThemePreference.system: context.l10n.themeSystem,
                            AppThemePreference.light: context.l10n.themeLight,
                            AppThemePreference.dark: context.l10n.themeDark,
                          }, controller.setTheme),
                          _choices(
                            context.l10n.interfaceScaleTitle,
                            s.interfaceScale,
                            {
                              for (final scale
                                  in InterfaceScalePreference.values)
                                scale: scale.percent == null
                                    ? context.l10n.optionAutomatic
                                    : '${scale.percent}%',
                            },
                            controller.setInterfaceScale,
                          ),
                          Text(
                            context.l10n.interfaceScaleHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(context.l10n.fontTitle, s.font, {
                            AppFontPreference.douyinSans:
                                context.l10n.fontDouyinSans,
                            AppFontPreference.harmonyOsSans: 'HarmonyOS Sans',
                            AppFontPreference.system:
                                context.l10n.fontSystemDefault,
                          }, controller.setFont),
                          SystemFontPicker(
                            family: s.font == AppFontPreference.installed
                                ? s.systemFontFamily
                                : null,
                            onSelected: (family) =>
                                _save(() => controller.setSystemFont(family)),
                          ),
                          Text(
                            context.l10n.fontPreview,
                            style: TextStyle(fontFamily: s.fontFamily),
                          ),
                          const SizedBox(height: 20),
                          _choices(
                            context.l10n.scrollAnimationTitle,
                            s.wheelScrollAnimation,
                            {
                              WheelScrollAnimation.spring:
                                  context.l10n.scrollAnimationSpring,
                              WheelScrollAnimation.chromium:
                                  context.l10n.scrollAnimationChromium,
                              WheelScrollAnimation.multiplatform:
                                  context.l10n.scrollAnimationMultiplatform,
                            },
                            controller.setWheelScrollAnimation,
                          ),
                          Text(
                            context.l10n.scrollAnimationHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          if (s.wheelScrollAnimation ==
                              WheelScrollAnimation.chromium)
                            _choices(
                              context.l10n.chromiumCurveTitle,
                              s.chromiumScrollCurve,
                              const {
                                ChromiumScrollCurve.easeInOut: 'EaseInOut',
                                ChromiumScrollCurve.impulse: 'Impulse',
                              },
                              controller.setChromiumScrollCurve,
                            ),
                          if (s.wheelScrollAnimation ==
                              WheelScrollAnimation.multiplatform)
                            Text(
                              context.l10n.multiplatformHint,
                              style: const TextStyle(fontSize: 12),
                            ),
                          _slider(
                            context.l10n.scrollDistanceTitle,
                            s.wheelScrollDistanceMultiplier,
                            .25,
                            4,
                            controller.setWheelScrollDistanceMultiplier,
                            '×',
                            false,
                            true,
                            75,
                          ),
                          if (s.wheelScrollAnimation !=
                              WheelScrollAnimation.spring) ...[
                            _slider(
                              context.l10n.scrollDurationTitle,
                              s.wheelScrollDurationMultiplier,
                              .25,
                              3,
                              controller.setWheelScrollDurationMultiplier,
                              '×',
                            ),
                            Text(
                              context.l10n.scrollDurationHint,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                          TextButton(
                            key: const ValueKey(
                              'reset-wheel-scroll-parameters',
                            ),
                            onPressed:
                                s.chromiumScrollCurve ==
                                        ChromiumScrollCurve.easeInOut &&
                                    s.wheelScrollDistanceMultiplier == 1 &&
                                    s.wheelScrollDurationMultiplier ==
                                        defaultWheelScrollDurationMultiplier
                                ? null
                                : () => _save(
                                    controller.resetWheelScrollParameters,
                                  ),
                            child: Text(context.l10n.scrollResetParameters),
                          ),
                          if (s.wheelScrollAnimation ==
                              WheelScrollAnimation.spring) ...[
                            _slider(
                              context.l10n.wheelDampingTitle,
                              s.wheelDampingRatio,
                              .5,
                              2,
                              controller.setWheelDampingRatio,
                            ),
                            Text(
                              context.l10n.wheelDampingHint,
                              style: const TextStyle(fontSize: 12),
                            ),
                            TextButton(
                              key: const ValueKey('reset-wheel-damping-ratio'),
                              onPressed: s.wheelDampingRatio == 1.3
                                  ? null
                                  : () => _save(
                                      () =>
                                          controller.setWheelDampingRatio(1.3),
                                    ),
                              child: Text(context.l10n.wheelDampingReset),
                            ),
                          ],
                        ]),
                      if (widget.category == SettingsCategory.shortcuts)
                        _section('快捷键', [
                          ShortcutSettingsSection(
                            settings: s.shortcuts,
                            save: (value) => controller.setShortcuts(value),
                          ),
                        ]),
                      if (widget.category == SettingsCategory.recommendation)
                        _section('推荐流设置', [
                          RecommendationSettingsSection(
                            settings: s.recommendations,
                            defaultSettings: ref
                                .watch(settingsDefaultsProvider)
                                .recommendations,
                            save: (change) => controller.update(
                              (current) => current.copyWith(
                                recommendations: change(
                                  current.recommendations,
                                ),
                              ),
                            ),
                          ),
                        ]),
                      if (widget.category == SettingsCategory.cache)
                        _section('缓存', [
                          _toggle(
                            '缓存图片',
                            s.cacheImages,
                            controller.setCacheImages,
                            '共享封面和头像缓存，减少切换页面时的重复加载。关闭后停止读取和写入图片缓存，当前已显示的图片保留。',
                          ),
                        ]),
                      if (widget.category == SettingsCategory.playback)
                        _section('播放', [
                          _toggle(
                            '双指缩小视频',
                            s.playerShrinkVideo,
                            (v) => controller.update(
                              (c) => c.copyWith(playerShrinkVideo: v),
                            ),
                            '双指缩放和移动画面，允许缩小至 0.75 倍，最大放大至 2 倍',
                          ),
                          _toggle(
                            '中部滑动切换全屏',
                            s.playerFullscreenGesture,
                            (v) => controller.update(
                              (c) => c.copyWith(playerFullscreenGesture: v),
                            ),
                            '触摸视频中间三分之一区域，上滑进入全屏，下滑退出',
                          ),
                          _toggle(
                            '全屏手势反向',
                            s.playerFullscreenGestureReverse,
                            (v) => controller.update(
                              (c) =>
                                  c.copyWith(playerFullscreenGestureReverse: v),
                            ),
                            '开启后中部下滑进入全屏，上滑退出',
                          ),
                          _toggle(
                            '滑动调节亮度和音量',
                            s.fullscreenSwipeControls,
                            controller.setFullscreenSwipeControls,
                            '普通和全屏画面均可用，触摸左侧三分之一调亮度，右侧三分之一调音量',
                          ),
                          PlayerControlsModeSetting(
                            value: s.playerControlsMode,
                            onChanged: (mode) => unawaited(
                              _save(
                                () => controller.setPlayerControlsMode(mode),
                              ),
                            ),
                          ),
                          _SettingSlider(
                            title: '精选／上下滑背景不透明度',
                            value: s.featuredOverlayBackgroundOpacity,
                            min: 0,
                            max: 100,
                            suffix: '%',
                            fractionDigits: 0,
                            save: (value) => _save(
                              () => controller
                                  .setFeaturedOverlayBackgroundOpacity(value),
                            ),
                          ),
                          _toggle(
                            '隐藏控件时显示底部进度条',
                            s.showCollapsedProgress,
                            controller.setShowCollapsedProgress,
                            '视频和影视播放时，在画面底部显示细进度条',
                          ),
                          _toggle(
                            '进入播放页默认显示评论区',
                            s.defaultShowComments,
                            controller.setDefaultShowComments,
                            '打开视频、影视或课程时优先显示评论区，关闭时默认显示简介',
                          ),
                          _toggle(
                            '自动收起播放页侧边栏',
                            s.autoCollapsePlaybackSidebar,
                            controller.setAutoCollapsePlaybackSidebar,
                            '进入播放页时默认收起右侧或画面下方的信息，可手动展开',
                          ),
                          _toggle(
                            '自动播放',
                            s.autoPlay,
                            controller.setAutoPlay,
                            '打开点播内容后开始播放；进入新直播间时会自动起播',
                          ),
                          _toggle(
                            '自动跳过官方片头／片尾',
                            s.autoSkipPgcIntroOutro,
                            controller.setAutoSkipPgcIntroOutro,
                            '适用于番剧、国创和剧集，使用 B站提供的区间。空降助手自动跳过片头／片尾时也优先使用官方区间，缺失时使用空降数据。',
                          ),
                          _toggle(
                            '后台播放',
                            s.backgroundPlayback,
                            controller.setBackgroundPlayback,
                            '允许移动端在后台继续播放；关闭后切到后台自动暂停，回到前台后需手动继续',
                          ),
                          _toggle(
                            '卡片悬停播放',
                            s.videoCardHoverPlayback,
                            controller.setVideoCardHoverPlayback,
                            '鼠标停留在视频卡或直播卡上时静音播放预览，关闭可减少资源和流量占用',
                          ),
                          if (defaultTargetPlatform ==
                              TargetPlatform.android) ...[
                            _choices(
                              '音频输出',
                              s.androidAudioOutput.driver,
                              {
                                for (final driver in AndroidAudioDriver.values)
                                  driver: driver.label,
                              },
                              (driver) => controller.update(
                                (c) => c.copyWith(
                                  androidAudioOutput: (
                                    driver: driver,
                                    mode: c.androidAudioOutput.mode,
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              s.androidAudioOutput.driverHint,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            _choices(
                              'OpenSL ES 性能模式',
                              s.androidAudioOutput.mode,
                              {
                                for (final mode in OpenSlPerformanceMode.values)
                                  mode: mode.label,
                              },
                              (mode) => controller.update(
                                (c) => c.copyWith(
                                  androidAudioOutput: (
                                    driver: c.androidAudioOutput.driver,
                                    mode: mode,
                                  ),
                                ),
                              ),
                              enabled: s.androidAudioOutput.driver.mayUseOpenSl,
                            ),
                            Text(
                              s.androidAudioOutput.modeHint,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                          PlaybackCacheSettingsTile(
                            value: s.playbackCache,
                            save: (value) => _save(
                              () => controller.update(
                                (current) =>
                                    current.copyWith(playbackCache: value),
                              ),
                            ),
                          ),
                          _toggle(
                            '高能进度条',
                            s.highEnergyProgressEnabled,
                            controller.setHighEnergyProgressEnabled,
                            '显示视频热度曲线；有章节时优先显示章节',
                          ),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('播放模式'),
                            subtitle: const Text(
                              '列表循环按分 P、播放队列、合集或当前影视分组的原始顺序播放。精选页始终单集循环。',
                            ),
                            trailing: DropdownButton<PlaybackMode>(
                              value: s.playbackMode,
                              items: [
                                for (final mode in PlaybackMode.values)
                                  DropdownMenuItem(
                                    value: mode,
                                    child: Text(mode.label),
                                  ),
                              ],
                              onChanged: (mode) {
                                if (mode != null) {
                                  unawaited(
                                    _save(
                                      () => controller.setPlaybackMode(mode),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                          _toggle(
                            '连续播放相关视频',
                            s.continuousRelatedPlayback,
                            controller.setContinuousRelatedPlayback,
                            '连续播放模式下，分 P／合集播完后继续播放相关视频；播放队列和影视仍在末尾停止',
                          ),
                          _toggle(
                            '允许多个标签页同时播放',
                            s.allowConcurrentPlayback,
                            s.navigationMode ==
                                    WorkspaceNavigationMode.multipleTabs
                                ? controller.setAllowConcurrentPlayback
                                : null,
                            '仅在多标签页模式下生效；关闭后切换播放标签会暂停其他标签',
                          ),
                          _toggle(
                            '记住播放进度',
                            s.resumePlayback,
                            controller.setResumePlayback,
                            '优先从本地记录继续观看，没有本地记录时使用云端进度',
                          ),
                          _choices(
                            '视频默认清晰度',
                            s.preferredQuality,
                            videoQualityOptions,
                            controller.setPreferredQuality,
                          ),
                          const Text(
                            '按接口返回的可用清晰度选择；权限和片源限制仍适用',
                            style: TextStyle(fontSize: 12),
                          ),
                          _choices(
                            '直播默认清晰度',
                            s.preferredLiveQuality,
                            AppSettings.liveQualityOptions,
                            controller.setPreferredLiveQuality,
                          ),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('直播流偏好'),
                            subtitle: Text(
                              '${s.liveStreamPreference.label}；可在直播播放页选择并记住组合',
                            ),
                            trailing: s.liveStreamPreference.isAutomatic
                                ? null
                                : TextButton(
                                    onPressed: () => _save(
                                      () => controller.setLiveStreamPreference(
                                        LiveStreamPreference.automatic,
                                      ),
                                    ),
                                    child: const Text('恢复自动'),
                                  ),
                          ),
                          const Text(
                            '用于新打开的直播间；自动由服务端选择清晰度，权限和直播源限制仍适用。当前直播间的手动选择保持不变。',
                            style: TextStyle(fontSize: 12),
                          ),
                          PlaybackRateOptionsSetting(
                            rates: s.playbackRates,
                            onChanged: controller.setPlaybackRates,
                          ),
                          _choices('默认播放倍速', s.defaultPlaybackRate, {
                            for (final rate in s.playbackRates)
                              rate: '${rate}x',
                          }, controller.setDefaultPlaybackRate),
                          const Text(
                            '启动时使用默认倍速；关闭倍速记忆后，每个新视频、分 P 和剧集都使用此倍速',
                            style: TextStyle(fontSize: 12),
                          ),
                          _toggle(
                            '记忆播放倍速',
                            s.rememberPlaybackRate,
                            controller.setRememberPlaybackRate,
                            '开启后，本次运行中的后续视频继承最近手动选择的倍速；重启应用使用默认倍速',
                          ),
                          _toggle(
                            '全局音量记忆',
                            s.rememberVolumeGlobally,
                            controller.setRememberVolumeGlobally,
                            '开启后忽略默认音量，记住最近使用的音量，重启应用后继续使用',
                          ),
                          _slider(
                            '默认音量',
                            s.defaultVolume,
                            0,
                            100,
                            controller.setDefaultVolume,
                            '%',
                            true,
                            !s.rememberVolumeGlobally,
                          ),
                          Text(
                            s.rememberVolumeGlobally
                                ? '全局音量记忆已开启，默认音量暂不生效；关闭后，应用下次启动使用默认音量'
                                : '启动时使用默认音量；播放页修改后，本次运行中的后续播放继承修改后的音量',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ]),
                      if (widget.category == SettingsCategory.playback)
                        _section('CDN 线路', [
                          CdnSettingsTile(preference: s.mediaCdn),
                          const Text(
                            '自动沿用接口调度；运营商偏好优先使用返回线路，也可选择具体 CDN 节点。连接失败时尝试原始备用地址。',
                            style: TextStyle(fontSize: 12),
                          ),
                          const SizedBox(height: 8),
                          const Text('适用于视频、影视、课程和悬停预览，下次加载播放源时生效。'),
                        ]),
                      if (widget.category == SettingsCategory.playback)
                        _section('视频编解码', [
                          _choices('视频解码方式', s.videoDecoding, const {
                            VideoDecodingPreference.software: '软件解码',
                            VideoDecodingPreference.automatic: '硬件解码（优先）',
                          }, controller.setVideoDecoding),
                          Text(
                            s.videoDecoding == VideoDecodingPreference.automatic
                                ? '优先使用硬件解码，不支持当前编码时回退软件解码。'
                                : '使用 media_kit 进行软件解码，可能增加 CPU 占用和耗电。',
                            style: const TextStyle(fontSize: 12),
                          ),
                          if (defaultTargetPlatform ==
                              TargetPlatform.android) ...[
                            _choices(
                              'Android 视频输出',
                              s.androidVideoOutput,
                              const {
                                AndroidVideoOutputPreference.renderedTexture:
                                    '兼容渲染（默认）',
                                AndroidVideoOutputPreference.directTexture:
                                    '解码直出纹理（实验）',
                              },
                              controller.setAndroidVideoOutput,
                              enabled:
                                  s.videoDecoding ==
                                  VideoDecodingPreference.automatic,
                            ),
                            Text(
                              s.videoDecoding ==
                                      VideoDecodingPreference.software
                                  ? '软件解码使用兼容渲染；切回硬件解码后恢复已保存的输出偏好。'
                                  : '保留弹幕、字幕和控件。解码直出需要设备硬解支持；HDR／杜比视界自动使用兼容渲染，其他画面异常时也可切回。',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                          const Text(
                            '解码设置适用于视频、影视、直播、课程、离线播放和悬停预览，下次打开或重新加载播放源时生效。',
                            style: TextStyle(fontSize: 12),
                          ),
                          _choices('优先视频编码', s.preferredVideoCodec, const {
                            VideoCodecPreference.h264: 'H.264 / AVC（默认）',
                            VideoCodecPreference.hevc: 'H.265 / HEVC',
                            VideoCodecPreference.av1: 'AV1',
                            VideoCodecPreference.dolbyVision: '杜比视界 / dvh1',
                          }, controller.setPreferredVideoCodec),
                          const Text(
                            '用于视频和影视：先选择可用清晰度，再选择编码。直播在播放页独立选择协议、格式与编码；杜比实际显示效果取决于设备和输出。',
                            style: TextStyle(fontSize: 12),
                          ),
                          _choices('优先音质', s.preferredAudioQuality, {
                            for (final quality in AudioQualityPreference.values)
                              quality: quality.label,
                          }, controller.setPreferredAudioQuality),
                          const Text(
                            '适用于视频和影视；优先所选音质，缺少时回退到普通 AAC。下次加载播放源时生效。',
                          ),
                        ]),
                      if (widget.category == SettingsCategory.danmaku)
                        _section('弹幕', [
                          DanmakuSettingsControls(
                            settings: s,
                            save: (change) async {
                              await controller.update(change);
                            },
                          ),
                        ]),
                      if (widget.category == SettingsCategory.subtitles)
                        _section('字幕', [
                          _toggle(
                            '默认显示字幕',
                            s.subtitlesEnabled,
                            controller.setSubtitlesEnabled,
                            '存在可用字幕时自动选择',
                          ),
                          _slider(
                            '字幕字号',
                            s.subtitleFontScale,
                            .5,
                            2,
                            controller.setSubtitleFontScale,
                            '×',
                          ),
                          _slider(
                            '字幕背景不透明度',
                            s.subtitleBackgroundOpacity,
                            0,
                            1,
                            controller.setSubtitleBackgroundOpacity,
                          ),
                          _slider(
                            '字幕底部距离',
                            s.subtitleBottomPadding,
                            0,
                            240,
                            controller.setSubtitleBottomPadding,
                            ' px',
                          ),
                        ]),
                      if (widget.category == SettingsCategory.sponsorBlock)
                        _section('空降助手', [
                          const Text(
                            '开启后向第三方 bsbsb.top 查询当前视频片段，不传账号。默认手动提示并选中全部类别，也可关闭或改为自动跳过。',
                          ),
                          _choices('工作模式', s.sponsorBlockMode, const {
                            SponsorBlockMode.disabled: '关闭',
                            SponsorBlockMode.manual: '手动提示',
                            SponsorBlockMode.automatic: '自动跳过',
                          }, controller.setSponsorBlockMode),
                          _slider(
                            '跳过按钮底部距离',
                            s.sponsorBlockBottomPadding,
                            0,
                            240,
                            controller.setSponsorBlockBottomPadding,
                            ' px',
                          ),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final entry in const {
                                'sponsor': '赞助广告',
                                'intro': '片头',
                                'outro': '片尾',
                                'selfpromo': '自我推广',
                                'interaction': '互动提醒',
                                'preview': '预告',
                              }.entries)
                                FilterChip(
                                  label: Text(entry.value),
                                  selected: s.sponsorBlockCategories.contains(
                                    entry.key,
                                  ),
                                  onSelected: (selected) => _save(
                                    () => controller.setSponsorBlockCategories(
                                      selected
                                          ? [
                                              ...s.sponsorBlockCategories,
                                              entry.key,
                                            ]
                                          : s.sponsorBlockCategories
                                                .where((v) => v != entry.key)
                                                .toList(),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ]),
                      if (widget.category == SettingsCategory.about)
                        _section('关于', [
                          _toggle(
                            '检查预发布更新',
                            s.checkPrereleaseUpdates,
                            controller.setCheckPrereleaseUpdates,
                            '开启后，手动和自动检查更新都会包含预发布版本（pre-release）。',
                          ),
                          const _AboutSettingsContent(),
                          const SizedBox(height: 12),
                          ..._usageNotice,
                        ]),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

final class _AboutSettingsContent extends ConsumerWidget {
  const _AboutSettingsContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final version = ref.watch(installedAppVersionProvider);
    final update = ref.watch(appUpdateControllerProvider);
    final controller = ref.read(appUpdateControllerProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('一个专注观看体验的跨平台 Bilibili 第三方客户端'),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('BiliSail（哔帆）'),
          subtitle: Text(
            version.value?.label ?? (version.hasError ? '版本信息暂不可用' : '正在读取版本…'),
          ),
          onTap: () => showAboutDialog(
            context: context,
            applicationName: 'BiliSail（哔帆）',
            applicationVersion: version.value?.label ?? '',
            children: const [
              Text('一个专注观看体验的跨平台 Bilibili 第三方客户端'),
              SizedBox(height: 12),
              ..._usageNotice,
            ],
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('GitHub'),
          subtitle: Text(AppUpdateLinks.repository.toString()),
          trailing: const Icon(Icons.open_in_new),
          onTap: () async {
            final opened = await controller.openRepository();
            if (!opened && context.mounted) {
              showAppNotice(context, '无法打开浏览器，请复制 GitHub 地址访问');
            }
          },
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: update.checking
              ? null
              : () => unawaited(controller.checkManually()),
          icon: update.checking
              ? const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.system_update_alt),
          label: Text(update.checking ? '正在检查更新…' : '检查更新'),
        ),
        const SizedBox(height: 8),
        const Text('每天首次打开应用时会自动检查更新，每个新版本（含构建号）仅自动提醒一次。'),
        if (update.message case final message?) ...[
          const SizedBox(height: 8),
          Text(message),
        ],
      ],
    );
  }
}

final class _SettingSlider extends StatefulWidget {
  const _SettingSlider({
    required this.title,
    required this.value,
    required this.min,
    required this.max,
    required this.suffix,
    required this.save,
    this.continuous = false,
    this.enabled = true,
    this.divisions,
    this.fractionDigits,
  });
  final String title, suffix;
  final double value, min, max;
  final Future<void> Function(double) save;
  final bool continuous;
  final bool enabled;
  final int? divisions;
  final int? fractionDigits;
  @override
  State<_SettingSlider> createState() => _SettingSliderState();
}

final class _SettingSliderState extends State<_SettingSlider> {
  double? _draft;
  @override
  Widget build(BuildContext context) {
    final value = (_draft ?? widget.value).clamp(widget.min, widget.max);
    final fractionDigits = widget.fractionDigits ?? (value < 4 ? 2 : 0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${widget.title} · ${value.toStringAsFixed(fractionDigits)}${widget.suffix}',
        ),
        Slider(
          value: value,
          min: widget.min,
          max: widget.max,
          divisions: widget.continuous
              ? null
              : widget.divisions ??
                    ((widget.max - widget.min) * (widget.max <= 3 ? 20 : 1))
                        .round(),
          onChanged: widget.enabled ? (v) => setState(() => _draft = v) : null,
          onChangeEnd: widget.enabled
              ? (v) async {
                  await widget.save(v);
                  if (mounted) setState(() => _draft = null);
                }
              : null,
        ),
      ],
    );
  }
}
