import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/external_links.dart';
import '../../../domain/video.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_notice.dart';
import '../../../shared/ui/video_access_badge.dart';

class VideoAccessNotice extends ConsumerWidget {
  const VideoAccessNotice({super.key, required this.video});

  final VideoSummary video;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = video.access;
    if (access.kind == VideoAccessKind.normal) return const SizedBox.shrink();
    final l10n = context.l10n;
    final text = access.canWatch == true
        ? l10n.videoAccessGranted
        : access.kind == VideoAccessKind.chargingExclusive
        ? l10n.videoAccessCharging
        : l10n.videoAccessPurchase;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              VideoAccessBadge(access: access),
              TextButton.icon(
                key: const ValueKey('video-access-official'),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(l10n.videoGoToBilibili),
                onPressed: () async {
                  try {
                    final opened = await ref.read(externalLinkOpenerProvider)(
                      Uri.https('www.bilibili.com', '/video/${video.id.value}'),
                    );
                    if (!opened && context.mounted) {
                      showAppNotice(context, l10n.videoOpenOfficialFailed);
                    }
                  } on Exception {
                    if (context.mounted) {
                      showAppNotice(context, l10n.videoOpenOfficialFailed);
                    }
                  }
                },
              ),
            ],
          ),
          Text(text, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
