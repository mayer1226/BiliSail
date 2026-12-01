import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_dialog.dart';
import '../application/listening_sleep_timer.dart';
import '../application/playback_session.dart';

Future<void> showPlaybackSleepTimerDialog(
  BuildContext context,
  PlaybackSession session, {
  ValueChanged<bool>? onMenuChanged,
}) async {
  onMenuChanged?.call(true);
  try {
    final duration = await showAppDialog<Duration>(
      context: context,
      builder: (_) => _SleepTimerDialog(session: session),
    );
    if (!context.mounted || duration == null) return;
    if (duration == Duration.zero) {
      session.sleepTimer.cancel();
    } else {
      session.startSleepTimer(duration);
    }
  } finally {
    onMenuChanged?.call(false);
  }
}

class ListeningSleepTimerButton extends StatefulWidget {
  const ListeningSleepTimerButton({
    super.key,
    required this.session,
    required this.compact,
    this.videoOverlay = false,
    this.menuItem = false,
    this.onMenuChanged,
  });

  final PlaybackSession session;
  final bool compact;
  final bool videoOverlay;
  final bool menuItem;
  final ValueChanged<bool>? onMenuChanged;

  @override
  State<ListeningSleepTimerButton> createState() =>
      _ListeningSleepTimerButtonState();
}

class _ListeningSleepTimerButtonState extends State<ListeningSleepTimerButton>
    with WidgetsBindingObserver {
  Timer? _refresh;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.session.sleepTimer.addListener(_changed);
    _scheduleRefresh();
  }

  @override
  void didUpdateWidget(covariant ListeningSleepTimerButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.session != widget.session) {
      oldWidget.session.sleepTimer.removeListener(_changed);
      widget.session.sleepTimer.addListener(_changed);
      _scheduleRefresh();
    }
  }

  void _scheduleRefresh() {
    _refresh?.cancel();
    _refresh = widget.session.sleepTimer.remaining == null
        ? null
        : Timer.periodic(const Duration(seconds: 1), (_) {
            widget.session.sleepTimer.checkDeadline();
            if (mounted) setState(() {});
          });
  }

  void _changed() {
    _scheduleRefresh();
    if (mounted) setState(() {});
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.session.sleepTimer.checkDeadline();
      _changed();
    } else {
      _refresh?.cancel();
    }
  }

  @override
  void dispose() {
    _refresh?.cancel();
    widget.session.sleepTimer.removeListener(_changed);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _showOptions() => showPlaybackSleepTimerDialog(
    context,
    widget.session,
    onMenuChanged: widget.onMenuChanged,
  );

  @override
  Widget build(BuildContext context) {
    final timer = widget.session.sleepTimer;
    final remaining = timer.remaining;
    final l10n = context.l10n;
    final text = remaining == null
        ? l10n.playbackSleepTimer
        : _formatRemaining(remaining);
    final tooltip = remaining != null
        ? l10n.playbackSleepTimerTooltipActive(text)
        : timer.elapsed
        ? l10n.playbackSleepTimerEndedTooltip
        : l10n.playbackSleepTimer;
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 18;
    final icon = Icon(
      remaining == null ? Icons.timer_outlined : Icons.timer_rounded,
      size: 20,
    );
    if (widget.menuItem) {
      return ListTile(
        key: const ValueKey('player-sleep-timer-menu'),
        leading: icon,
        title: Text(l10n.playbackSleepTimer),
        subtitle: remaining == null
            ? null
            : Text(l10n.playbackSleepTimerPausesAfter(text)),
        onTap: _showOptions,
      );
    }
    return Tooltip(
      message: tooltip,
      child:
          widget.videoOverlay ||
              remaining == null && widget.compact ||
              largeText
          ? IconButton(
              key: const ValueKey('listening-sleep-timer'),
              onPressed: _showOptions,
              color: widget.videoOverlay
                  ? Colors.white
                  : remaining == null
                  ? null
                  : Theme.of(context).colorScheme.primary,
              style: widget.videoOverlay && remaining != null
                  ? IconButton.styleFrom(backgroundColor: Colors.white24)
                  : null,
              icon: icon,
            )
          : TextButton.icon(
              key: const ValueKey('listening-sleep-timer'),
              onPressed: _showOptions,
              style: remaining == null
                  ? null
                  : TextButton.styleFrom(
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .primaryContainer,
                      foregroundColor: Theme.of(context)
                          .colorScheme
                          .onPrimaryContainer,
                    ),
              icon: icon,
              label: Text(text),
            ),
    );
  }
}

String _formatRemaining(Duration remaining) {
  final seconds = (remaining.inMilliseconds / 1000).ceil();
  return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
}

class _SleepTimerDialog extends StatefulWidget {
  const _SleepTimerDialog({required this.session});
  final PlaybackSession session;

  @override
  State<_SleepTimerDialog> createState() => _SleepTimerDialogState();
}

class _SleepTimerDialogState extends State<_SleepTimerDialog> {
  final _minutes = TextEditingController();
  int? _selected = 30;
  bool _custom = false;
  String? _error;

  @override
  void dispose() {
    _minutes.dispose();
    super.dispose();
  }

  void _confirm() {
    final minutes = _custom ? int.tryParse(_minutes.text) : _selected;
    if (minutes == null ||
        minutes < 1 ||
        minutes > ListeningSleepTimer.maxDuration.inMinutes) {
      setState(() => _error = context.l10n.playbackSleepTimerInvalid);
      return;
    }
    Navigator.of(context).pop(Duration(minutes: minutes));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      icon: const Icon(Icons.bedtime_outlined),
      title: Text(l10n.playbackSleepTimer),
      scrollable: true,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      content: SizedBox(
        width: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListenableBuilder(
              listenable: widget.session.sleepTimer,
              builder: (context, _) => Text(
                widget.session.sleepTimer.elapsed
                    ? l10n.playbackSleepTimerEndedPaused
                    : widget.session.sleepTimer.remaining != null
                    ? l10n.playbackSleepTimerActiveHint
                    : l10n.playbackSleepTimerIdleHint,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final minutes in [15, 30, 45, 60, 90])
                  ChoiceChip(
                    label: Text(l10n.playbackMinutes(minutes)),
                    selected: !_custom && _selected == minutes,
                    onSelected: (_) => setState(() {
                      _custom = false;
                      _selected = minutes;
                      _error = null;
                    }),
                  ),
                ChoiceChip(
                  label: Text(l10n.playbackCustom),
                  selected: _custom,
                  onSelected: (_) => setState(() => _custom = true),
                ),
              ],
            ),
            if (_custom) ...[
              const SizedBox(height: 12),
              TextField(
                controller: _minutes,
                autofocus: true,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                decoration: InputDecoration(
                  labelText: l10n.playbackSleepTimerDuration,
                  hintText: '1–1440',
                  errorText: _error,
                  border: const OutlineInputBorder(),
                ),
                onSubmitted: (_) => _confirm(),
              ),
            ],
            const SizedBox(height: 16),
            Text(
              l10n.playbackSleepTimerNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
      actions: [
        if (widget.session.sleepTimer.remaining != null)
          TextButton(
            onPressed: () => Navigator.of(context).pop(Duration.zero),
            child: Text(l10n.playbackSleepTimerCancel),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.playbackBack),
        ),
        FilledButton(
          onPressed: _confirm,
          child: Text(l10n.playbackSleepTimerStart),
        ),
      ],
    );
  }
}
