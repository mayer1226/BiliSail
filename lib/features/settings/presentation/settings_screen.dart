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
import '../../translation/presentation/translation_provider_settings.dart';
import '../../../l10n/l10n.dart';
import 'app_icon_settings.dart';
import 'recommendation_settings_section.dart';
import 'responsive_layout_settings_controls.dart';
import 'cdn_settings_tile.dart';
import 'playback_cache_settings_tile.dart';
import 'log_export_button.dart';
import 'settings_option_label.dart';

List<Widget> _usageNotice(AppLocalizations l10n) => [
  Text(l10n.settingsUsageNoticeThirdParty),
  const SizedBox(height: 8),
  Text(l10n.settingsUsageNoticeLearning),
  const SizedBox(height: 8),
  Text(l10n.settingsUsageNoticeContact),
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
                          _toggle(
                            context.l10n.translateContentTitle,
                            s.translateContent,
                            controller.setTranslateContent,
                            context.l10n.translateContentDescription,
                          ),
                          TranslationProviderSettings(
                            provider: s.translationProvider,
                          ),
                        ]),
                      if (widget.category == SettingsCategory.shortcuts)
                        _section(context.l10n.settingsCategoryShortcuts, [
                          ShortcutSettingsSection(
                            settings: s.shortcuts,
                            save: (value) => controller.setShortcuts(value),
                          ),
                        ]),
                      if (widget.category == SettingsCategory.recommendation)
                        _section(context.l10n.settingsRecommendSection, [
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
                        _section(context.l10n.settingsCategoryCache, [
                          _toggle(
                            context.l10n.settingsCacheImagesTitle,
                            s.cacheImages,
                            controller.setCacheImages,
                            context.l10n.settingsCacheImagesDescription,
                          ),
                        ]),
                      if (widget.category == SettingsCategory.playback)
                        _section(context.l10n.settingsCategoryPlayback, [
                          _toggle(
                            context.l10n.settingsPlaybackPinchShrinkTitle,
                            s.playerShrinkVideo,
                            (v) => controller.update(
                              (c) => c.copyWith(playerShrinkVideo: v),
                            ),
                            context.l10n.settingsPlaybackPinchShrinkDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackSwipeFullscreenTitle,
                            s.playerFullscreenGesture,
                            (v) => controller.update(
                              (c) => c.copyWith(playerFullscreenGesture: v),
                            ),
                            context
                                .l10n
                                .settingsPlaybackSwipeFullscreenDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackGestureReverseTitle,
                            s.playerFullscreenGestureReverse,
                            (v) => controller.update(
                              (c) =>
                                  c.copyWith(playerFullscreenGestureReverse: v),
                            ),
                            context
                                .l10n
                                .settingsPlaybackGestureReverseDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackSwipeAdjustTitle,
                            s.fullscreenSwipeControls,
                            controller.setFullscreenSwipeControls,
                            context.l10n.settingsPlaybackSwipeAdjustDescription,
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
                            title: context
                                .l10n
                                .settingsPlaybackFeaturedOpacityTitle,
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
                            context.l10n.settingsPlaybackCollapsedProgressTitle,
                            s.showCollapsedProgress,
                            controller.setShowCollapsedProgress,
                            context
                                .l10n
                                .settingsPlaybackCollapsedProgressDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackDefaultCommentsTitle,
                            s.defaultShowComments,
                            controller.setDefaultShowComments,
                            context
                                .l10n
                                .settingsPlaybackDefaultCommentsDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackAutoCollapseTitle,
                            s.autoCollapsePlaybackSidebar,
                            controller.setAutoCollapsePlaybackSidebar,
                            context
                                .l10n
                                .settingsPlaybackAutoCollapseDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackAutoPlayTitle,
                            s.autoPlay,
                            controller.setAutoPlay,
                            context.l10n.settingsPlaybackAutoPlayDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackAutoSkipTitle,
                            s.autoSkipPgcIntroOutro,
                            controller.setAutoSkipPgcIntroOutro,
                            context.l10n.settingsPlaybackAutoSkipDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackBackgroundTitle,
                            s.backgroundPlayback,
                            controller.setBackgroundPlayback,
                            context.l10n.settingsPlaybackBackgroundDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackHoverTitle,
                            s.videoCardHoverPlayback,
                            controller.setVideoCardHoverPlayback,
                            context.l10n.settingsPlaybackHoverDescription,
                          ),
                          if (defaultTargetPlatform ==
                              TargetPlatform.android) ...[
                            _choices(
                              context.l10n.settingsPlaybackAudioOutput,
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
                              s.androidAudioOutput.localizedDriverHint(
                                context.l10n,
                              ),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            _choices(
                              context.l10n.settingsPlaybackOpenSlMode,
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
                              s.androidAudioOutput.localizedModeHint(
                                context.l10n,
                              ),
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
                            context.l10n.settingsPlaybackHighEnergyTitle,
                            s.highEnergyProgressEnabled,
                            controller.setHighEnergyProgressEnabled,
                            context.l10n.settingsPlaybackHighEnergyDescription,
                          ),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(context.l10n.settingsPlaybackModeTitle),
                            subtitle: Text(
                              context.l10n.settingsPlaybackModeDescription,
                            ),
                            trailing: DropdownButton<PlaybackMode>(
                              value: s.playbackMode,
                              items: [
                                for (final mode in PlaybackMode.values)
                                  DropdownMenuItem(
                                    value: mode,
                                    child: Text(mode.localized(context.l10n)),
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
                            context.l10n.settingsPlaybackContinuousRelatedTitle,
                            s.continuousRelatedPlayback,
                            controller.setContinuousRelatedPlayback,
                            context
                                .l10n
                                .settingsPlaybackContinuousRelatedDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackConcurrentTitle,
                            s.allowConcurrentPlayback,
                            s.navigationMode ==
                                    WorkspaceNavigationMode.multipleTabs
                                ? controller.setAllowConcurrentPlayback
                                : null,
                            context.l10n.settingsPlaybackConcurrentDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackResumeTitle,
                            s.resumePlayback,
                            controller.setResumePlayback,
                            context.l10n.settingsPlaybackResumeDescription,
                          ),
                          _choices(
                            context.l10n.settingsPlaybackDefaultQuality,
                            s.preferredQuality,
                            localizedVideoQualityOptions(context.l10n),
                            controller.setPreferredQuality,
                          ),
                          Text(
                            context.l10n.settingsPlaybackDefaultQualityHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(
                            context.l10n.settingsPlaybackDefaultLiveQuality,
                            s.preferredLiveQuality,
                            localizedLiveQualityOptions(context.l10n),
                            controller.setPreferredLiveQuality,
                          ),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              context.l10n.settingsPlaybackLiveStream,
                            ),
                            subtitle: Text(
                              context.l10n.settingsPlaybackLiveStreamSubtitle(
                                liveStreamPreferenceLabel(
                                  context.l10n,
                                  s.liveStreamPreference,
                                ),
                              ),
                            ),
                            trailing: s.liveStreamPreference.isAutomatic
                                ? null
                                : TextButton(
                                    onPressed: () => _save(
                                      () => controller.setLiveStreamPreference(
                                        LiveStreamPreference.automatic,
                                      ),
                                    ),
                                    child: Text(
                                      context
                                          .l10n
                                          .settingsPlaybackLiveStreamReset,
                                    ),
                                  ),
                          ),
                          Text(
                            context.l10n.settingsPlaybackLiveStreamHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          PlaybackRateOptionsSetting(
                            rates: s.playbackRates,
                            onChanged: controller.setPlaybackRates,
                          ),
                          _choices(
                            context.l10n.settingsPlaybackDefaultRate,
                            s.defaultPlaybackRate,
                            {
                              for (final rate in s.playbackRates)
                                rate: '${rate}x',
                            },
                            controller.setDefaultPlaybackRate,
                          ),
                          Text(
                            context.l10n.settingsPlaybackDefaultRateHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackRememberRateTitle,
                            s.rememberPlaybackRate,
                            controller.setRememberPlaybackRate,
                            context
                                .l10n
                                .settingsPlaybackRememberRateDescription,
                          ),
                          _toggle(
                            context.l10n.settingsPlaybackRememberVolumeTitle,
                            s.rememberVolumeGlobally,
                            controller.setRememberVolumeGlobally,
                            context
                                .l10n
                                .settingsPlaybackRememberVolumeDescription,
                          ),
                          _slider(
                            context.l10n.settingsPlaybackDefaultVolume,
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
                                ? context.l10n.settingsPlaybackVolumeGlobalHint
                                : context
                                      .l10n
                                      .settingsPlaybackVolumeDefaultHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ]),
                      if (widget.category == SettingsCategory.playback)
                        _section(context.l10n.settingsCdnSection, [
                          CdnSettingsTile(preference: s.mediaCdn),
                          Text(
                            context.l10n.settingsCdnSectionHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(height: 8),
                          Text(context.l10n.settingsCdnSectionScope),
                        ]),
                      if (widget.category == SettingsCategory.playback)
                        _section(context.l10n.settingsCodecSection, [
                          _choices(
                            context.l10n.settingsCodecDecoding,
                            s.videoDecoding,
                            {
                              VideoDecodingPreference.software:
                                  context.l10n.settingsCodecSoftware,
                              VideoDecodingPreference.automatic:
                                  context.l10n.settingsCodecHardware,
                            },
                            controller.setVideoDecoding,
                          ),
                          Text(
                            s.videoDecoding == VideoDecodingPreference.automatic
                                ? context.l10n.settingsCodecHardwareHint
                                : context.l10n.settingsCodecSoftwareHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          if (defaultTargetPlatform ==
                              TargetPlatform.android) ...[
                            _choices(
                              context.l10n.settingsCodecAndroidOutput,
                              s.androidVideoOutput,
                              {
                                AndroidVideoOutputPreference.renderedTexture:
                                    context.l10n.settingsCodecRendered,
                                AndroidVideoOutputPreference.directTexture:
                                    context.l10n.settingsCodecDirect,
                              },
                              controller.setAndroidVideoOutput,
                              enabled:
                                  s.videoDecoding ==
                                  VideoDecodingPreference.automatic,
                            ),
                            Text(
                              s.videoDecoding ==
                                      VideoDecodingPreference.software
                                  ? context.l10n.settingsCodecSoftwareOutputHint
                                  : context.l10n.settingsCodecDirectHint,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                          Text(
                            context.l10n.settingsCodecScopeHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(
                            context.l10n.settingsCodecPreferredVideo,
                            s.preferredVideoCodec,
                            {
                              VideoCodecPreference.h264:
                                  context.l10n.settingsCodecH264,
                              VideoCodecPreference.hevc: 'H.265 / HEVC',
                              VideoCodecPreference.av1: 'AV1',
                              VideoCodecPreference.dolbyVision:
                                  context.l10n.settingsCodecDolbyVision,
                            },
                            controller.setPreferredVideoCodec,
                          ),
                          Text(
                            context.l10n.settingsCodecPreferredVideoHint,
                            style: const TextStyle(fontSize: 12),
                          ),
                          _choices(
                            context.l10n.settingsCodecPreferredAudio,
                            s.preferredAudioQuality,
                            {
                              for (final quality
                                  in AudioQualityPreference.values)
                                quality: quality.localized(context.l10n),
                            },
                            controller.setPreferredAudioQuality,
                          ),
                          Text(context.l10n.settingsCodecPreferredAudioHint),
                        ]),
                      if (widget.category == SettingsCategory.danmaku)
                        _section(context.l10n.settingsCategoryDanmaku, [
                          DanmakuSettingsControls(
                            settings: s,
                            save: (change) async {
                              await controller.update(change);
                            },
                          ),
                        ]),
                      if (widget.category == SettingsCategory.subtitles)
                        _section(context.l10n.settingsCategorySubtitles, [
                          _toggle(
                            context.l10n.settingsSubtitlesDefaultTitle,
                            s.subtitlesEnabled,
                            controller.setSubtitlesEnabled,
                            context.l10n.settingsSubtitlesDefaultDescription,
                          ),
                          _slider(
                            context.l10n.settingsSubtitleFontSize,
                            s.subtitleFontScale,
                            .5,
                            2,
                            controller.setSubtitleFontScale,
                            '×',
                          ),
                          _slider(
                            context.l10n.settingsSubtitleBackgroundOpacity,
                            s.subtitleBackgroundOpacity,
                            0,
                            1,
                            controller.setSubtitleBackgroundOpacity,
                          ),
                          _slider(
                            context.l10n.settingsSubtitleBottomPadding,
                            s.subtitleBottomPadding,
                            0,
                            240,
                            controller.setSubtitleBottomPadding,
                            ' px',
                          ),
                        ]),
                      if (widget.category == SettingsCategory.sponsorBlock)
                        _section(context.l10n.settingsCategorySponsorBlock, [
                          Text(context.l10n.settingsSponsorIntro),
                          _choices(
                            context.l10n.settingsSponsorMode,
                            s.sponsorBlockMode,
                            {
                              SponsorBlockMode.disabled:
                                  context.l10n.settingsSponsorModeDisabled,
                              SponsorBlockMode.manual:
                                  context.l10n.settingsSponsorModeManual,
                              SponsorBlockMode.automatic:
                                  context.l10n.settingsSponsorModeAutomatic,
                            },
                            controller.setSponsorBlockMode,
                          ),
                          _slider(
                            context.l10n.settingsSponsorBottomPadding,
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
                              for (final entry in {
                                'sponsor':
                                    context.l10n.settingsSponsorCategorySponsor,
                                'intro':
                                    context.l10n.settingsSponsorCategoryIntro,
                                'outro':
                                    context.l10n.settingsSponsorCategoryOutro,
                                'selfpromo': context
                                    .l10n
                                    .settingsSponsorCategorySelfPromo,
                                'interaction': context
                                    .l10n
                                    .settingsSponsorCategoryInteraction,
                                'preview':
                                    context.l10n.settingsSponsorCategoryPreview,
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
                        _section(context.l10n.settingsCategoryAbout, [
                          _toggle(
                            context.l10n.settingsAboutPrerelease,
                            s.checkPrereleaseUpdates,
                            controller.setCheckPrereleaseUpdates,
                            context.l10n.settingsAboutPrereleaseDescription,
                          ),
                          const _AboutSettingsContent(),
                          const SizedBox(height: 12),
                          ..._usageNotice(context.l10n),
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
        Text(context.l10n.settingsAboutTagline),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('BiliSail（哔帆）'),
          subtitle: Text(
            version.value?.label ??
                (version.hasError
                    ? context.l10n.settingsAboutVersionUnavailable
                    : context.l10n.settingsAboutVersionLoading),
          ),
          onTap: () => showAboutDialog(
            context: context,
            applicationName: 'BiliSail（哔帆）',
            applicationVersion: version.value?.label ?? '',
            children: [
              Text(context.l10n.settingsAboutTagline),
              const SizedBox(height: 12),
              ..._usageNotice(context.l10n),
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
              showAppNotice(context, context.l10n.settingsAboutBrowserFailed);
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
          label: Text(
            update.checking
                ? context.l10n.settingsAboutChecking
                : context.l10n.settingsAboutCheckUpdates,
          ),
        ),
        const SizedBox(height: 8),
        Text(context.l10n.settingsAboutAutoCheckHint),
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
