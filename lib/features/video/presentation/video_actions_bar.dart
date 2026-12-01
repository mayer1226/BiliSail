import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/input/input_stroke.dart';
import '../../../core/input/shortcut_dispatcher.dart';
import '../../../core/network/api_requests.dart';
import '../../../core/platform/passport_captcha.dart';
import '../../../core/presentation/input_scope.dart';
import '../../../core/presentation/workspace_activity.dart';
import '../../../domain/shortcut_command.dart';
import '../../../shared/ui/app_dialog.dart';
import '../../../core/platform/external_links.dart';
import '../../../domain/app_failure.dart';
import '../../../domain/request_cancellation.dart';
import '../../../domain/video.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_notice.dart';
import '../../../shared/ui/interaction_icon.dart';
import '../../../shared/ui/video_card.dart';
import '../application/video_actions_controller.dart';
import '../domain/video_actions_repository.dart';

typedef VideoCoinCaptchaPresenter = Future<PassportCaptchaProof?> Function(
  BuildContext context,
  String gt,
  String challenge,
  RequestCancellation cancellation,
);

final videoCoinCaptchaPresenterProvider = Provider<VideoCoinCaptchaPresenter>(
  (ref) =>
      (context, gt, challenge, cancellation) => showPassportCaptcha(
        context,
        gt,
        challenge,
        cancellation: cancellation,
      ),
);

class VideoActionsScope extends ConsumerStatefulWidget {
  const VideoActionsScope({
    super.key,
    required this.detail,
    required this.onLogin,
    required this.child,
    this.active = true,
  });
  final VideoDetail detail;
  final VoidCallback onLogin;
  final Widget child;
  final bool active;
  @override
  ConsumerState<VideoActionsScope> createState() => _VideoActionsScopeState();
}

class _VideoActionsScopeState extends ConsumerState<VideoActionsScope> {
  bool _active = false;
  Object? _interaction;
  RequestCancellation? _coinLifetime;
  int _revision = 0;

  VideoActionTarget? get _target {
    final aid = widget.detail.aid;
    return aid == null ? null : (id: widget.detail.summary.id, aid: aid);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateActivity();
  }

  @override
  void didUpdateWidget(VideoActionsScope oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.detail.summary.id != widget.detail.summary.id ||
        oldWidget.detail.aid != widget.detail.aid) {
      _invalidateInteraction();
    }
    _updateActivity();
  }

  void _updateActivity() {
    final active = WorkspaceActivity.isActive(context) && widget.active;
    if (!active && _active) _invalidateInteraction();
    _active = active;
  }

  void _invalidateInteraction() {
    _revision++;
    _interaction = null;
    _coinLifetime?.cancel();
    _coinLifetime = null;
  }

  @override
  void dispose() {
    _coinLifetime?.cancel();
    super.dispose();
  }

  bool Function() _currentOperation() {
    final revision = _revision;
    final scope = ref.read(videoActionsRepositoryProvider).accountScope;
    final epoch = ref.read(sessionEpochProvider);
    final startedAt = epoch();
    return () =>
        mounted &&
        _active &&
        revision == _revision &&
        epoch() == startedAt &&
        ref.read(videoActionsRepositoryProvider).accountScope == scope;
  }

  void _notice(String message) {
    if (mounted) {
      showAppNotice(context, message);
    }
  }

  Future<void> _run(
    Future<bool> Function(VideoActionsController) action,
  ) async {
    if (!_active) return;
    final target = _target;
    if (target == null) return;
    final provider = videoActionsControllerProvider(target);
    if (!ref.read(provider).signedIn) {
      widget.onLogin();
      return;
    }
    final controller = ref.read(provider.notifier);
    final current = _currentOperation();
    await action(controller);
    if (current()) {
      final message = ref.read(provider).message;
      if (message != null) _notice(message);
    }
  }

  Future<void> _coin() async {
    final l10n = context.l10n;
    final target = _target;
    if (target == null) return;
    final provider = videoActionsControllerProvider(target);
    final state = ref.read(provider);
    if (!state.signedIn) {
      widget.onLogin();
      return;
    }
    final current = _currentOperation();
    if (state.uncertain.contains('coin')) {
      await ref.read(provider.notifier).refresh();
      if (current()) {
        final refreshed = ref.read(provider);
        _notice(
          refreshed.uncertain.contains('coin')
              ? refreshed.message ?? l10n.videoCoinCheckFailed
              : l10n.videoCoinRefreshed,
        );
      }
      return;
    }
    final available = state.remainingCoins(widget.detail.coinLimit);
    if (available == 0) {
      _notice(context.l10n.videoAlreadyCoined);
      return;
    }
    final count = await showAppDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.videoCoinTitle),
        content: Text(context.l10n.videoCoinPrompt),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.actionCancel),
          ),
          for (var count = 1; count <= available; count++)
            FilledButton(
              onPressed: () => Navigator.pop(context, count),
              child: Text(context.l10n.videoCoinCount(count)),
            ),
        ],
      ),
    );
    if (count != null && current()) {
      final lifetime = _coinLifetime = RequestCancellation();
      try {
        await _run(
          (controller) => controller.coin(
            count,
            limit: widget.detail.coinLimit,
            lifetime: lifetime,
            solveCaptcha: (gt, challenge, cancellation) async {
              if (!current()) return null;
              try {
                final proof = await ref.read(videoCoinCaptchaPresenterProvider)(
                  context,
                  gt,
                  challenge,
                  cancellation,
                );
                if (proof == null || !current()) return null;
                return (
                  challenge: proof.challenge,
                  validate: proof.validate,
                  seccode: proof.seccode,
                );
              } on PassportCaptchaException {
                throw AppFailure(
                  AppFailureKind.unknown,
                  l10n.videoCoinCaptchaFailed,
                );
              }
            },
          ),
        );
      } finally {
        if (identical(_coinLifetime, lifetime)) _coinLifetime = null;
      }
    }
  }

  Future<void> _favorite() async {
    final l10n = context.l10n;
    final target = _target;
    if (target == null) return;
    final provider = videoActionsControllerProvider(target);
    if (!ref.read(provider).signedIn) {
      widget.onLogin();
      return;
    }
    final current = _currentOperation();
    try {
      final folders = await ref.read(provider.notifier).folders();
      if (!mounted ||
          !current() ||
          InputScope.of<Object>(context)?.routes.modal == true) {
        return;
      }
      final selected = await showAppDialog<Set<String>>(
        context: context,
        builder: (_) => _FavoriteDialog(folders: folders),
      );
      if (selected != null && current()) {
        await _run((c) => c.favorite(folders, selected));
      }
    } catch (e) {
      if (current() &&
          (e is! AppFailure || e.kind != AppFailureKind.cancelled)) {
        _notice(e is AppFailure ? e.message : l10n.videoFoldersLoadFailed);
      }
    }
  }

  Future<CommandOutcome> _share() async {
    final l10n = context.l10n;
    final revision = _revision;
    try {
      await Clipboard.setData(
        ClipboardData(
          text:
              'https://www.bilibili.com/video/${widget.detail.summary.id.value}',
        ),
      );
    } on PlatformException {
      if (revision == _revision) _notice(l10n.videoCopyLinkFailed);
      return CommandOutcome.failed;
    }
    if (revision == _revision) _notice(l10n.videoLinkCopied);
    return CommandOutcome.completed;
  }

  Future<CommandOutcome> _invoke(ShortcutAction action) async {
    if (!_active) return CommandOutcome.stale;
    if (action == ShortcutAction.shareVideo) return _share();
    final target = _target;
    if (target == null) return CommandOutcome.noOp;
    final state = ref.read(videoActionsControllerProvider(target));
    if (_interaction != null || state.busy) return CommandOutcome.busy;
    final allowed = switch (action) {
      ShortcutAction.likeVideo ||
      ShortcutAction.coinVideo => _enabled(state, needsState: true),
      ShortcutAction.favoriteVideo => _enabled(state),
      _ => false,
    };
    if (!allowed) return CommandOutcome.noOp;
    final interaction = Object();
    setState(() => _interaction = interaction);
    try {
      await switch (action) {
        ShortcutAction.likeVideo => _run((c) => c.toggleLike()),
        ShortcutAction.coinVideo => _coin(),
        _ => _favorite(),
      };
      return CommandOutcome.completed;
    } finally {
      if (mounted && identical(_interaction, interaction)) {
        setState(() => _interaction = null);
      }
    }
  }

  bool _enabled(VideoActionsState state, {bool needsState = false}) =>
      _target != null &&
      _interaction == null &&
      !state.busy &&
      (!state.signedIn || !needsState || state.loaded && !state.loading);

  void _refresh() {
    if (_target case final target?) {
      ref.read(videoActionsControllerProvider(target).notifier).refresh();
    }
  }

  Future<void> _openOfficial() async {
    final l10n = context.l10n;
    try {
      final opened = await ref.read(externalLinkOpenerProvider)(
        Uri.https(
          'www.bilibili.com',
          '/video/${widget.detail.summary.id.value}',
        ),
      );
      if (!opened) _notice(l10n.videoOpenOfficialFailed);
    } on PlatformException {
      _notice(l10n.videoOpenOfficialFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final target = _target;
    final state = target == null
        ? const VideoActionsState()
        : ref.watch(videoActionsControllerProvider(target));
    return CommandTargetScope<Object>(
      scope: CommandScope.page,
      active: _active,
      revision: () => _revision,
      commands: {
        for (final action in [
          if (target != null) ...[
            ShortcutAction.likeVideo,
            ShortcutAction.coinVideo,
            ShortcutAction.favoriteVideo,
          ],
          ShortcutAction.shareVideo,
        ])
          action: (stroke) => stroke.phase == InputPhase.down
              ? _invoke(action)
              : CommandOutcome.noOp,
      },
      child: _VideoActionsView(
        owner: this,
        detail: widget.detail,
        state: state,
        pending: _interaction != null,
        child: widget.child,
      ),
    );
  }
}

class _VideoActionsView extends InheritedWidget {
  const _VideoActionsView({
    required this.owner,
    required this.detail,
    required this.state,
    required this.pending,
    required super.child,
  });
  final _VideoActionsScopeState owner;
  final VideoDetail detail;
  final VideoActionsState state;
  final bool pending;

  @override
  bool updateShouldNotify(_VideoActionsView oldWidget) =>
      owner != oldWidget.owner ||
      detail != oldWidget.detail ||
      state != oldWidget.state ||
      pending != oldWidget.pending;
}

class VideoActionsBar extends StatelessWidget {
  const VideoActionsBar({
    super.key,
    this.menuOnly = false,
    this.onReload,
    this.onOpenStory,
    this.menuIconColor,
    this.onDownload,
  });
  static const _captionStyle = TextStyle(fontSize: 12, height: 1.15);

  static double heightFor(BuildContext context) =>
      (32 + MediaQuery.textScalerOf(context).scale(12) * 1.15).clamp(
        48,
        double.infinity,
      );
  final bool menuOnly;
  final Color? menuIconColor;
  final VoidCallback? onOpenStory;
  final VoidCallback? onReload;
  final VoidCallback? onDownload;

  @override
  Widget build(BuildContext context) {
    final view = context
        .dependOnInheritedWidgetOfExactType<_VideoActionsView>();
    if (view == null) return const SizedBox.shrink();
    final owner = view.owner;
    final state = view.state;
    bool enabled({bool needsState = false}) =>
        owner._enabled(state, needsState: needsState);
    if (menuOnly) {
      return PopupMenuButton<String>(
        tooltip: context.l10n.videoMore,
        iconColor: menuIconColor,
        onSelected: (value) {
          if (value == 'story') onOpenStory?.call();
          if (value == 'download') onDownload?.call();
          if (value == 'watchLater') {
            owner._run((c) => c.watchLater());
          }
          if (value == 'reload') {
            owner._refresh();
            onReload?.call();
          }
        },
        itemBuilder: (_) => [
          if (onOpenStory != null)
            PopupMenuItem(
              value: 'story',
              child: Text(context.l10n.videoStoryMode),
            ),
          if (onDownload != null)
            PopupMenuItem(
              value: 'download',
              child: Text(context.l10n.videoDownload),
            ),
          PopupMenuItem(
            value: 'watchLater',
            enabled: enabled() && !state.watchLaterAdded,
            child: Text(
              state.watchLaterAdded
                  ? context.l10n.videoAddedWatchLater
                  : context.l10n.channelWatchLater,
            ),
          ),
          PopupMenuItem(value: 'reload', child: Text(context.l10n.videoReload)),
        ],
      );
    }
    Widget action(
      Widget icon,
      String label,
      String caption,
      VoidCallback? onTap, {
      bool selected = false,
    }) {
      final colors = Theme.of(context).colorScheme;
      return Tooltip(
        message: label,
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: selected
                ? colors.primary
                : colors.onSurfaceVariant,
            iconSize: 22,
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.symmetric(horizontal: 6),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              const SizedBox(height: 2),
              Text(caption, style: _captionStyle, maxLines: 1, softWrap: false),
            ],
          ),
        ),
      );
    }

    final detail = view.detail;
    final selectionKey = ValueKey((detail.summary.id, state.loaded));
    final likes = compactCount(detail.likeCount ?? detail.summary.likeCount);
    final coins = compactCount(detail.coinCount);
    final coinUncertain = state.uncertain.contains('coin');
    final favorites = compactCount(detail.favoriteCount);
    return SizedBox(
      height: heightFor(context),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            action(
              InteractionIcon(
                InteractionGlyph.like,
                key: selectionKey,
                selected: state.interaction.liked,
              ),
              state.interaction.liked
                  ? context.l10n.videoLiked
                  : context.l10n.videoLikeWithCount(likes),
              likes,
              enabled(needsState: true)
                  ? () => owner._invoke(ShortcutAction.likeVideo)
                  : null,
              selected: state.interaction.liked,
            ),
            action(
              InteractionIcon(
                InteractionGlyph.coin,
                key: selectionKey,
                selected: state.interaction.coins > 0,
              ),
              coinUncertain
                  ? context.l10n.videoCoinCheckStatus
                  : state.interaction.coins > 0
                  ? context.l10n.videoCoinedCount(state.interaction.coins)
                  : context.l10n.videoCoinWithCount(coins),
              coinUncertain ? context.l10n.videoCheck : coins,
              enabled(needsState: true)
                  ? () => owner._invoke(ShortcutAction.coinVideo)
                  : null,
              selected: state.interaction.coins > 0,
            ),
            action(
              InteractionIcon(
                InteractionGlyph.favorite,
                key: selectionKey,
                selected: state.interaction.favorited,
              ),
              state.interaction.favorited
                  ? context.l10n.videoFavorited
                  : context.l10n.videoFavoriteWithCount(favorites),
              favorites,
              enabled()
                  ? () => owner._invoke(ShortcutAction.favoriteVideo)
                  : null,
              selected: state.interaction.favorited,
            ),
            action(
              const InteractionIcon(InteractionGlyph.share),
              context.l10n.videoShare,
              compactCount(detail.shareCount),
              () => owner._invoke(ShortcutAction.shareVideo),
            ),
            action(
              const InteractionIcon(InteractionGlyph.external),
              context.l10n.videoOfficialPage,
              context.l10n.videoOfficialShort,
              owner._openOfficial,
            ),
            if (onDownload != null)
              action(
                const InteractionIcon(InteractionGlyph.download),
                context.l10n.videoDownload,
                context.l10n.navDownloads,
                onDownload,
              ),
            if (state.message case final String message when !state.busy)
              Tooltip(
                message: message,
                child: Icon(
                  state.uncertain.isNotEmpty
                      ? Icons.warning_amber_rounded
                      : Icons.info_outline,
                  size: 18,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class FeaturedVideoActions extends StatelessWidget {
  const FeaturedVideoActions({
    super.key,
    required this.backgroundColor,
    required this.onShowComments,
    required this.horizontal,
  });

  final Color backgroundColor;
  final VoidCallback onShowComments;
  final bool horizontal;

  static const width = 56.0;
  static const _horizontalButtonWidth = 48.0;
  static const _countedActions = 5;
  static const horizontalWidth = _horizontalButtonWidth * (_countedActions + 1);
  static const _menuHeight = 44.0;

  static double verticalHeight(BuildContext context) =>
      actionHeight(context) * _countedActions + _menuHeight;

  static double actionHeight(BuildContext context) =>
      (34 + MediaQuery.textScalerOf(context).scale(11)).clamp(
        48,
        double.infinity,
      );

  @override
  Widget build(BuildContext context) {
    final view = context
        .dependOnInheritedWidgetOfExactType<_VideoActionsView>();
    if (view == null) return const SizedBox.shrink();
    final interaction = view.state.interaction;
    final coinUncertain = view.state.uncertain.contains('coin');
    final detail = view.detail;
    final selectionKey = ValueKey((detail.summary.id, view.state.loaded));
    final owner = view.owner;
    final height = actionHeight(context);
    final buttonWidth = horizontal ? _horizontalButtonWidth : width;

    VoidCallback? onAction(ShortcutAction action, {bool needsState = false}) =>
        owner._enabled(view.state, needsState: needsState)
        ? () => owner._invoke(action)
        : null;

    Widget action({
      required Widget icon,
      required String label,
      required int? count,
      required VoidCallback? onPressed,
      String? caption,
      bool selected = false,
    }) => SizedBox(
      width: buttonWidth,
      height: height,
      child: Semantics(
        label: label,
        selected: selected ? true : null,
        child: Tooltip(
          message: label,
          excludeFromSemantics: true,
          child: TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              foregroundColor: selected
                  ? const Color(0xffff81a9)
                  : Colors.white,
              disabledForegroundColor: Colors.white60,
              padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconTheme.merge(
                  data: const IconThemeData(size: 24),
                  child: icon,
                ),
                const SizedBox(height: 2),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      caption ?? compactCount(count),
                      style: const TextStyle(fontSize: 11, height: 1),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    final buttons = Flex(
      direction: horizontal ? Axis.horizontal : Axis.vertical,
      mainAxisSize: MainAxisSize.min,
      children: [
        action(
          icon: InteractionIcon(
            InteractionGlyph.like,
            key: selectionKey,
            selected: interaction.liked,
          ),
          label: interaction.liked
              ? context.l10n.videoLiked
              : context.l10n.videoLike,
          count: detail.likeCount ?? detail.summary.likeCount,
          onPressed: onAction(ShortcutAction.likeVideo, needsState: true),
          selected: interaction.liked,
        ),
        action(
          icon: InteractionIcon(
            InteractionGlyph.coin,
            key: selectionKey,
            selected: interaction.coins > 0,
          ),
          label: coinUncertain
              ? context.l10n.videoCoinCheckStatus
              : interaction.coins > 0
              ? context.l10n.videoCoinedCount(interaction.coins)
              : context.l10n.videoCoin,
          count: detail.coinCount,
          caption: coinUncertain ? context.l10n.videoCheck : null,
          onPressed: onAction(ShortcutAction.coinVideo, needsState: true),
          selected: interaction.coins > 0,
        ),
        action(
          icon: InteractionIcon(
            InteractionGlyph.favorite,
            key: selectionKey,
            selected: interaction.favorited,
          ),
          label: interaction.favorited
              ? context.l10n.videoFavorited
              : context.l10n.videoFavorite,
          count: detail.favoriteCount,
          onPressed: onAction(ShortcutAction.favoriteVideo),
          selected: interaction.favorited,
        ),
        action(
          icon: const InteractionIcon(InteractionGlyph.comment),
          label: context.l10n.commentTitle,
          count: detail.replyCount,
          onPressed: onShowComments,
        ),
        action(
          icon: const InteractionIcon(InteractionGlyph.share),
          label: context.l10n.videoShare,
          count: detail.shareCount,
          onPressed: () => owner._invoke(ShortcutAction.shareVideo),
        ),
        SizedBox(
          width: buttonWidth,
          height: horizontal ? height : _menuHeight,
          child: const VideoActionsBar(
            menuOnly: true,
            menuIconColor: Colors.white,
          ),
        ),
      ],
    );
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(18),
      child: horizontal
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: buttons,
            )
          : buttons,
    );
  }
}

class _FavoriteDialog extends StatefulWidget {
  const _FavoriteDialog({required this.folders});
  final List<FavoriteFolder> folders;
  @override
  State<_FavoriteDialog> createState() => _FavoriteDialogState();
}

class _FavoriteDialogState extends State<_FavoriteDialog> {
  late final Set<String> _selected = widget.folders
      .where((f) => f.containsVideo)
      .map((f) => f.id)
      .toSet();
  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.videoFavoriteTo),
    content: SizedBox(
      width: 360,
      child: widget.folders.isEmpty
          ? Text(context.l10n.videoNoFavoriteFolders)
          : ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 380),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final folder in widget.folders)
                    CheckboxListTile(
                      title: Text(folder.title),
                      value: _selected.contains(folder.id),
                      onChanged: (value) => setState(
                        () => value == true
                            ? _selected.add(folder.id)
                            : _selected.remove(folder.id),
                      ),
                    ),
                ],
              ),
            ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.l10n.actionCancel),
      ),
      FilledButton(
        onPressed: widget.folders.isEmpty
            ? null
            : () => Navigator.pop(context, _selected),
        child: Text(context.l10n.profileSave),
      ),
    ],
  );
}
