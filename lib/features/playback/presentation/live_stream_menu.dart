import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../l10n/current_l10n.dart';
import '../../../l10n/l10n.dart';
import '../application/playback_session.dart';
import '../domain/playback_repository.dart';
import 'live_stream_picker.dart';

String liveQualityLabel(
  PlaybackSession session,
  PlaybackMedia media, [
  AppLocalizations? l10n,
]) => session.requestedQuality == 0
    ? (l10n ?? CurrentL10n.value).optionAutomatic
    : media.qualityLabels[media.quality] ?? '${media.quality}';

/// Both inline and fullscreen controls use the same live selection menu.
class LiveStreamMenuButton extends StatelessWidget {
  const LiveStreamMenuButton({
    super.key,
    required this.session,
    required this.media,
    required this.onMenuChanged,
  });

  final PlaybackSession session;
  final PlaybackMedia media;
  final ValueChanged<bool> onMenuChanged;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: context.l10n.playbackLiveQualityAndLine,
      child: TextButton(
        // The control bar already reserves the label's 8-pixel side padding.
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
        onPressed: () => unawaited(
          showLiveStreamPicker(
            context,
            session: session,
            media: media,
            onMenuChanged: onMenuChanged,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Center(
            child: Text(
              liveQualityLabel(session, media, context.l10n),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
