import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../domain/responsive_layout_settings.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_dialog.dart';
import 'video_grid_breakpoint_editor.dart';

class ResponsiveLayoutSettingsControls extends StatelessWidget {
  const ResponsiveLayoutSettingsControls({
    super.key,
    required this.settings,
    required this.onVideoGridChanged,
    required this.onNavigationChanged,
    required this.onPlaybackChanged,
  });

  final ResponsiveLayoutSettings settings;
  final Future<void> Function(List<int>?) onVideoGridChanged;
  final Future<void> Function(int, int) onNavigationChanged;
  final Future<void> Function(int) onPlaybackChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final gridWidths = settings.videoGridMinWidths;
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.settingsLayoutGridTitle),
          subtitle: Text(
            gridWidths == null
                ? l10n.settingsLayoutGridDefaultSummary
                : l10n.settingsLayoutGridCustomSummary(
                    gridWidths[0],
                    gridWidths[1],
                    gridWidths[2],
                  ),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showAppDialog<void>(
            context: context,
            builder: (_) => _BreakpointDialog(
              title: l10n.settingsLayoutGridTitle,
              description: l10n.settingsLayoutGridDescription,
              labels: [
                for (var columns = 2; columns <= 12; columns++)
                  l10n.settingsLayoutColumnsFrom(columns),
              ],
              initial:
                  gridWidths ??
                  ResponsiveLayoutSettings.defaultVideoGridMinWidths,
              defaults: ResponsiveLayoutSettings.defaultVideoGridMinWidths,
              useDefaultRules: gridWidths == null,
              grid: true,
              onSave: onVideoGridChanged,
            ),
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.settingsLayoutNavTitle),
          subtitle: Text(
            l10n.settingsLayoutNavSummary(
              settings.navigationBarBreakpoint,
              settings.sidebarExpandedWidth,
            ),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showAppDialog<void>(
            context: context,
            builder: (_) => _BreakpointDialog(
              title: l10n.settingsLayoutNavTitle,
              description: l10n.settingsLayoutNavDescription,
              labels: [
                l10n.settingsLayoutNavLabelBottomToSidebar,
                l10n.settingsLayoutNavLabelSidebarToFull,
              ],
              initial: [
                settings.navigationBarBreakpoint,
                settings.sidebarExpandedWidth,
              ],
              defaults: const [600, 1600],
              minimums: const [320, 600],
              onSave: (values) =>
                  onNavigationChanged(values?[0] ?? 600, values?[1] ?? 1600),
            ),
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.settingsLayoutPlaybackTitle),
          subtitle: Text(
            l10n.settingsLayoutPlaybackSummary(
              settings.playbackSideBySideWidth,
            ),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showAppDialog<void>(
            context: context,
            builder: (_) => _BreakpointDialog(
              title: l10n.settingsLayoutPlaybackTitle,
              description: l10n.settingsLayoutPlaybackDescription,
              labels: [l10n.settingsLayoutPlaybackLabel],
              initial: [settings.playbackSideBySideWidth],
              defaults: const [1000],
              onSave: (values) => onPlaybackChanged(values?.first ?? 1000),
            ),
          ),
        ),
      ],
    );
  }
}

class _BreakpointDialog extends StatefulWidget {
  const _BreakpointDialog({
    required this.title,
    required this.description,
    required this.labels,
    required this.initial,
    required this.defaults,
    required this.onSave,
    this.grid = false,
    this.useDefaultRules = false,
    this.minimums,
  });

  final String title, description;
  final List<String> labels;
  final List<int> initial, defaults;
  final bool grid, useDefaultRules;
  final List<int>? minimums;
  final Future<void> Function(List<int>?) onSave;

  @override
  State<_BreakpointDialog> createState() => _BreakpointDialogState();
}

class _BreakpointDialogState extends State<_BreakpointDialog> {
  final _form = GlobalKey<FormState>();
  late final _controllers = [
    if (!widget.grid)
      for (final value in widget.initial) TextEditingController(text: '$value'),
  ];
  late List<int> _gridValues = [...widget.initial];
  var _gridResetRevision = 0;
  late bool _useDefaultRules = widget.useDefaultRules;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!(_form.currentState?.validate() ?? false)) return;
    final values = widget.grid
        ? _gridValues
        : [for (final controller in _controllers) int.parse(controller.text)];
    if (widget.grid && !ResponsiveLayoutSettings.validVideoGridWidths(values)) {
      setState(() => _error = context.l10n.settingsLayoutGridOrderError);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(widget.grid && _useDefaultRules ? null : values);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) setState(() => _error = context.l10n.settingsSaveFailed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: Text(widget.title),
      scrollable: true,
      content: SizedBox(
        width: widget.grid ? 560 : 420,
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.description),
              const SizedBox(height: 16),
              if (widget.grid)
                IgnorePointer(
                  ignoring: _saving,
                  child: ExcludeFocus(
                    excluding: _saving,
                    child: VideoGridBreakpointEditor(
                      key: ValueKey(_gridResetRevision),
                      values: _gridValues,
                      onChanged: (values) => setState(() {
                        _gridValues = values;
                        _useDefaultRules = false;
                        _error = null;
                      }),
                    ),
                  ),
                ),
              for (var i = 0; i < _controllers.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextFormField(
                    key: ValueKey('layout-breakpoint-$i'),
                    controller: _controllers[i],
                    enabled: !_saving,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: widget.labels[i],
                      suffixText: context.l10n.settingsLayoutUnit,
                      helperText: context.l10n.settingsLayoutRange(
                        widget.minimums?[i] ?? 600,
                        6000,
                      ),
                    ),
                    onChanged: (_) => setState(() {
                      _useDefaultRules = false;
                      _error = null;
                    }),
                    validator: (text) {
                      final value = int.tryParse(text ?? '');
                      final minimum = widget.minimums?[i] ?? 600;
                      const maximum = 6000;
                      return value == null || value < minimum || value > maximum
                          ? context.l10n.settingsLayoutEnterInteger(
                              minimum,
                              maximum,
                            )
                          : null;
                    },
                  ),
                ),
              if (_error case final error?)
                Text(
                  error,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving
              ? null
              : () => setState(() {
                  _form.currentState?.reset();
                  _gridValues = [...widget.defaults];
                  _gridResetRevision++;
                  for (var i = 0; i < _controllers.length; i++) {
                    _controllers[i].text = '${widget.defaults[i]}';
                  }
                  _useDefaultRules = true;
                  _error = null;
                }),
          child: Text(context.l10n.settingsActionRestoreDefault),
        ),
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: Text(context.l10n.actionCancel),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(
            _saving
                ? context.l10n.settingsSaving
                : context.l10n.settingsActionSave,
          ),
        ),
      ],
    ),
  );
}
