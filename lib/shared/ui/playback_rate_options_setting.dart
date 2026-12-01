import 'package:material_ui/material_ui.dart';

import '../../domain/playback_rates.dart';
import '../../l10n/l10n.dart';
import 'app_dialog.dart';

class PlaybackRateOptionsSetting extends StatefulWidget {
  const PlaybackRateOptionsSetting({
    super.key,
    required this.rates,
    required this.onChanged,
  });

  final List<double> rates;
  final Future<void> Function(List<double>) onChanged;

  @override
  State<PlaybackRateOptionsSetting> createState() =>
      _PlaybackRateOptionsSettingState();
}

class _PlaybackRateOptionsSettingState
    extends State<PlaybackRateOptionsSetting> {
  bool _saving = false;
  String? _error;

  Future<void> _save(List<double> rates) async {
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onChanged(rates);
    } catch (_) {
      if (mounted) setState(() => _error = context.l10n.settingsSaveFailed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _add() async {
    final rate = await showAppDialog<double>(
      context: context,
      builder: (_) => _AddPlaybackRateDialog(rates: widget.rates),
    );
    if (!mounted || rate == null || _saving) return;
    if (widget.rates.contains(rate) ||
        widget.rates.length >= PlaybackRates.maxOptions) {
      return;
    }
    await _save([...widget.rates, rate]);
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.sharedRateOptionsTitle(
            widget.rates.length,
            PlaybackRates.maxOptions,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final rate in widget.rates)
              InputChip(
                label: Text('${rate}x'),
                avatar: PlaybackRates.requiredValues.contains(rate)
                    ? const Icon(Icons.lock_outline, size: 16)
                    : null,
                deleteButtonTooltipMessage: context.l10n.sharedRateDelete(
                  '${rate}x',
                ),
                onDeleted:
                    _saving || PlaybackRates.requiredValues.contains(rate)
                    ? null
                    : () => _save([
                        for (final value in widget.rates)
                          if (value != rate) value,
                      ]),
              ),
            OutlinedButton.icon(
              onPressed:
                  _saving || widget.rates.length >= PlaybackRates.maxOptions
                  ? null
                  : _add,
              icon: const Icon(Icons.add, size: 18),
              label: Text(context.l10n.sharedRateAdd),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          context.l10n.sharedRateOptionsHint,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (_error case final error?)
          Text(
            error,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
    ),
  );
}

class _AddPlaybackRateDialog extends StatefulWidget {
  const _AddPlaybackRateDialog({required this.rates});
  final List<double> rates;

  @override
  State<_AddPlaybackRateDialog> createState() => _AddPlaybackRateDialogState();
}

class _AddPlaybackRateDialogState extends State<_AddPlaybackRateDialog> {
  final _form = GlobalKey<FormState>();
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  String? _validate(String? text) {
    final value = text?.trim() ?? '';
    final rate = double.tryParse(value);
    if (!RegExp(r'^\d+(?:\.\d{1,2})?$').hasMatch(value) ||
        rate == null ||
        !PlaybackRates.isValid(rate)) {
      return context.l10n.sharedRateInvalid;
    }
    if (widget.rates.contains(rate)) return context.l10n.sharedRateExists;
    return null;
  }

  void _submit() {
    if (_form.currentState?.validate() == true) {
      Navigator.of(context).pop(double.parse(_input.text.trim()));
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.sharedRateAdd),
    content: SingleChildScrollView(
      child: Form(
        key: _form,
        child: TextFormField(
          controller: _input,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: context.l10n.sharedRateFieldLabel,
            hintText: context.l10n.sharedRateFieldHint,
            suffixText: 'x',
            helperText: context.l10n.sharedRateFieldHelper,
            errorMaxLines: 2,
          ),
          validator: _validate,
          onFieldSubmitted: (_) => _submit(),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.actionCancel),
      ),
      FilledButton(onPressed: _submit, child: Text(context.l10n.sharedAdd)),
    ],
  );
}
