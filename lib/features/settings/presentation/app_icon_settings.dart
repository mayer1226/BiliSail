import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/app_icon.dart';
import '../../../shared/ui/app_notice.dart';
import '../../../l10n/l10n.dart';
import '../application/settings_controller.dart';
import 'settings_option_label.dart';

final class AppIconSettings extends ConsumerStatefulWidget {
  const AppIconSettings({super.key, required this.value});
  final AppIconPreference value;

  @override
  ConsumerState<AppIconSettings> createState() => _AppIconSettingsState();
}

final class _AppIconSettingsState extends ConsumerState<AppIconSettings> {
  bool _saving = false;

  Future<void> _select(AppIconPreference icon) async {
    setState(() => _saving = true);
    try {
      await ref.read(settingsControllerProvider.notifier).setAppIcon(icon);
    } catch (_) {
      if (mounted) {
        showAppNotice(context, context.l10n.settingsAppIconSwitchFailed);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final surface = ref.watch(appIconServiceProvider).surface;
    if (surface == AppIconSurface.unsupported) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.settingsAppIconTitle),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final icon in AppIconPreference.values)
                ChoiceChip(
                  // Chip avatars receive a selection scrim and checkmark.
                  // Keep the icon preview outside that animated overlay.
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(icon.asset, width: 28, height: 28),
                      const SizedBox(width: 8),
                      Text(icon.localized(context.l10n)),
                    ],
                  ),
                  selected: widget.value == icon,
                  onSelected: _saving ? null : (_) => _select(icon),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(switch (surface) {
            AppIconSurface.launcher => context.l10n.settingsAppIconLauncherHint,
            AppIconSurface.window =>
              defaultTargetPlatform == TargetPlatform.windows
                  ? context.l10n.settingsAppIconWindowsHint
                  : context.l10n.settingsAppIconWindowHint,
            AppIconSurface.dock => context.l10n.settingsAppIconDockHint,
            AppIconSurface.unsupported => '',
          }, style: Theme.of(context).textTheme.bodySmall),
          if (ref.read(settingsControllerProvider.notifier).iconRestoreFailed)
            Text(context.l10n.settingsAppIconRestoreFailed),
        ],
      ),
    );
  }
}
