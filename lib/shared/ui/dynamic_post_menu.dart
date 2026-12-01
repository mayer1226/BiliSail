import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/dynamic_post.dart';
import '../../domain/user.dart';
import '../../features/auth/application/auth_controller.dart';
import '../../features/dynamic/application/dynamic_actions_controller.dart';
import '../../features/dynamic/application/dynamic_composer_controller.dart';
import '../../features/dynamic/application/dynamic_content_state.dart';
import '../../features/dynamic/application/dynamic_management_controller.dart';
import '../../features/dynamic/domain/dynamic_draft.dart' show DynamicMention;
import '../../features/image_viewer/application/image_viewer_controller.dart';
import '../../features/profile/application/profile_actions_controller.dart';
import '../../features/video/domain/video_card_interactions.dart';
import '../../l10n/l10n.dart';
import 'app_dialog.dart';
import 'app_notice.dart';
import 'save_widget_image.dart';
import 'dynamic_compose_editor.dart';
import 'dynamic_post_card.dart';
import 'dynamic_publish_forms.dart';
import 'video_card_interaction_scope.dart';
import 'video_card_menu_sheet.dart';

Future<void> showDynamicPostMenu(
  BuildContext context,
  DynamicPost post, {
  VoidCallback? onShare,
  ValueChanged<Uri>? onOpenLink,
  VoidCallback? onLogin,
}) => showAppDialog<void>(
  context: context,
  builder: (_) => DynamicPostMenu(
    post: post,
    onShare: onShare,
    onOpenLink: onOpenLink,
    onLogin: onLogin,
  ),
);

class DynamicPostMenu extends ConsumerWidget {
  const DynamicPostMenu({
    super.key,
    required this.post,
    this.onShare,
    this.onOpenLink,
    this.onLogin,
  });
  final DynamicPost post;
  final VoidCallback? onShare, onLogin;
  final ValueChanged<Uri>? onOpenLink;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overlay = ref.watch(dynamicContentProvider),
        current = overlay.posts[post.id] ?? post;
    final provider = dynamicManagementProvider(post.id),
        state = ref.watch(provider),
        controller = ref.read(provider.notifier);
    final auth = ref.watch(authControllerProvider),
        repo = ref.watch(dynamicRepositoryProvider);
    final menuScope = repo?.accountScope, menuEpoch = repo?.sessionEpoch;
    bool sameAccount() =>
        context.mounted &&
        repo?.accountScope == menuScope &&
        repo?.sessionEpoch == menuEpoch;
    final own = controller.owns(current),
        locks = overlay.locked[post.id] ?? const <String>{};
    void notice() {
      final m = ref.read(provider).message;
      if (context.mounted && m != null) showAppNotice(context, m);
    }

    Future<bool> confirm(String title, String text) async =>
        await showAppDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),
            content: SingleChildScrollView(child: Text(text)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(context.l10n.actionCancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(context.l10n.dynamicuiConfirm),
              ),
            ],
          ),
        ) ==
        true;
    Future<void> run(
      Future<bool> Function() work,
      String success, {
      bool needsLogin = true,
    }) async {
      if (!sameAccount()) return;
      if (needsLogin && !auth.isSignedIn) {
        onLogin?.call();
        if (onLogin == null) {
          showAppNotice(context, context.l10n.dynamicuiLoginRequired);
        }
        return;
      }
      if (await work()) {
        if (context.mounted) showAppNotice(context, success);
      } else {
        notice();
      }
    }

    Widget item(
      String text,
      IconData icon,
      VoidCallback? tap, {
      String? action,
    }) => ListTile(
      leading: Icon(icon),
      title: Text(text),
      enabled: !state.busy && (action == null || !locks.contains(action)),
      onTap: tap,
    );
    Future<void> copy(String value) async {
      try {
        await Clipboard.setData(ClipboardData(text: value));
        if (context.mounted) {
          showAppNotice(context, context.l10n.dynamicuiCopied);
        }
      } on PlatformException {
        if (context.mounted) {
          showAppNotice(context, context.l10n.dynamicuiCopyFailed);
        }
      }
    }

    final video = current.video ?? current.original?.video;
    final toggle = VideoCardInteractionScope.maybeOf(context)?.interactions;
    return PopScope(
      canPop: !state.busy,
      child: DynamicFormDialog(
        title: context.l10n.dynamicuiPostActions,
        canClose: !state.busy,
        body: ListView(
          children: [
            Text(
              current.authorName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            item(context.l10n.dynamicuiSharePost, Icons.share_outlined, () {
              Navigator.pop(context);
              onShare?.call();
            }),
            item(
              context.l10n.dynamicuiCopyPostLink,
              Icons.link,
              () => copy(
                Uri.https('t.bilibili.com', '/${current.id}').toString(),
              ),
            ),
            item(
              context.l10n.dynamicuiCopyPostText,
              Icons.copy,
              () => copy(
                [
                  current.title,
                  current.text,
                ].where((s) => s.isNotEmpty).join('\n'),
              ),
            ),
            item(context.l10n.dynamicuiSavePost, Icons.save_alt, () async {
              await showAppDialog<void>(
                context: context,
                builder: (_) => DynamicPostSaveDialog(post: current),
              );
            }),
            if (video != null && toggle is VideoCardWatchLaterToggle)
              item(
                context.l10n.channelWatchLater,
                Icons.watch_later_outlined,
                () async {
                  final result = await (toggle as VideoCardWatchLaterToggle)
                      .addWatchLater(video.id);
                  if (context.mounted) {
                    final message = watchLaterResultMessage(result);
                    if (message != null) showAppNotice(context, message);
                  }
                },
              ),
            if (!current.unavailable &&
                current.authorId != null &&
                const {11, 12, 17}.contains(current.commentTarget?.type.value))
              item(
                context.l10n.dynamicuiShareToMessage,
                Icons.forward_to_inbox,
                () =>
                    sharePostToMessage(context, ref, current, onLogin: onLogin),
              ),
            if (current.authorId != null && !own)
              item(
                context.l10n.dynamicuiTempBlockUploader,
                Icons.visibility_off_outlined,
                () {
                  ref
                      .read(dynamicContentProvider.notifier)
                      .hideAuthor(current.authorId!.value, current.authorName);
                  Navigator.pop(context);
                },
              ),
            if (overlay.hiddenAuthors.isNotEmpty)
              item(
                context.l10n.dynamicuiManageTempBlocks,
                Icons.manage_accounts_outlined,
                () => showTemporaryDynamicBlocks(context),
              ),
            if (own) ...[
              const Divider(),
              item(
                current.pinned
                    ? context.l10n.dynamicuiUnpin
                    : context.l10n.dynamicuiPinPost,
                Icons.vertical_align_top,
                () => run(
                  () => controller.pin(current),
                  context.l10n.dynamicuiPinUpdated,
                ),
                action: 'pin',
              ),
              item(
                context.l10n.dynamicuiVisibility,
                Icons.visibility_outlined,
                () async {
                  final updatedMessage =
                      context.l10n.dynamicuiVisibilityUpdated;
                  final value = await showAppDialog<bool>(
                    context: context,
                    builder: (context) => SimpleDialog(
                      title: Text(context.l10n.dynamicuiVisibility),
                      children: [
                        SimpleDialogOption(
                          onPressed: () => Navigator.pop(context, false),
                          child: Text(context.l10n.dynamicuiVisibleEveryone),
                        ),
                        SimpleDialogOption(
                          onPressed: () => Navigator.pop(context, true),
                          child: Text(context.l10n.dynamicuiVisibleOnlyMe),
                        ),
                      ],
                    ),
                  );
                  if (value != null && sameAccount()) {
                    await run(
                      () => controller.visibility(current, value),
                      updatedMessage,
                    );
                  }
                },
                action: 'visibility',
              ),
              if (current.commentTarget != null)
                item(
                  context.l10n.dynamicuiInteractionSettings,
                  Icons.mark_unread_chat_alt_outlined,
                  () async {
                    if (!await controller.loadInteraction(current)) {
                      notice();
                      return;
                    }
                    if (context.mounted) {
                      await showAppDialog<void>(
                        context: context,
                        builder: (_) =>
                            _DynamicInteractionDialog(post: current),
                      );
                    }
                  },
                ),
              if (current.editable)
                item(context.l10n.dynamicuiEditPost, Icons.edit_note, () async {
                  final draft = await controller.editDraft(current);
                  if (draft == null) {
                    notice();
                    return;
                  }
                  if (!context.mounted) return;
                  final success = await showAppDialog<bool>(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => ProviderScope(
                      overrides: [
                        dynamicComposerProvider.overrideWith(
                          () => DynamicComposerController(editDraft: draft),
                        ),
                      ],
                      child: Consumer(
                        builder: (context, ref, _) {
                          ref.listen(
                            dynamicComposerProvider.select((s) => s.uncertain),
                            (_, uncertain) {
                              if (uncertain) {
                                ref
                                    .read(dynamicContentProvider.notifier)
                                    .lock(current.id, 'edit');
                              }
                            },
                          );
                          return const DynamicComposeDialog();
                        },
                      ),
                    ),
                  );
                  if (success == true && context.mounted) {
                    await controller.refresh();
                    if (context.mounted) {
                      showAppNotice(context, context.l10n.dynamicuiEditSaved);
                    }
                  }
                }, action: 'edit'),
              item(
                context.l10n.dynamicuiCheckPublicVisibility,
                Icons.fact_check_outlined,
                () async {
                  final ok = await controller.checkPublic(current);
                  if (!context.mounted) return;
                  if (!ok) {
                    notice();
                    return;
                  }
                  final visible = ref.read(provider).publicVisible;
                  await showAppDialog<void>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(context.l10n.dynamicuiPublicVisibility),
                      content: SingleChildScrollView(
                        child: Text(
                          visible == true
                              ? context.l10n.dynamicuiPublicVisible
                              : context.l10n.dynamicuiPublicNotVisible,
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(context.l10n.dynamicuiClose),
                        ),
                      ],
                    ),
                  );
                },
              ),
              item(
                context.l10n.dynamicuiDeletePost,
                Icons.delete_outline,
                () async {
                  if (await confirm(
                        context.l10n.dynamicuiDeletePost,
                        context.l10n.dynamicuiDeleteConfirm,
                      ) &&
                      sameAccount()) {
                    if (await controller.remove(current)) {
                      if (context.mounted) Navigator.pop(context);
                    } else {
                      notice();
                    }
                  }
                },
                action: 'remove',
              ),
            ] else if (current.authorId != null) ...[
              const Divider(),
              item(
                context.l10n.dynamicuiReportPost,
                Icons.flag_outlined,
                () async {
                  if (!auth.isSignedIn) {
                    onLogin?.call();
                    if (onLogin == null) {
                      showAppNotice(
                        context,
                        context.l10n.dynamicuiLoginToReport,
                      );
                    }
                    return;
                  }
                  await showAppDialog<void>(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => _DynamicReportDialog(post: current),
                  );
                },
                action: 'report',
              ),
              item(context.l10n.dynamicuiBlockUploader, Icons.block, () async {
                if (!auth.isSignedIn) {
                  onLogin?.call();
                  if (onLogin == null) {
                    showAppNotice(context, context.l10n.dynamicuiLoginToBlock);
                  }
                  return;
                }
                final blocked = await showAppDialog<bool>(
                  context: context,
                  builder: (_) => _DynamicBlockDialog(
                    author: current.authorId!,
                    name: current.authorName,
                    scope: menuScope,
                    epoch: menuEpoch,
                  ),
                );
                if (blocked == true && context.mounted && sameAccount()) {
                  ref
                      .read(dynamicContentProvider.notifier)
                      .hideAuthor(current.authorId!.value, current.authorName);
                  Navigator.pop(context);
                }
              }),
            ],
            item(
              context.l10n.dynamicuiRefreshPostState,
              Icons.refresh,
              () => run(
                controller.refresh,
                context.l10n.dynamicuiPostStateRefreshed,
                needsLogin: false,
              ),
            ),
            if (locks.isNotEmpty) Text(context.l10n.dynamicuiLocksNotice),
            if (state.message case final message?)
              Padding(padding: const EdgeInsets.all(12), child: Text(message)),
          ],
        ),
      ),
    );
  }
}

Future<void> showTemporaryDynamicBlocks(BuildContext context) =>
    showAppDialog<void>(
      context: context,
      builder: (_) => Consumer(
        builder: (context, ref, _) {
          final authors = ref.watch(dynamicContentProvider).hiddenAuthors;
          return DynamicFormDialog(
            title: context.l10n.dynamicuiTemporaryBlockedUploaders,
            body: ListView(
              children: [
                Text(context.l10n.dynamicuiTempBlocksRestoreHint),
                if (authors.isEmpty)
                  Text(context.l10n.dynamicuiNoTempBlockedUploaders),
                for (final e in authors.entries)
                  ListTile(
                    title: Text(e.value),
                    subtitle: Text('UID ${e.key}'),
                    trailing: TextButton(
                      onPressed: () => ref
                          .read(dynamicContentProvider.notifier)
                          .restoreAuthor(e.key),
                      child: Text(context.l10n.dynamicuiRestoreVisible),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );

class _DynamicInteractionDialog extends ConsumerWidget {
  const _DynamicInteractionDialog({required this.post});
  final DynamicPost post;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = dynamicManagementProvider(post.id),
        state = ref.watch(provider),
        s = state.interaction;
    final locked =
        ref
            .watch(dynamicContentProvider)
            .locked[post.id]
            ?.contains('interaction') ==
        true;
    return DynamicFormDialog(
      title: context.l10n.dynamicuiInteractionSettings,
      canClose: !state.busy,
      body: ListView(
        children: [
          SwitchListTile(
            title: Text(context.l10n.dynamicuiSelectedComments),
            value: s?.selected ?? false,
            onChanged: state.busy || locked || s?.canSelect != true
                ? null
                : (v) => ref
                      .read(provider.notifier)
                      .setInteraction(post, v ? 1 : 2),
          ),
          SwitchListTile(
            title: Text(context.l10n.dynamicuiReplyAllow),
            value: s?.comments ?? false,
            onChanged: state.busy || locked || s?.canComment != true
                ? null
                : (v) => ref
                      .read(provider.notifier)
                      .setInteraction(post, v ? 4 : 3),
          ),
          if (state.message case final message?) Text(message),
        ],
      ),
      actions: [
        TextButton(
          onPressed: state.busy
              ? null
              : () => ref.read(provider.notifier).loadInteraction(post),
          child: Text(context.l10n.dynamicuiRefreshSettings),
        ),
      ],
    );
  }
}

class _DynamicBlockDialog extends ConsumerWidget {
  const _DynamicBlockDialog({
    required this.author,
    required this.name,
    required this.scope,
    required this.epoch,
  });
  final UserId author;
  final String name;
  final String? scope;
  final int? epoch;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = profileActionsControllerProvider(author),
        state = ref.watch(provider),
        repo = ref.watch(dynamicRepositoryProvider);
    final current = repo?.accountScope == scope && repo?.sessionEpoch == epoch;
    return PopScope(
      canPop: !state.busy,
      child: AlertDialog(
        title: Text(context.l10n.dynamicuiBlockUploaderTitle),
        content: SingleChildScrollView(
          child: Text(
            !current
                ? context.l10n.dynamicuiAccountChanged
                : state.message ??
                      (state.blocked == null
                          ? context.l10n.dynamicuiReadingBlocklist
                          : state.blocked == true
                          ? context.l10n.dynamicuiAlreadyBlocked
                          : context.l10n.dynamicuiBlockConfirm(name)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: state.busy ? null : () => Navigator.pop(context),
            child: Text(context.l10n.actionCancel),
          ),
          FilledButton(
            onPressed:
                !current ||
                    state.busy ||
                    (state.blocked == null && state.message == null)
                ? null
                : () async {
                    if (state.blocked == null) {
                      await ref.read(provider.notifier).refresh();
                      return;
                    }
                    if (state.blocked != true) {
                      await ref.read(provider.notifier).setBlocked(true);
                    }
                    if (context.mounted && ref.read(provider).blocked == true) {
                      Navigator.pop(context, true);
                    }
                  },
            child: Text(
              state.blocked == null
                  ? context.l10n.dynamicuiRefreshStatus
                  : context.l10n.dynamicuiConfirm,
            ),
          ),
        ],
      ),
    );
  }
}

class _DynamicReportDialog extends ConsumerStatefulWidget {
  const _DynamicReportDialog({required this.post});
  final DynamicPost post;
  @override
  ConsumerState<_DynamicReportDialog> createState() =>
      _DynamicReportDialogState();
}

class _DynamicReportDialogState extends ConsumerState<_DynamicReportDialog> {
  final _text = TextEditingController();
  int _reason = 4;
  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = dynamicManagementProvider(widget.post.id),
        state = ref.watch(provider);
    ref.listen(
      authControllerProvider.select(
        (a) => (
          a.status,
          a.mid,
          ref.read(dynamicRepositoryProvider)?.sessionEpoch,
        ),
      ),
      (_, _) => _text.clear(),
    );
    final locked =
        ref
            .watch(dynamicContentProvider)
            .locked[widget.post.id]
            ?.contains('report') ==
        true;
    return PopScope(
      canPop: !state.busy,
      child: DynamicFormDialog(
        title: context.l10n.dynamicuiReportPost,
        canClose: !state.busy,
        body: ListView(
          children: [
            DropdownButtonFormField<int>(
              initialValue: _reason,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: context.l10n.dynamicuiReportReason,
              ),
              items: [
                for (final e in _reportReasons(context.l10n).entries)
                  DropdownMenuItem(value: e.key, child: Text(e.value)),
              ],
              onChanged: state.busy || locked
                  ? null
                  : (v) => setState(() => _reason = v ?? 4),
            ),
            TextField(
              controller: _text,
              enabled: !state.busy && !locked,
              maxLength: 500,
              minLines: 3,
              maxLines: 6,
              decoration: InputDecoration(
                labelText: context.l10n.dynamicuiReportDetail,
              ),
            ),
            if (state.message case final message?) Text(message),
            if (locked) Text(context.l10n.dynamicuiReportLocked),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: state.busy || locked
                ? null
                : () async {
                    if (_reason == 0 && _text.text.trim().isEmpty) {
                      showAppNotice(
                        context,
                        context.l10n.dynamicuiReportDetailRequired,
                      );
                      return;
                    }
                    if (await ref
                            .read(provider.notifier)
                            .report(widget.post, _reason, _text.text) &&
                        context.mounted) {
                      Navigator.pop(context);
                      showAppNotice(
                        context,
                        context.l10n.dynamicuiReportSubmitted,
                      );
                    }
                  },
            child: Text(context.l10n.dynamicuiSubmitReport),
          ),
        ],
      ),
    );
  }
}

Map<int, String> _reportReasons(AppLocalizations l10n) => {
  4: l10n.dynamicuiPostReasonSpam,
  8: l10n.dynamicuiPostReasonFlameWar,
  1: l10n.dynamicuiReasonPorn,
  5: l10n.dynamicuiPostReasonAbuse,
  3: l10n.dynamicuiPostReasonIllegal,
  9: l10n.dynamicuiPostReasonPoliticalRumor,
  10: l10n.dynamicuiPostReasonSocialRumor,
  12: l10n.dynamicuiPostReasonFalseInfo,
  13: l10n.dynamicuiPostReasonIllegalLink,
  0: l10n.dynamicuiPostReasonOther,
};

class DynamicPostSaveDialog extends ConsumerStatefulWidget {
  const DynamicPostSaveDialog({super.key, required this.post});
  final DynamicPost post;
  @override
  ConsumerState<DynamicPostSaveDialog> createState() =>
      _DynamicPostSaveDialogState();
}

class _DynamicPostSaveDialogState extends ConsumerState<DynamicPostSaveDialog> {
  final _key = GlobalKey();
  bool _busy = false;
  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      final exporter = ref.read(imageExportServiceProvider);
      await exporter.save(await captureWidgetPng(_key));
      if (mounted) showAppNotice(context, context.l10n.dynamicuiPostImageSaved);
    } catch (_) {
      if (mounted) {
        showAppNotice(context, context.l10n.dynamicuiPostImageSaveFailed);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: DynamicFormDialog(
      title: context.l10n.dynamicuiSavePost,
      canClose: !_busy,
      body: SingleChildScrollView(
        child: RepaintBoundary(
          key: _key,
          child: Material(
            color: Theme.of(context).colorScheme.surface,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DynamicPostCard(post: widget.post, inDetail: true),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    Uri.https(
                      't.bilibili.com',
                      '/${widget.post.id}',
                    ).toString(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        FilledButton(
          onPressed: _busy || !ref.watch(imageExportServiceProvider).supported
              ? null
              : _save,
          child: Text(
            _busy
                ? context.l10n.dynamicuiSaving
                : context.l10n.dynamicuiSaveImage,
          ),
        ),
      ],
    ),
  );
}

Future<void> sharePostToMessage(
  BuildContext context,
  WidgetRef ref,
  DynamicPost post, {
  VoidCallback? onLogin,
}) async {
  if (!ref.read(authControllerProvider).isSignedIn) {
    if (onLogin == null) {
      showAppNotice(context, context.l10n.dynamicuiLoginRequired);
    } else {
      onLogin();
    }
    return;
  }
  final repo = ref.read(dynamicRepositoryProvider);
  final scope = repo?.accountScope, epoch = repo?.sessionEpoch;
  bool current() =>
      context.mounted &&
      repo != null &&
      repo.accountScope == scope &&
      repo.sessionEpoch == epoch;
  final user = await showAppDialog<DynamicMention>(
    context: context,
    builder: (_) => const DynamicMentionPicker(),
  );
  if (user == null || !context.mounted || !current()) return;
  final article = post.commentTarget?.type.value == 12;
  final needsConfirmation =
      ref
          .read(dynamicContentProvider)
          .locked[post.id]
          ?.contains('share:${user.id}') ==
      true;
  final confirmed = await showAppDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.dynamicuiShareToMessage),
      content: Text(
        needsConfirmation
            ? (article
                  ? context.l10n.dynamicuiShareRetryArticle(user.name)
                  : context.l10n.dynamicuiShareRetryPost(user.name))
            : (article
                  ? context.l10n.dynamicuiShareConfirmArticle(user.name)
                  : context.l10n.dynamicuiShareConfirmPost(user.name)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(context.l10n.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(
            needsConfirmation
                ? context.l10n.dynamicuiConfirmNotSentRetry
                : context.l10n.dynamicuiConfirm,
          ),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted || !current()) return;
  final provider = dynamicManagementProvider(post.id);
  final subscription = ref.listenManual(provider, (_, _) {});
  try {
    final success = await ref
        .read(provider.notifier)
        .shareMessage(
          post,
          UserId(user.id),
          confirmedUnsent: needsConfirmation,
        );
    if (!context.mounted || !current()) return;
    final message = success
        ? context.l10n.dynamicuiSentToMessage
        : ref.read(provider).message;
    if (message != null) showAppNotice(context, message);
  } finally {
    subscription.close();
  }
}
