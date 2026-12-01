import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_notice.dart';
import '../../settings/application/settings_controller.dart';
import '../../settings/domain/app_settings.dart';
import '../application/content_translation_providers.dart';

/// Chooses the translation service and manages its API key. The key lives in
/// the system credential store and is never shown again after saving.
class TranslationProviderSettings extends ConsumerStatefulWidget {
  const TranslationProviderSettings({super.key, required this.provider});

  final TranslationProvider provider;

  @override
  ConsumerState<TranslationProviderSettings> createState() =>
      _TranslationProviderSettingsState();
}

class _TranslationProviderSettingsState
    extends ConsumerState<TranslationProviderSettings> {
  final _controller = TextEditingController();
  bool _hasKey = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _refreshKey();
  }

  @override
  void didUpdateWidget(TranslationProviderSettings oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.provider != widget.provider) {
      _controller.clear();
      _refreshKey();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _needsKey => widget.provider != TranslationProvider.googleFree;

  Future<void> _refreshKey() async {
    final provider = widget.provider;
    var has = false;
    if (provider != TranslationProvider.googleFree) {
      try {
        has =
            (await ref.read(translationKeyStoreProvider(provider)).read())
                ?.isNotEmpty ??
            false;
      } on Object {
        has = false;
      }
    }
    if (mounted && provider == widget.provider) setState(() => _hasKey = has);
  }

  Future<void> _select(TranslationProvider value) async {
    try {
      await ref
          .read(settingsControllerProvider.notifier)
          .setTranslationProvider(value);
    } on Object {
      if (mounted) showAppNotice(context, context.l10n.settingsSaveFailed);
    }
  }

  Future<void> _save() async {
    final key = _controller.text.trim();
    if (key.isEmpty || _busy) return;
    setState(() => _busy = true);
    try {
      await ref.read(translationKeyStoreProvider(widget.provider)).write(key);
      // The running service reads the key per request; rebuild it to be safe.
      ref.invalidate(contentTranslationServiceProvider);
      _controller.clear();
      if (mounted) showAppNotice(context, context.l10n.translateKeySaved);
    } on Object {
      if (mounted) showAppNotice(context, context.l10n.translateKeySaveFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    await _refreshKey();
  }

  Future<void> _remove() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await ref.read(translationKeyStoreProvider(widget.provider)).delete();
      ref.invalidate(contentTranslationServiceProvider);
      if (mounted) showAppNotice(context, context.l10n.translateKeyRemoved);
    } on Object {
      if (mounted) showAppNotice(context, context.l10n.translateKeySaveFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    await _refreshKey();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = {
      TranslationProvider.googleFree: l10n.translateProviderGoogleFree,
      TranslationProvider.googleCloud: l10n.translateProviderGoogleCloud,
      TranslationProvider.deepl: l10n.translateProviderDeepl,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.translateProviderTitle),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in labels.entries)
                ChoiceChip(
                  label: Text(entry.value),
                  selected: widget.provider == entry.key,
                  onSelected: (_) => _select(entry.key),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l10n.translateProviderHint,
            style: const TextStyle(fontSize: 12),
          ),
          if (_needsKey) ...[
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              obscureText: true,
              enableSuggestions: false,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: l10n.translateKeyLabel,
                helperText: _hasKey
                    ? l10n.translateKeyStored
                    : l10n.translateKeyMissing,
                helperMaxLines: 2,
              ),
              onSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                FilledButton(
                  onPressed: _busy ? null : _save,
                  child: Text(l10n.translateKeySave),
                ),
                if (_hasKey)
                  TextButton(
                    onPressed: _busy ? null : _remove,
                    child: Text(l10n.translateKeyRemove),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
