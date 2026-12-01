import '../../../domain/video_quality.dart';
import '../../../domain/audio_quality.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/current_l10n.dart';
import '../domain/playback_repository.dart';
import '../application/playback_domain_labels.dart';

String playbackQualityLabel(int? quality, [AppLocalizations? l10n]) {
  final t = l10n ?? CurrentL10n.value;
  if (quality == null) return t.playbackQualityTitle;
  return quality == 126
      ? t.playbackQualityDolbyVision
      : videoQualityLabel(quality);
}

String playbackAudioQualityLabel(
  AudioQualityPreference quality, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? CurrentL10n.value;
  return quality == AudioQualityPreference.aac192
      ? 'AAC · 192K'
      : quality.localized(t);
}

String playbackSubtitleLabel(SubtitleTrack track, [AppLocalizations? l10n]) {
  final t = l10n ?? CurrentL10n.value;
  final label = track.label.isNotEmpty ? track.label : track.languageCode;
  return track.type == 1
      ? track.aiType == 1
            ? t.playbackLabelAiTranslated(label)
            : '$label · AI'
      : label;
}

String playbackVoiceLabel(PlaybackVoice voice, [AppLocalizations? l10n]) {
  final t = l10n ?? CurrentL10n.value;
  if (voice.isOriginal) return t.playbackVoiceOriginal;
  return voice.productionType == 2
      ? t.playbackLabelAiTranslated(voice.label)
      : voice.label;
}
