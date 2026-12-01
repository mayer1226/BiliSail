import '../../features/settings/domain/shortcut_settings.dart';
import '../../core/presentation/keyboard_shortcuts.dart';
import '../../l10n/current_l10n.dart';

String shortcutHint(
  ShortcutSettings settings,
  ShortcutAction action,
  String label,
) {
  final keys = settings.keysFor(action);
  if (!settings.enabled || !settings.isEnabled(action) || keys.isEmpty) {
    return label;
  }
  final l10n = CurrentL10n.value;
  final key = shortcutLabel(
    keys.first,
    useAppleLabels: settings.useAppleDefaults,
  ).replaceAll('Space', l10n.sharedKeySpace).replaceAll('Escape', 'Esc');
  return l10n.sharedShortcutHint(label, key);
}
