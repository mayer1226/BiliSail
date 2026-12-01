import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/comments/application/comment_image_saver.dart';
import '../../features/comments/application/comments_controller.dart';
import '../../features/comments/domain/comments_repository.dart';
import '../../l10n/l10n.dart';
import 'app_dialog.dart';
import 'app_notice.dart';
import 'comment_rich_content.dart';
import 'save_widget_image.dart';

enum _Action { copy, save, report, pin, delete }

Future<void> showCommentMoreMenu({
  required BuildContext context,
  required BuildContext anchor,
  required WidgetRef ref,
  required NotifierProvider<CommentsController, CommentsState> provider,
  required String id,
  required bool Function() isCurrent,
}) async {
  final state = ref.read(provider);
  final target = state.findComment(id);
  if (target == null) return;
  final comment = target.entry;
  final controller = ref.read(provider.notifier);
  final box = anchor.findRenderObject() as RenderBox;
  final overlay =
      Navigator.of(anchor).overlay!.context.findRenderObject() as RenderBox;
  final origin = box.localToGlobal(Offset.zero, ancestor: overlay);
  bool current() =>
      context.mounted &&
      isCurrent() &&
      controller.isCurrentAccount(state.accountScope, state.sessionEpoch);
  final writable = !state.busy && !state.loading && !state.replyLoading;
  final l10n = context.l10n;
  final pinLabel = comment.isUpPinned
      ? l10n.sharedCommentUnpin
      : l10n.sharedCommentPin;
  PopupMenuItem<_Action> item(
    _Action value,
    IconData icon,
    String label, {
    bool enabled = true,
  }) => PopupMenuItem(
    value: value,
    enabled: enabled,
    child: Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: value == _Action.delete && enabled
              ? Theme.of(context).colorScheme.error
              : null,
        ),
        const SizedBox(width: 12),
        Flexible(child: Text(label)),
      ],
    ),
  );
  final selected = await showMenu<_Action>(
    context: anchor,
    position: RelativeRect.fromRect(
      origin & box.size,
      Offset.zero & overlay.size,
    ),
    items: [
      item(
        _Action.copy,
        Icons.copy_all_outlined,
        l10n.sharedCommentCopyAll,
        enabled: comment.message.isNotEmpty,
      ),
      item(
        _Action.save,
        Icons.save_alt,
        l10n.sharedCommentSave,
        enabled: ref.read(commentImageSaverProvider) != null,
      ),
      if (state.signedIn)
        item(
          _Action.report,
          Icons.flag_outlined,
          l10n.sharedCommentReport,
          enabled: writable && !state.uncertain.contains('report:$id'),
        ),
      if (state.isUpper && target.rootId == null)
        item(
          _Action.pin,
          Icons.vertical_align_top,
          pinLabel,
          enabled: writable,
        ),
      if (state.canDelete(comment))
        item(
          _Action.delete,
          Icons.delete_outline,
          l10n.sharedCommentDelete,
          enabled: writable,
        ),
    ],
  );
  if (!context.mounted || selected == null || !current()) return;
  Future<bool> confirm(String title, String body) async =>
      await showAppDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(title),
          scrollable: true,
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog),
              child: Text(l10n.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(l10n.sharedConfirm),
            ),
          ],
        ),
      ) ==
      true;
  var success = true;
  String notice;
  switch (selected) {
    case _Action.copy:
      try {
        await Clipboard.setData(ClipboardData(text: comment.message));
        notice = l10n.sharedCommentCopied;
      } on PlatformException {
        notice = l10n.sharedCommentCopyFailed;
      }
    case _Action.save:
      await showAppDialog<void>(
        context: context,
        builder: (_) => _SaveCommentDialog(comment: comment),
      );
      return;
    case _Action.report:
      final report = await showAppDialog<({int reason, String description})>(
        context: context,
        builder: (_) => const _ReportDialog(),
      );
      if (report == null || !current()) return;
      success = await controller.reportComment(
        id,
        report.reason,
        report.description,
      );
      notice = l10n.sharedCommentReportSubmitted;
    case _Action.pin:
      if (!comment.isUpPinned &&
          !await confirm(
            l10n.sharedCommentPinTitle,
            l10n.sharedCommentPinConfirm,
          )) {
        return;
      }
      if (!current()) return;
      success = await controller.setPinned(id, !comment.isUpPinned);
      notice = comment.isUpPinned
          ? l10n.sharedCommentUnpinned
          : l10n.sharedCommentPinned;
    case _Action.delete:
      if (!await confirm(
        l10n.sharedCommentDeleteTitle,
        l10n.sharedCommentDeleteConfirm(comment.author, comment.message),
      )) {
        return;
      }
      if (!current()) return;
      success = await controller.deleteComment(id);
      notice = l10n.sharedCommentDeleted;
  }
  if (!context.mounted || !current()) return;
  if (success) {
    showAppNotice(context, notice);
  } else if (ref.read(provider).message case final message?) {
    showAppNotice(context, message);
  }
}

class _ReportDialog extends StatefulWidget {
  const _ReportDialog();
  @override
  State<_ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends State<_ReportDialog> {
  static Map<int, String> _reasons(AppLocalizations l10n) => {
    1: l10n.sharedReportReasonSpam,
    3: l10n.sharedReportReasonFlooding,
    4: l10n.sharedReportReasonProvoking,
    7: l10n.sharedReportReasonPersonalAttack,
    15: l10n.sharedReportReasonPrivacy,
    9: l10n.sharedReportReasonIllegal,
    2: l10n.sharedReportReasonPornography,
    10: l10n.sharedReportReasonVulgar,
    12: l10n.sharedReportReasonGamblingFraud,
    23: l10n.sharedReportReasonIllegalLinks,
    19: l10n.sharedReportReasonPoliticalRumor,
    20: l10n.sharedReportReasonSocialRumor,
    22: l10n.sharedReportReasonFalseInfo,
    5: l10n.sharedReportReasonSpoiler,
    8: l10n.sharedReportReasonIrrelevant,
    18: l10n.sharedReportReasonRaffle,
    17: l10n.sharedReportReasonMinors,
    0: l10n.sharedReportReasonOther,
  };
  int? _reason;
  String _description = '';
  @override
  Widget build(BuildContext context) {
    final reason = _reason;
    final required = reason == 0 || reason == 22;
    return AlertDialog(
      title: Text(context.l10n.sharedCommentReportTitle),
      scrollable: true,
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<int>(
              isExpanded: true,
              decoration: InputDecoration(
                labelText: context.l10n.sharedReportReasonLabel,
              ),
              items: [
                for (final entry in _reasons(context.l10n).entries)
                  DropdownMenuItem(value: entry.key, child: Text(entry.value)),
              ],
              onChanged: (v) => setState(() => _reason = v),
            ),
            const SizedBox(height: 12),
            TextField(
              maxLength: 500,
              minLines: 2,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: required
                    ? context.l10n.sharedReportDescriptionRequired
                    : context.l10n.sharedReportDescriptionOptional,
              ),
              onChanged: (text) => setState(() => _description = text.trim()),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.actionCancel),
        ),
        FilledButton(
          onPressed: reason == null || required && _description.isEmpty
              ? null
              : () => Navigator.pop(context, (
                  reason: reason,
                  description: _description,
                )),
          child: Text(context.l10n.sharedReportSubmit),
        ),
      ],
    );
  }
}

class _SaveCommentDialog extends ConsumerStatefulWidget {
  const _SaveCommentDialog({required this.comment});
  final CommentEntry comment;
  @override
  ConsumerState<_SaveCommentDialog> createState() => _SaveCommentDialogState();
}

class _SaveCommentDialogState extends ConsumerState<_SaveCommentDialog> {
  final _preview = GlobalKey();
  bool _saving = false;

  Future<void> _save() async {
    final saver = ref.read(commentImageSaverProvider);
    if (_saving || saver == null) return;
    setState(() => _saving = true);
    try {
      final png = await captureWidgetPng(_preview, pixelRatio: 2);
      if (!mounted) return;
      final path = await saver(png);
      if (mounted && path != null) {
        showAppNotice(context, context.l10n.sharedCommentImageSaved(path));
        Navigator.pop(context);
      }
    } catch (_) {
      if (mounted) {
        showAppNotice(context, context.l10n.sharedCommentImageSaveFailed);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: Text(context.l10n.sharedCommentSave),
      scrollable: true,
      content: SizedBox(
        width: 440,
        child: RepaintBoundary(
          key: _preview,
          child: Material(
            color: Theme.of(context).colorScheme.surface,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CommentAuthorHeader(comment: widget.comment),
                  const SizedBox(height: 8),
                  CommentRichContent(comment: widget.comment),
                ],
              ),
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: Text(context.l10n.actionCancel),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(
            _saving ? context.l10n.sharedSaving : context.l10n.sharedSaveImage,
          ),
        ),
      ],
    ),
  );
}
