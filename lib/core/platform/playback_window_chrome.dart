import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import 'window_caption.dart';
import 'window_service.dart';

class PlaybackWindowChrome extends StatelessWidget {
  const PlaybackWindowChrome({
    super.key,
    required this.window,
    required this.onBack,
    required this.onHome,
    required this.onClose,
  });

  final WindowService window;
  final VoidCallback onBack;
  final VoidCallback onHome;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      // The page keeps laying out behind the mini player at its smaller size.
      if (bounds.maxWidth < 7 * desktopCaptionButtonWidth) {
        return const SizedBox.shrink();
      }
      return _buildCaption(context);
    },
  );

  Widget _buildCaption(BuildContext context) => SizedBox(
    key: const ValueKey('playback-window-caption'),
    height: desktopCaptionHeight,
    child: Row(
      children: [
        DesktopCaptionButton(
          tooltip: context.l10n.backToPreviousVideo,
          icon: Icons.arrow_back_rounded,
          onPressed: onBack,
        ),
        DesktopCaptionButton(
          tooltip: context.l10n.goToHome,
          icon: Icons.home_outlined,
          onPressed: onHome,
        ),
        Expanded(
          child: GestureDetector(
            key: const ValueKey('playback-window-drag-region'),
            behavior: HitTestBehavior.opaque,
            onPanStart: (_) => window.startDraggingPlaybackWindow(),
            onDoubleTap: window.togglePlaybackWindowMaximized,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                context.l10n.playbackWindowTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: desktopCaptionTextStyle,
              ),
            ),
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: window.alwaysOnTop,
          builder: (context, pinned, _) => DesktopCaptionButton(
            tooltip: pinned
                ? context.l10n.miscWindowUnpin
                : context.l10n.miscWindowPin,
            icon: pinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
            onPressed: () => window.setAlwaysOnTop(!pinned),
          ),
        ),
        DesktopCaptionButton(
          tooltip: context.l10n.miscWindowMiniPlayer,
          icon: Icons.picture_in_picture_alt_rounded,
          onPressed: () => window.onMiniPlayerRequested?.call(),
        ),
        DesktopCaptionButton(
          tooltip: context.l10n.miscWindowMinimize,
          icon: Icons.remove_rounded,
          onPressed: window.minimizePlaybackWindow,
        ),
        ValueListenableBuilder<bool>(
          valueListenable: window.maximized,
          builder: (context, maximized, _) => DesktopCaptionButton(
            tooltip: maximized
                ? context.l10n.miscWindowRestore
                : context.l10n.miscWindowMaximize,
            icon: maximized
                ? Icons.filter_none_rounded
                : Icons.crop_square_rounded,
            onPressed: window.togglePlaybackWindowMaximized,
          ),
        ),
        DesktopCaptionButton(
          tooltip: context.l10n.closePlayback,
          icon: Icons.close_rounded,
          onPressed: onClose,
          close: true,
        ),
      ],
    ),
  );
}
