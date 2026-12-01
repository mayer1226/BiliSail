import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/l10n.dart';
import '../../../l10n/current_l10n.dart';
import '../../../shared/ui/app_dialog.dart';
import '../../../shared/ui/playback_rate_options_setting.dart';
import '../../../shared/ui/danmaku_settings_controls.dart';
import '../../../shared/ui/android_audio_output_settings.dart';
import '../../../shared/ui/player_controls_mode_setting.dart';
import '../../../shared/ui/system_font_picker.dart';
import '../../settings/application/settings_controller.dart';
import '../../settings/domain/app_settings.dart';
import '../application/playback_session.dart';
import 'player_control_labels.dart';
import '../application/playback_domain_labels.dart';
import 'player_information_tab.dart';

Future<void> showPlayerSettings(
  BuildContext context, {
  int tab = 0,
  PlaybackSession? session,
}) => showAppDialog<void>(
  context: context,
  builder: (_) => _PlayerSettingsDialog(tab: tab, session: session),
);

class _PlayerSettingsDialog extends ConsumerStatefulWidget {
  const _PlayerSettingsDialog({required this.tab, this.session});
  final int tab;
  final PlaybackSession? session;
  @override
  ConsumerState<_PlayerSettingsDialog> createState() =>
      _PlayerSettingsDialogState();
}

class _PlayerSettingsDialogState extends ConsumerState<_PlayerSettingsDialog> {
  String? _error;
  Future<void> _update(AppSettings Function(AppSettings) change) async {
    try {
      await ref.read(settingsControllerProvider.notifier).update(change);
      if (mounted && _error != null) setState(() => _error = null);
    } catch (_) {
      if (mounted) {
        setState(() => _error = context.l10n.playbackSettingsSaveFailed);
      }
    }
  }

  Widget _switch(
    String label,
    bool value,
    AppSettings Function(AppSettings, bool) change,
  ) => SwitchListTile(
    title: Text(label),
    value: value,
    onChanged: (value) =>
        unawaited(_update((current) => change(current, value))),
  );
  Widget _slider(
    String label,
    double value,
    double min,
    double max,
    AppSettings Function(AppSettings, double) change, {
    String? suffix,
    Key? key,
    int? divisions,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Text('$label  ${suffix ?? value.toStringAsFixed(2)}'),
      ),
      Slider(
        key: key,
        value: value.clamp(min, max),
        min: min,
        max: max,
        divisions: divisions,
        onChanged: (value) =>
            unawaited(_update((current) => change(current, value))),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsControllerProvider).asData?.value;
    if (settings == null) {
      return const Dialog(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: CircularProgressIndicator(),
        ),
      );
    }
    final s = settings;
    final l10n = context.l10n;
    return DefaultTabController(
      length: 5,
      initialIndex: widget.tab,
      child: Dialog(
        child: SizedBox(
          width: 540,
          height: 570,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 8, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.playbackSettingsTitle,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.playbackClose,
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: [
                  Tab(text: l10n.playbackSettingsTabPlayback),
                  Tab(text: l10n.playbackSettingsTabDanmaku),
                  Tab(text: l10n.playbackSettingsTabSubtitle),
                  Tab(text: l10n.playbackSettingsTabSponsor),
                  Tab(text: l10n.playbackInfoTitle),
                ],
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              Expanded(
                child: TabBarView(
                  children: [
                    ListView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: PlayerControlsModeSetting(
                            value: s.playerControlsMode,
                            onChanged: (mode) => unawaited(
                              _update(
                                (c) => c.copyWith(playerControlsMode: mode),
                              ),
                            ),
                          ),
                        ),
                        _switch(
                          l10n.playbackSettingsAutoPlay,
                          s.autoPlay,
                          (c, v) => c.copyWith(autoPlay: v),
                        ),
                        SwitchListTile(
                          title: Text(l10n.playbackSettingsSkipOfficial),
                          subtitle: Text(l10n.playbackSettingsSkipOfficialHint),
                          value: s.autoSkipPgcIntroOutro,
                          onChanged: (v) => unawaited(
                            _update(
                              (c) => c.copyWith(autoSkipPgcIntroOutro: v),
                            ),
                          ),
                        ),
                        ListTile(
                          title: Text(l10n.playbackPlayMode),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.playbackSettingsFeaturedLoop),
                              DropdownButton<PlaybackMode>(
                                isExpanded: true,
                                value: s.playbackMode,
                                items: [
                                  for (final mode in PlaybackMode.values)
                                    DropdownMenuItem(
                                      value: mode,
                                      child: Text(mode.localized(l10n)),
                                    ),
                                ],
                                onChanged: (mode) {
                                  if (mode != null) {
                                    unawaited(
                                      _update(
                                        (c) => c.copyWith(playbackMode: mode),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        _switch(
                          l10n.playbackSettingsPinchShrink,
                          s.playerShrinkVideo,
                          (c, v) => c.copyWith(playerShrinkVideo: v),
                        ),
                        _switch(
                          l10n.playbackSettingsFullscreenSwipe,
                          s.playerFullscreenGesture,
                          (c, v) => c.copyWith(playerFullscreenGesture: v),
                        ),
                        _switch(
                          l10n.playbackSettingsGestureReverse,
                          s.playerFullscreenGestureReverse,
                          (c, v) =>
                              c.copyWith(playerFullscreenGestureReverse: v),
                        ),
                        _switch(
                          l10n.playbackSettingsSwipeControls,
                          s.fullscreenSwipeControls,
                          (c, v) => c.copyWith(fullscreenSwipeControls: v),
                        ),
                        _switch(
                          l10n.playbackSettingsCollapsedProgress,
                          s.showCollapsedProgress,
                          (c, v) => c.copyWith(showCollapsedProgress: v),
                        ),
                        _switch(
                          l10n.playbackSettingsResume,
                          s.resumePlayback,
                          (c, v) => c.copyWith(resumePlayback: v),
                        ),
                        _switch(
                          l10n.playbackSettingsHighEnergy,
                          s.highEnergyProgressEnabled,
                          (c, v) => c.copyWith(highEnergyProgressEnabled: v),
                        ),
                        ListTile(
                          title: Text(l10n.playbackSettingsDefaultQuality),
                          subtitle: DropdownButton<int>(
                            isExpanded: true,
                            value: s.preferredQuality,
                            items: [
                              for (final q in AppSettings.supportedQualities)
                                DropdownMenuItem(
                                  value: q,
                                  child: Text(playbackQualityLabel(q, l10n)),
                                ),
                            ],
                            onChanged: (q) {
                              if (q != null) {
                                unawaited(
                                  _update(
                                    (c) => c.copyWith(preferredQuality: q),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        ListTile(
                          title: Text(l10n.playbackSettingsDefaultLiveQuality),
                          subtitle: DropdownButton<int>(
                            key: const ValueKey('preferred-live-quality'),
                            isExpanded: true,
                            value: s.preferredLiveQuality,
                            items: [
                              for (final option
                                  in AppSettings.liveQualityOptions.entries)
                                DropdownMenuItem(
                                  value: option.key,
                                  child: Text(
                                    localizedLiveQuality(l10n, option.key),
                                  ),
                                ),
                            ],
                            onChanged: (quality) {
                              if (quality != null) {
                                unawaited(
                                  _update(
                                    (c) => c.copyWith(
                                      preferredLiveQuality: quality,
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(l10n.playbackSettingsLiveQualityHint),
                        ),
                        ListTile(
                          title: Text(l10n.playbackSettingsLiveStream),
                          subtitle: Text(
                            s.liveStreamPreference.localized(l10n),
                          ),
                          trailing: s.liveStreamPreference.isAutomatic
                              ? null
                              : TextButton(
                                  onPressed: () => _update(
                                    (c) => c.copyWith(
                                      liveStreamPreference:
                                          LiveStreamPreference.automatic,
                                    ),
                                  ),
                                  child: Text(l10n.playbackRestoreAuto),
                                ),
                        ),
                        ListTile(
                          title: Text(l10n.playbackSettingsAudioQuality),
                          subtitle: DropdownButton<AudioQualityPreference>(
                            key: const ValueKey('preferred-audio-quality'),
                            isExpanded: true,
                            value: s.preferredAudioQuality,
                            items: [
                              for (final quality
                                  in AudioQualityPreference.values)
                                DropdownMenuItem(
                                  value: quality,
                                  child: Text(quality.localized(l10n)),
                                ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                _update(
                                  (c) =>
                                      c.copyWith(preferredAudioQuality: value),
                                );
                              }
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: PlaybackRateOptionsSetting(
                            rates: s.playbackRates,
                            onChanged: ref
                                .read(settingsControllerProvider.notifier)
                                .setPlaybackRates,
                          ),
                        ),
                        ListTile(
                          title: Text(l10n.playbackSettingsDefaultRate),
                          subtitle: DropdownButton<double>(
                            isExpanded: true,
                            value: s.defaultPlaybackRate,
                            items: [
                              for (final rate in s.playbackRates)
                                DropdownMenuItem(
                                  value: rate,
                                  child: Text('${rate}x'),
                                ),
                            ],
                            onChanged: (rate) {
                              if (rate != null) {
                                unawaited(
                                  _update(
                                    (c) =>
                                        c.copyWith(defaultPlaybackRate: rate),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        if (defaultTargetPlatform == TargetPlatform.android)
                          AndroidAudioOutputSettings(
                            value: s.androidAudioOutput,
                            onDriver: (driver) => unawaited(
                              _update(
                                (c) => c.copyWith(
                                  androidAudioOutput: (
                                    driver: driver,
                                    mode: c.androidAudioOutput.mode,
                                  ),
                                ),
                              ),
                            ),
                            onMode: (mode) => unawaited(
                              _update(
                                (c) => c.copyWith(
                                  androidAudioOutput: (
                                    driver: c.androidAudioOutput.driver,
                                    mode: mode,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ListTile(
                          title: Text(l10n.playbackSettingsNormalization),
                          subtitle: DropdownButton<AudioNormalizationMode>(
                            key: const ValueKey('player-audio-normalization'),
                            isExpanded: true,
                            value: s.audioNormalization,
                            items: [
                              for (final mode in AudioNormalizationMode.values)
                                DropdownMenuItem(
                                  value: mode,
                                  child: Text(mode.localized(l10n)),
                                ),
                            ],
                            onChanged: (mode) {
                              if (mode != null) {
                                unawaited(
                                  _update(
                                    (c) => c.copyWith(audioNormalization: mode),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(l10n.playbackSettingsNormalizationHint),
                        ),
                        _slider(
                          l10n.playbackSettingsDefaultVolume,
                          s.defaultVolume,
                          0,
                          100,
                          (c, v) => c.copyWith(defaultVolume: v),
                          suffix: '${s.defaultVolume.round()}%',
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(l10n.playbackSettingsDefaultsHint),
                        ),
                      ],
                    ),
                    ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        DanmakuSettingsControls(
                          settings: s,
                          save: (change) async {
                            await ref
                                .read(settingsControllerProvider.notifier)
                                .update(change);
                          },
                        ),
                      ],
                    ),
                    ListView(
                      children: [
                        _switch(
                          l10n.playbackSettingsSubtitlesDefault,
                          s.subtitlesEnabled,
                          (c, v) => c.copyWith(subtitlesEnabled: v),
                        ),
                        ListTile(
                          title: Text(l10n.playbackSettingsSubtitleFont),
                          subtitle: DropdownButton<SubtitleFontPreference>(
                            isExpanded: true,
                            value: s.subtitleFont,
                            items: [
                              for (final entry in {
                                SubtitleFontPreference.interface:
                                    l10n.playbackFontInterface,
                                SubtitleFontPreference.system:
                                    l10n.playbackFontSystem,
                                SubtitleFontPreference.harmonyOsSans:
                                    'HarmonyOS Sans',
                                SubtitleFontPreference.douyinSans:
                                    l10n.playbackFontDouyin,
                                if (s.subtitleFont ==
                                    SubtitleFontPreference.installed)
                                  SubtitleFontPreference.installed:
                                      l10n.playbackFontInstalled,
                              }.entries)
                                DropdownMenuItem(
                                  value: entry.key,
                                  child: Text(entry.value),
                                ),
                            ],
                            onChanged: (font) {
                              if (font == null) return;
                              unawaited(
                                _update((c) => c.copyWith(subtitleFont: font)),
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: SystemFontPicker(
                            family:
                                s.subtitleFont ==
                                    SubtitleFontPreference.installed
                                ? s.subtitleSystemFontFamily
                                : null,
                            onSelected: (family) => unawaited(
                              _update(
                                (c) => c.copyWith(
                                  subtitleFont:
                                      SubtitleFontPreference.installed,
                                  subtitleSystemFontFamily: family,
                                ),
                              ),
                            ),
                          ),
                        ),
                        _slider(
                          l10n.playbackSettingsSubtitleSize,
                          s.subtitleFontScale,
                          .5,
                          2,
                          (c, v) => c.copyWith(subtitleFontScale: v),
                        ),
                        _slider(
                          l10n.playbackSettingsBackgroundOpacity,
                          s.subtitleBackgroundOpacity,
                          0,
                          1,
                          (c, v) => c.copyWith(subtitleBackgroundOpacity: v),
                        ),
                        _slider(
                          l10n.playbackSettingsBottomPadding,
                          s.subtitleBottomPadding,
                          0,
                          240,
                          (c, v) => c.copyWith(subtitleBottomPadding: v),
                          suffix: '${s.subtitleBottomPadding.round()} px',
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(l10n.playbackSettingsSubtitleHint),
                        ),
                      ],
                    ),
                    ListView(
                      children: [
                        ListTile(
                          title: Text(l10n.playbackSettingsSkipMode),
                          subtitle: DropdownButton<SponsorBlockMode>(
                            isExpanded: true,
                            value: s.sponsorBlockMode,
                            items: [
                              DropdownMenuItem(
                                value: SponsorBlockMode.disabled,
                                child: Text(l10n.playbackOff),
                              ),
                              DropdownMenuItem(
                                value: SponsorBlockMode.manual,
                                child: Text(l10n.playbackSettingsSkipManual),
                              ),
                              DropdownMenuItem(
                                value: SponsorBlockMode.automatic,
                                child: Text(l10n.playbackSettingsSkipAuto),
                              ),
                            ],
                            onChanged: (mode) {
                              if (mode != null) {
                                unawaited(
                                  _update(
                                    (c) => c.copyWith(sponsorBlockMode: mode),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        _slider(
                          l10n.playbackSettingsSkipButtonPadding,
                          s.sponsorBlockBottomPadding,
                          0,
                          240,
                          (c, v) => c.copyWith(sponsorBlockBottomPadding: v),
                          suffix: '${s.sponsorBlockBottomPadding.round()} px',
                        ),
                        for (final category
                            in AppSettings.supportedSponsorCategories)
                          CheckboxListTile(
                            title: Text(sponsorLabel(category, l10n)),
                            value: s.sponsorBlockCategories.contains(category),
                            onChanged: (enabled) => unawaited(
                              _update(
                                (c) => c.copyWith(
                                  sponsorBlockCategories: enabled == true
                                      ? {
                                          ...c.sponsorBlockCategories,
                                          category,
                                        }.toList()
                                      : c.sponsorBlockCategories
                                            .where((v) => v != category)
                                            .toList(),
                                ),
                              ),
                            ),
                          ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(l10n.playbackSettingsSponsorHint),
                        ),
                      ],
                    ),
                    PlayerInformationTab(session: widget.session),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String sponsorLabel(String category, [AppLocalizations? l10n]) =>
    localizedSponsorCategory(l10n ?? CurrentL10n.value, category);
