import '../../../l10n/app_localizations.dart';
import '../../settings/domain/app_settings.dart';

extension PlaybackModeLocalization on PlaybackMode {
  String localized(AppLocalizations l10n) => switch (this) {
    PlaybackMode.pause => l10n.playbackModePause,
    PlaybackMode.continuous => l10n.playbackModeContinuous,
    PlaybackMode.listLoop => l10n.playbackModeListLoop,
    PlaybackMode.singleLoop => l10n.playbackModeSingleLoop,
  };
}

extension AudioNormalizationModeLocalization on AudioNormalizationMode {
  String localized(AppLocalizations l10n) => switch (this) {
    AudioNormalizationMode.standard => l10n.playbackNormStandard,
    AudioNormalizationMode.highDynamic => l10n.playbackNormHighDynamic,
    AudioNormalizationMode.off => l10n.playbackOff,
  };
}

extension AudioQualityPreferenceLocalization on AudioQualityPreference {
  String localizedBase(AppLocalizations l10n) => switch (this) {
    AudioQualityPreference.lossless => l10n.playbackAudioLossless,
    AudioQualityPreference.dolby => l10n.playbackAudioDolby,
    _ => displayLabel,
  };

  String localized(AppLocalizations l10n) =>
      this == AudioQualityPreference.aac192
      ? l10n.playbackAudioDefaultSuffix(displayLabel)
      : localizedBase(l10n);
}

extension LiveStreamPreferenceLocalization on LiveStreamPreference {
  String localized(AppLocalizations l10n) {
    if (isAutomatic) return l10n.playbackLiveStreamAuto;
    final protocolLabel = switch (protocol) {
      'http_hls' => 'HLS',
      'http_stream' => 'HTTP-FLV',
      _ => protocol,
    };
    final codecLabel = switch (VideoCodecPreference.fromCodec(codec)) {
      VideoCodecPreference.h264 => 'H.264',
      VideoCodecPreference.hevc => 'HEVC',
      VideoCodecPreference.av1 => 'AV1',
      VideoCodecPreference.dolbyVision => l10n.playbackQualityDolbyVision,
      null => codec,
    };
    return '$protocolLabel · ${format == 'fmp4' ? 'fMP4' : format.toUpperCase()} · $codecLabel';
  }
}

String localizedLiveLine(AppLocalizations l10n, int line) =>
    line == 0 ? l10n.playbackLiveLineMain : l10n.playbackLiveLineBackup(line);

String localizedLiveQuality(AppLocalizations l10n, int quality) =>
    switch (quality) {
      AppSettings.networkLiveQuality => l10n.playbackLiveQualityNetwork,
      0 => l10n.optionAutomatic,
      80 => l10n.playbackLiveQualitySmooth,
      150 => l10n.playbackLiveQualityHd,
      250 => l10n.playbackLiveQualityUhd,
      400 => l10n.playbackLiveQualityBluRay,
      10000 => l10n.playbackLiveQualityOriginal,
      30000 => l10n.playbackLiveQualityDolby,
      _ => AppSettings.liveQualityOptions[quality] ?? '$quality',
    };

String localizedSponsorCategory(AppLocalizations l10n, String category) =>
    switch (category) {
      'sponsor' => l10n.playbackSponsorAd,
      'intro' => l10n.playbackSponsorIntro,
      'outro' => l10n.playbackSponsorOutro,
      'selfpromo' => l10n.playbackSponsorSelfPromo,
      'interaction' => l10n.playbackSponsorInteraction,
      'preview' => l10n.playbackSponsorPreview,
      _ => category,
    };
