import 'package:material_ui/material_ui.dart';

import '../../core/presentation/public_image_variant.dart';
import '../../domain/dynamic_post.dart';
import '../../l10n/l10n.dart';
import 'app_network_image.dart';
import 'workspace_link.dart';

/// One renderer for major and additional cards, including forwarded content.
class DynamicContentCardView extends StatelessWidget {
  const DynamicContentCardView({
    super.key,
    required this.card,
    this.onOpenLink,
    this.layoutOnly = false,
    this.reservation,
    this.handleAction = false,
    this.onAction,
    this.actionLabel,
  });
  final DynamicContentCard card;
  final ValueChanged<Uri>? onOpenLink;
  final bool layoutOnly;
  final DynamicReservation? reservation;
  final bool handleAction;
  final VoidCallback? onAction;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reserve = reservation ?? card.reservation;
    final description = [
      card.description,
      if (reserve != null) reserve.description,
    ].where((s) => s.isNotEmpty).join(' · ');
    final detail = [
      card.detail,
      if (reserve != null) context.l10n.dynamicuiReservedCount(reserve.total),
    ].where((s) => s.isNotEmpty).join(' · ');
    final l10n = context.l10n;
    final (icon, label) = switch (card.kind) {
      DynamicCardKind.article => (
        Icons.article_outlined,
        l10n.dynamicuiKindArticle,
      ),
      DynamicCardKind.pgc => (Icons.movie_outlined, l10n.dynamicuiKindPgc),
      DynamicCardKind.course => (
        Icons.school_outlined,
        l10n.dynamicuiKindCourse,
      ),
      DynamicCardKind.season => (
        Icons.video_library_outlined,
        l10n.dynamicuiKindSeason,
      ),
      DynamicCardKind.music => (
        Icons.music_note_outlined,
        l10n.dynamicuiKindMusic,
      ),
      DynamicCardKind.medialist => (
        Icons.playlist_play,
        l10n.dynamicuiKindMedialist,
      ),
      DynamicCardKind.live => (Icons.live_tv, l10n.navLive),
      DynamicCardKind.ugc => (Icons.play_circle_outline, l10n.dynamicuiKindUgc),
      DynamicCardKind.goods => (
        Icons.shopping_bag_outlined,
        l10n.dynamicuiKindGoods,
      ),
      DynamicCardKind.reservation => (
        Icons.event_outlined,
        l10n.dynamicuiKindReservation,
      ),
      DynamicCardKind.vote => (Icons.poll_outlined, l10n.dynamicuiPoll),
      DynamicCardKind.lottery => (
        Icons.redeem_outlined,
        l10n.dynamicuiKindLottery,
      ),
      DynamicCardKind.match => (
        Icons.sports_esports_outlined,
        l10n.dynamicuiKindMatch,
      ),
      DynamicCardKind.common => (Icons.link, l10n.dynamicuiKindCommon),
      DynamicCardKind.unknown => (Icons.open_in_new, l10n.dynamicuiKindUnknown),
    };
    final panoramic = {
      DynamicCardKind.pgc,
      DynamicCardKind.course,
      DynamicCardKind.season,
      DynamicCardKind.live,
      DynamicCardKind.ugc,
    }.contains(card.kind);
    Widget image({double? size}) => SizedBox(
      width: size,
      height: size,
      child: layoutOnly
          ? const SizedBox.expand()
          : AppNetworkImage(
              url: publicImageThumbnail(
                card.coverUrl!,
                width: panoramic ? 960 : 256,
              ).toString(),
              cacheWidth: panoramic ? 960 : 256,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  Center(child: Icon(icon, color: scheme.outline)),
            ),
    );
    final target = card.url;
    final openLink =
        card.kind == DynamicCardKind.reservation ||
            target == null ||
            onOpenLink == null
        ? null
        : () => onOpenLink!(target);
    return Material(
      color: scheme.surfaceContainerHighest.withValues(alpha: .55),
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // Consume reservation body taps so the parent dynamic stays closed too.
        onTap: card.kind == DynamicCardKind.reservation ? () {} : openLink,
        onTertiaryTapUp: WorkspaceLinkScope.middleClick(context, openLink),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (panoramic && card.coverUrl != null)
              AspectRatio(aspectRatio: 16 / 9, child: image()),
            Padding(
              padding: const EdgeInsets.all(12),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final stacked =
                      constraints.maxWidth < 280 ||
                      MediaQuery.textScalerOf(context).scale(14) > 22;
                  final text = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(icon, size: 16, color: scheme.primary),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              card.badge.isEmpty ? label : card.badge,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: scheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        card.title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: card.kind == DynamicCardKind.goods
                              ? theme.textTheme.titleSmall?.copyWith(
                                  color: scheme.primary,
                                )
                              : theme.textTheme.bodySmall,
                        ),
                      ],
                      if (detail.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          detail,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ],
                  );
                  final content = Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!panoramic && card.coverUrl != null) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: image(size: stacked ? 48 : 64),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(child: text),
                    ],
                  );
                  final buttonLabel = actionLabel ?? card.actionLabel;
                  final action = buttonLabel.isEmpty
                      ? null
                      : OutlinedButton(
                          onPressed: handleAction
                              ? onAction
                              : card.actionUrl == null || onOpenLink == null
                              ? null
                              : () => onOpenLink!(card.actionUrl!),
                          child: Text(
                            buttonLabel,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                  if (action == null) return content;
                  if (stacked) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        content,
                        const SizedBox(height: 8),
                        Align(alignment: Alignment.centerRight, child: action),
                      ],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(child: content),
                      const SizedBox(width: 10),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 120),
                        child: action,
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
