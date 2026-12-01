import 'dart:async';

import 'package:bili_player/bili_player.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_notice.dart';
import '../application/playback_information_controller.dart';
import '../application/playback_session.dart';

class PlayerInformationTab extends StatefulWidget {
  const PlayerInformationTab({super.key, this.session});

  final PlaybackSession? session;

  @override
  State<PlayerInformationTab> createState() => _PlayerInformationTabState();
}

class _PlayerInformationTabState extends State<PlayerInformationTab>
    with WidgetsBindingObserver {
  PlaybackInformationController? _information;
  TabController? _tabs;
  bool _foreground = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _foreground = switch (WidgetsBinding.instance.lifecycleState) {
      null || AppLifecycleState.resumed => true,
      _ => false,
    };
    _bindSession();
  }

  void _bindSession() {
    final session = widget.session;
    _information = session == null
        ? null
        : PlaybackInformationController(session);
  }

  @override
  void didUpdateWidget(PlayerInformationTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.session != widget.session) {
      _information?.dispose();
      _bindSession();
      _updateSampling();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final tabs = DefaultTabController.maybeOf(context);
    if (_tabs != tabs) {
      _tabs?.removeListener(_updateSampling);
      _tabs = tabs;
      _tabs?.addListener(_updateSampling);
    }
    _updateSampling();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    _updateSampling();
  }

  void _updateSampling() {
    if (_foreground && (_tabs == null || _tabs?.index == 4)) {
      _information?.start();
    } else {
      _information?.stop();
    }
  }

  Future<void> _copyInformation(String text) async {
    final l10n = context.l10n;
    var message = l10n.playbackInfoCopied;
    try {
      await Clipboard.setData(ClipboardData(text: text))
          .timeout(const Duration(seconds: 3));
    } on PlatformException {
      message = l10n.playbackInfoCopyFailed;
    } on MissingPluginException {
      message = l10n.playbackInfoCopyFailed;
    } on TimeoutException {
      message = l10n.playbackInfoCopyFailed;
    }
    if (mounted) showAppNotice(context, message);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tabs?.removeListener(_updateSampling);
    _information?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final information = _information;
    if (information == null) {
      return Center(child: Text(context.l10n.playbackInfoNoSession));
    }
    return ValueListenableBuilder<PlaybackInformation?>(
      valueListenable: information,
      builder: (context, info, _) {
        if (info == null) {
          return Center(child: Text(context.l10n.playbackInfoWaiting));
        }
        final snapshot = info.snapshot;
        final native = info.native;
        final diagnostics = native?.diagnostics;
        final dimensions = snapshot.videoDimensions;
        final bufferAhead = snapshot.buffered - snapshot.position;
        final l10n = context.l10n;
        final summary = info.hasSource
            ? l10n.playbackInfoSummaryLoaded
            : l10n.playbackInfoSummaryEmpty;
        final notes = l10n.playbackInfoNotes;
        final sections = <(String, List<(String, String)>)>[
          (
            l10n.playbackInfoSectionPlayback,
            [
              (l10n.playbackInfoBackend, native?.backend ?? '—'),
              (l10n.playbackInfoStatus, _phase(l10n, snapshot.phase)),
              (
                l10n.playbackInfoIntent,
                snapshot.desiredPlaying
                    ? l10n.playbackPlay
                    : l10n.playbackPause,
              ),
              (l10n.playbackInfoMediaType, info.sourceType),
              (
                l10n.playbackPlayMode,
                info.audioOnly
                    ? l10n.playbackListenVideo
                    : l10n.playbackAudioVideo,
              ),
              (l10n.playbackInfoCurrentQuality, info.quality),
              (l10n.playbackInfoPosition, _time(snapshot.position)),
              (
                l10n.playbackInfoDuration,
                info.isLive ? l10n.playbackLive : _time(snapshot.duration),
              ),
              (l10n.playbackInfoRate, '${snapshot.rate.toStringAsFixed(2)}×'),
              (
                l10n.playbackInfoVolume,
                '${snapshot.volume.toStringAsFixed(0)}%',
              ),
              (
                l10n.playbackInfoBufferSeek,
                '${_yes(l10n, snapshot.isBuffering)} / ${_yes(l10n, snapshot.isSeeking)}',
              ),
            ],
          ),
          (
            l10n.playbackInfoSectionVideo,
            [
              (
                l10n.playbackInfoVideoCodec,
                native?.videoCodec ??
                    diagnostics?.videoCodec ??
                    info.videoCodec ??
                    '—',
              ),
              (
                l10n.playbackInfoHwDecoder,
                switch (native?.hardwareDecoder) {
                  'no' => l10n.playbackInfoSoftwareDecode,
                  final decoder? => decoder,
                  null => '—',
                },
              ),
              (
                l10n.playbackInfoDecodedSize,
                _dimensions(diagnostics?.videoWidth, diagnostics?.videoHeight),
              ),
              (
                l10n.playbackInfoDisplaySize,
                _dimensions(dimensions?.width, dimensions?.height),
              ),
              (
                l10n.playbackInfoOutputSize,
                _dimensions(
                  diagnostics?.outputWidth,
                  diagnostics?.outputHeight,
                ),
              ),
              (l10n.playbackInfoSourceFps, _number(native?.sourceFps, ' fps')),
              (l10n.playbackInfoFilterFps, _number(native?.outputFps, ' fps')),
              (
                l10n.playbackInfoVideoBitrateLive,
                _bitrate(native?.videoBitrate),
              ),
              (
                l10n.playbackInfoVideoBitrateNominal,
                _nominalBitrate(
                  info.videoBandwidth,
                  native?.videoNominalBitrate,
                ),
              ),
              (l10n.playbackInfoPixelFormat, native?.pixelFormat ?? '—'),
              (
                l10n.playbackInfoHwPixelFormat,
                native?.hardwarePixelFormat ?? '—',
              ),
              (l10n.playbackInfoColorMatrix, native?.colorMatrix ?? '—'),
              (l10n.playbackInfoColorLevels, native?.colorLevels ?? '—'),
              (l10n.playbackInfoColorPrimaries, native?.colorPrimaries ?? '—'),
              (l10n.playbackInfoTransfer, native?.transferFunction ?? '—'),
              (l10n.playbackInfoVideoOutput, native?.videoOutput ?? '—'),
              (
                l10n.playbackInfoVideoDecodedOutput,
                '${_optionalYes(l10n, diagnostics?.hasDecodedVideo)} / ${_optionalYes(l10n, diagnostics?.hasVideoOutput)}',
              ),
            ],
          ),
          (
            l10n.playbackInfoSectionAudio,
            [
              (
                l10n.playbackInfoAudioCodec,
                native?.audioCodec ??
                    diagnostics?.audioCodec ??
                    info.audioCodec ??
                    '—',
              ),
              (
                l10n.playbackInfoAudioBitrateLive,
                _bitrate(native?.audioBitrate),
              ),
              (
                l10n.playbackInfoAudioBitrateNominal,
                _nominalBitrate(
                  info.audioBandwidth,
                  native?.audioNominalBitrate,
                ),
              ),
              (
                l10n.playbackInfoSampleRate,
                diagnostics?.audioSampleRate == null
                    ? '—'
                    : '${diagnostics?.audioSampleRate} Hz',
              ),
              (
                l10n.playbackInfoChannels,
                diagnostics?.audioChannels?.toString() ?? '—',
              ),
              (l10n.playbackInfoEqGain, _number(native?.audioGainDb, ' dB')),
              if (native?.requestedAudioDriver case final driver?)
                (l10n.playbackInfoRequestedAudioOutput, driver.label),
              (l10n.playbackInfoAudioOutput, native?.audioOutput ?? '—'),
              if (native?.requestedOpenSlMode case final mode?) ...[
                (l10n.playbackInfoOpenSlRequested, mode.label),
                (
                  l10n.playbackInfoOpenSlActual,
                  native?.actualOpenSlMode?.label ??
                      (native?.audioOutput == null ||
                              native?.audioOutput == 'opensles'
                          ? '—'
                          : l10n.playbackInfoNotApplicable),
                ),
              ],
              if (native case PlayerPlaybackInformation(
                audioDecoder: final decoder?,
              ))
                (
                  native.encodedAudioOutput
                      ? l10n.playbackInfoAudioProcessor
                      : l10n.playbackInfoAudioDecoder,
                  decoder,
                ),
              if (native?.atmosSource == true)
                (
                  l10n.playbackInfoTrackFormat,
                  'Dolby Atmos（Dolby Digital Plus）',
                ),
              if (native?.audioOutputFormat case final format?)
                (l10n.playbackInfoAudioOutputFormat, format),
              if (native?.encodedAudioOutput == true)
                (
                  l10n.playbackInfoAudioTransport,
                  native?.audioOutput == 'apple-joc'
                      ? l10n.playbackInfoAppleJoc
                      : l10n.playbackInfoPassthrough,
                )
              else
                (
                  l10n.playbackInfoAudioDecoded,
                  _optionalYes(l10n, diagnostics?.hasDecodedAudio),
                ),
            ],
          ),
          (
            l10n.playbackInfoSectionCache,
            [
              (l10n.playbackInfoBufferedTo, _time(snapshot.buffered)),
              (
                l10n.playbackInfoBufferAhead,
                _time(
                  bufferAhead < Duration.zero ? Duration.zero : bufferAhead,
                ),
              ),
              (
                l10n.playbackInfoCacheDuration,
                _number(native?.cacheSeconds, ' s'),
              ),
              (
                l10n.playbackInfoCacheSize,
                _bytes(native?.cacheBytes?.toDouble()),
              ),
              (
                l10n.playbackInfoCacheSpeed,
                native?.cacheSpeed == null
                    ? '—'
                    : '${_bytes(native?.cacheSpeed)}/s',
              ),
              (
                l10n.playbackInfoAvSync,
                _number(switch (native?.avSyncSeconds) {
                  final seconds? => seconds * 1000,
                  null => null,
                }, ' ms'),
              ),
              (
                l10n.playbackInfoAudioClock,
                _number(native?.audioPositionSeconds, ' s'),
              ),
              (
                l10n.playbackInfoVideoClock,
                _number(native?.videoPositionSeconds, ' s'),
              ),
              (
                l10n.playbackInfoFrameDrops,
                native?.frameDrops?.toString() ?? '—',
              ),
              (
                l10n.playbackInfoDecoderDrops,
                native?.decoderDrops?.toString() ?? '—',
              ),
            ],
          ),
        ];
        final text = [
          l10n.playbackInfoTitle,
          summary,
          for (final (title, rows) in sections) ...[
            '',
            title,
            for (final (label, value) in rows)
              l10n.playbackInfoCopyRow(label, value),
          ],
          '',
          notes,
        ].join('\n');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Wrap(
                spacing: 12,
                runSpacing: 4,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(summary, style: Theme.of(context).textTheme.bodySmall),
                  TextButton.icon(
                    onPressed: () => _copyInformation(text),
                    icon: const Icon(Icons.copy_outlined),
                    label: Text(l10n.playbackInfoCopyAll),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                key: const PageStorageKey('player-information-scroll'),
                padding: const EdgeInsets.all(16),
                children: [
                  for (final (title, rows) in sections)
                    _section(context, title, rows),
                  Text(notes, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _section(
    BuildContext context,
    String title,
    List<(String, String)> rows,
  ) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        for (final (label, value) in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final labelWidget = Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall,
                );
                final valueWidget = Text(value, softWrap: true);
                if (constraints.maxWidth < 300) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      labelWidget,
                      const SizedBox(height: 2),
                      valueWidget,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 170, child: labelWidget),
                    Expanded(child: valueWidget),
                  ],
                );
              },
            ),
          ),
      ],
    ),
  );
}

String _yes(AppLocalizations l10n, bool value) =>
    value ? l10n.playbackYes : l10n.playbackNo;
String _optionalYes(AppLocalizations l10n, bool? value) =>
    value == null ? '—' : _yes(l10n, value);
String _number(double? value, String unit) =>
    value == null || !value.isFinite ? '—' : '${value.toStringAsFixed(2)}$unit';
String _dimensions(int? width, int? height) =>
    width == null || height == null || width <= 0 || height <= 0
    ? '—'
    : '$width × $height';
String _time(Duration duration) {
  final seconds = duration.inSeconds.clamp(0, 1 << 53);
  String pad(int value) => value.toString().padLeft(2, '0');
  return '${pad(seconds ~/ 3600)}:${pad(seconds ~/ 60 % 60)}:${pad(seconds % 60)}';
}

String _nominalBitrate(int? bandwidth, double? native) => _bitrate(
  bandwidth != null && bandwidth > 0 ? bandwidth.toDouble() : native,
);
String _bitrate(double? value) => value == null || value <= 0
    ? '—'
    : value >= 1000000
    ? _number(value / 1000000, ' Mbps')
    : _number(value / 1000, ' kbps');
String _bytes(double? value) => value == null || !value.isFinite
    ? '—'
    : value >= 1048576
    ? _number(value / 1048576, ' MiB')
    : _number(value / 1024, ' KiB');
String _phase(AppLocalizations l10n, PlaybackPhase phase) => switch (phase) {
  PlaybackPhase.idle => l10n.playbackPhaseIdle,
  PlaybackPhase.opening => l10n.playbackPhaseOpening,
  PlaybackPhase.ready => l10n.playbackPhaseReady,
  PlaybackPhase.playing => l10n.playbackPhasePlaying,
  PlaybackPhase.paused => l10n.playbackPhasePaused,
  PlaybackPhase.buffering => l10n.playbackPhaseBuffering,
  PlaybackPhase.ended => l10n.playbackPhaseEnded,
  PlaybackPhase.failed => l10n.playbackPhaseFailed,
  PlaybackPhase.disposed => l10n.playbackPhaseClosed,
};
