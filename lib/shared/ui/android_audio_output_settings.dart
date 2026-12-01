import 'package:bili_player/android_audio_output.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/current_l10n.dart';
import '../../l10n/l10n.dart';

extension AndroidAudioOutputDescriptions on AndroidAudioOutput {
  String get driverHint => driverHintOf(CurrentL10n.value);

  String get modeHint => modeHintOf(CurrentL10n.value);

  String driverHintOf(AppLocalizations l10n) => switch (driver) {
    AndroidAudioDriver.auto => l10n.sharedAudioDriverAutoHint,
    AndroidAudioDriver.opensles => l10n.sharedAudioDriverOpenSlHint,
    AndroidAudioDriver.aaudio => l10n.sharedAudioDriverAAudioHint,
    AndroidAudioDriver.audiotrack => l10n.sharedAudioDriverAudioTrackHint,
  };

  String modeHintOf(AppLocalizations l10n) => driver.mayUseOpenSl
      ? switch (mode) {
          OpenSlPerformanceMode.latency => l10n.sharedAudioModeLatencyHint,
          OpenSlPerformanceMode.none => l10n.sharedAudioModeNoneHint,
          OpenSlPerformanceMode.latencyEffects =>
            l10n.sharedAudioModeLatencyEffectsHint,
          OpenSlPerformanceMode.powerSaving =>
            l10n.sharedAudioModePowerSavingHint,
        }
      : l10n.sharedAudioModeOpenSlOnlyHint;
}

class AndroidAudioOutputSettings extends StatelessWidget {
  const AndroidAudioOutputSettings({
    super.key,
    required this.value,
    required this.onDriver,
    required this.onMode,
  });

  final AndroidAudioOutput value;
  final ValueChanged<AndroidAudioDriver> onDriver;
  final ValueChanged<OpenSlPerformanceMode> onMode;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _choice(
        context.l10n.sharedAudioOutputTitle,
        value.driver,
        AndroidAudioDriver.values,
        (d) => d.label,
        value.driverHintOf(context.l10n),
        onDriver,
      ),
      _choice(
        context.l10n.sharedAudioOpenSlModeTitle,
        value.mode,
        OpenSlPerformanceMode.values,
        (m) => m.label,
        value.modeHintOf(context.l10n),
        value.driver.mayUseOpenSl ? onMode : null,
      ),
    ],
  );

  Widget _choice<T>(
    String title,
    T value,
    List<T> values,
    String Function(T) label,
    String hint,
    ValueChanged<T>? change,
  ) => ListTile(
    title: Text(title),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButton<T>(
          isExpanded: true,
          value: value,
          items: [
            for (final item in values)
              DropdownMenuItem(value: item, child: Text(label(item))),
          ],
          onChanged: change == null
              ? null
              : (item) {
                  if (item != null) change(item);
                },
        ),
        Text(hint),
      ],
    ),
  );
}
