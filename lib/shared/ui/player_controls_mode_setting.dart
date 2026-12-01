import 'package:material_ui/material_ui.dart';

import '../../features/settings/domain/app_settings.dart';
import '../../l10n/l10n.dart';

class PlayerControlsModeSetting extends StatelessWidget {
  const PlayerControlsModeSetting({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final PlayerControlsMode value;
  final ValueChanged<PlayerControlsMode> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.sharedControlsModeTitle),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final mode in PlayerControlsMode.values)
              ChoiceChip(
                label: Text(
                  mode == PlayerControlsMode.click
                      ? context.l10n.sharedControlsModeClick
                      : context.l10n.sharedControlsModeDynamic,
                ),
                selected: value == mode,
                onSelected: (_) => onChanged(mode),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          value == PlayerControlsMode.click
              ? context.l10n.sharedControlsModeClickHint
              : context.l10n.sharedControlsModeDynamicHint,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    ),
  );
}
