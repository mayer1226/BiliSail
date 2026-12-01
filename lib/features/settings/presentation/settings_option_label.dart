import '../../../l10n/app_localizations.dart';
import '../domain/app_settings.dart';

extension AppIconPreferenceLabel on AppIconPreference {
  String localized(AppLocalizations l10n) => switch (this) {
    AppIconPreference.bilisail => l10n.settingsAppIconBiliSail,
    AppIconPreference.bilibili => l10n.settingsAppIconBilibili,
  };
}

extension MediaCdnPreferenceLabel on MediaCdnPreference {
  String localized(AppLocalizations l10n) => switch (this) {
    MediaCdnPreference.automatic => l10n.settingsCdnAutomatic,
    MediaCdnPreference.regular => l10n.settingsCdnPreferRegular,
    MediaCdnPreference.tencent => l10n.settingsCdnPreferTencent,
    MediaCdnPreference.huawei => l10n.settingsCdnPreferHuawei,
    MediaCdnPreference.alibaba => l10n.settingsCdnPreferAlibaba,
    MediaCdnPreference.baidu => l10n.settingsCdnPreferBaidu,
    MediaCdnPreference.ali => l10n.settingsCdnNodeAlibaba('ali'),
    MediaCdnPreference.alib => l10n.settingsCdnNodeAlibaba('alib'),
    MediaCdnPreference.alio1 => l10n.settingsCdnNodeAlibaba('alio1'),
    MediaCdnPreference.cos => l10n.settingsCdnNodeTencent('cos'),
    MediaCdnPreference.cosb => l10n.settingsCdnNodeTencentVod('cosb'),
    MediaCdnPreference.coso1 => l10n.settingsCdnNodeTencent('coso1'),
    MediaCdnPreference.hw => l10n.settingsCdnNodeHuawei('hw'),
    MediaCdnPreference.hwb => l10n.settingsCdnNodeHuawei('hwb'),
    MediaCdnPreference.hwo1 => l10n.settingsCdnNodeHuawei('hwo1'),
    MediaCdnPreference.hw08c => l10n.settingsCdnNodeHuawei('08c'),
    MediaCdnPreference.hw08h => l10n.settingsCdnNodeHuawei('08h'),
    MediaCdnPreference.hw08ct => l10n.settingsCdnNodeHuawei('08ct'),
    MediaCdnPreference.tfHw => l10n.settingsCdnNodeHuawei('tf_hw'),
    MediaCdnPreference.tfTx => l10n.settingsCdnNodeTencent('tf_tx'),
    MediaCdnPreference.akamai => l10n.settingsCdnNodeOverseas('akamai'),
    MediaCdnPreference.aliov => l10n.settingsCdnNodeAlibabaOverseas('aliov'),
    MediaCdnPreference.cosov => l10n.settingsCdnNodeTencentOverseas('cosov'),
    MediaCdnPreference.hwov => l10n.settingsCdnNodeHuaweiOverseas('hwov'),
    MediaCdnPreference.hkBcache => l10n.settingsCdnNodeBilibiliOverseas(
      'hk_bcache',
    ),
  };
}

extension PlaybackModeLabel on PlaybackMode {
  String localized(AppLocalizations l10n) => switch (this) {
    PlaybackMode.pause => l10n.settingsPlaybackModePause,
    PlaybackMode.continuous => l10n.settingsPlaybackModeContinuous,
    PlaybackMode.listLoop => l10n.settingsPlaybackModeListLoop,
    PlaybackMode.singleLoop => l10n.settingsPlaybackModeSingleLoop,
  };
}

extension AudioQualityPreferenceLabel on AudioQualityPreference {
  String localized(AppLocalizations l10n) {
    final name = switch (this) {
      AudioQualityPreference.lossless => l10n.settingsAudioLossless,
      AudioQualityPreference.dolby => l10n.settingsAudioDolby,
      _ => displayLabel,
    };
    return this == AudioQualityPreference.aac192
        ? l10n.settingsAudioDefaultLabel(name)
        : name;
  }
}

String liveStreamPreferenceLabel(
  AppLocalizations l10n,
  LiveStreamPreference preference,
) {
  if (preference.isAutomatic) return l10n.settingsLiveStreamAutomatic;
  final protocolLabel = switch (preference.protocol) {
    'http_hls' => 'HLS',
    'http_stream' => 'HTTP-FLV',
    final other => other,
  };
  final codecLabel = switch (VideoCodecPreference.fromCodec(preference.codec)) {
    VideoCodecPreference.h264 => 'H.264',
    VideoCodecPreference.hevc => 'HEVC',
    VideoCodecPreference.av1 => 'AV1',
    VideoCodecPreference.dolbyVision => l10n.settingsDolbyVision,
    null => preference.codec,
  };
  final format = preference.format == 'fmp4'
      ? 'fMP4'
      : preference.format.toUpperCase();
  return '$protocolLabel · $format · $codecLabel';
}

Map<int, String> localizedVideoQualityOptions(AppLocalizations l10n) => {
  for (final entry in videoQualityOptions.entries)
    entry.key: entry.key == 126 ? l10n.settingsDolbyVision : entry.value,
};

Map<int, String> localizedLiveQualityOptions(AppLocalizations l10n) => {
  for (final entry in AppSettings.liveQualityOptions.entries)
    entry.key: switch (entry.key) {
      AppSettings.networkLiveQuality => l10n.settingsLiveQualityNetwork,
      0 => l10n.settingsLiveQualityAuto,
      80 => l10n.settingsLiveQualitySmooth,
      150 => l10n.settingsLiveQualityHd,
      250 => l10n.settingsLiveQualityUhd,
      400 => l10n.settingsLiveQualityBluRay,
      10000 => l10n.settingsLiveQualityOriginal,
      30000 => l10n.settingsDolby,
      _ => entry.value,
    },
};

extension AndroidAudioOutputLabel on AndroidAudioOutput {
  String localizedDriverHint(AppLocalizations l10n) => switch (driver) {
    AndroidAudioDriver.auto => l10n.settingsAudioDriverHintAuto,
    AndroidAudioDriver.opensles => l10n.settingsAudioDriverHintOpenSl,
    AndroidAudioDriver.aaudio => l10n.settingsAudioDriverHintAAudio,
    AndroidAudioDriver.audiotrack => l10n.settingsAudioDriverHintAudioTrack,
  };

  String localizedModeHint(AppLocalizations l10n) => driver.mayUseOpenSl
      ? switch (mode) {
          OpenSlPerformanceMode.latency => l10n.settingsAudioModeHintLatency,
          OpenSlPerformanceMode.none => l10n.settingsAudioModeHintNone,
          OpenSlPerformanceMode.latencyEffects =>
            l10n.settingsAudioModeHintLatencyEffects,
          OpenSlPerformanceMode.powerSaving =>
            l10n.settingsAudioModeHintPowerSaving,
        }
      : l10n.settingsAudioModeHintInactive;
}
