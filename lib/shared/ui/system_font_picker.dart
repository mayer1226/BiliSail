import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_dialog.dart';
import '../../features/settings/application/system_fonts_controller.dart';
import '../../l10n/l10n.dart';

final class SystemFontPicker extends ConsumerWidget {
  const SystemFontPicker({
    super.key,
    required this.family,
    required this.onSelected,
  });
  final String? family;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(systemFontCatalogProvider).supported) {
      return Text(context.l10n.sharedFontListUnsupported);
    }
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        family == null
            ? context.l10n.sharedFontPick
            : context.l10n.sharedSystemFontNamed(family!),
      ),
      subtitle: Text(context.l10n.sharedFontPickSubtitle),
      trailing: const Icon(Icons.font_download_outlined),
      onTap: () async {
        final selected = await showAppDialog<String>(
          context: context,
          builder: (_) => _SystemFontDialog(selected: family),
        );
        if (context.mounted && selected != null) onSelected(selected);
      },
    );
  }
}

final class _SystemFontDialog extends ConsumerStatefulWidget {
  const _SystemFontDialog({required this.selected});
  final String? selected;
  @override
  ConsumerState<_SystemFontDialog> createState() => _SystemFontDialogState();
}

final class _SystemFontDialogState extends ConsumerState<_SystemFontDialog> {
  String _query = '';

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.sharedFontPick),
    content: SizedBox(
      width: 520,
      height: 440,
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: context.l10n.sharedFontSearch,
              prefixIcon: const Icon(Icons.search),
            ),
            onChanged: (value) => setState(() => _query = value.toLowerCase()),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ref
                .watch(systemFontFamiliesProvider)
                .when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (_, _) =>
                      Center(child: Text(context.l10n.sharedFontReadFailed)),
                  data: (families) {
                    final matches = families
                        .where(
                          (name) => name.toLowerCase().contains(_query.trim()),
                        )
                        .toList();
                    return Column(
                      children: [
                        if (widget.selected != null &&
                            !families.contains(widget.selected))
                          Text(context.l10n.sharedFontSelectedUnavailable),
                        Expanded(
                          child: matches.isEmpty
                              ? Center(
                                  child: Text(context.l10n.sharedFontNoMatch),
                                )
                              : ListView.builder(
                                  itemCount: matches.length,
                                  itemBuilder: (context, index) {
                                    final family = matches[index];
                                    return ListTile(
                                      title: Text(family),
                                      subtitle: Text(
                                        '哔帆 BiliSail · Aa 0123456789',
                                        style: TextStyle(fontFamily: family),
                                      ),
                                      trailing: family == widget.selected
                                          ? const Icon(Icons.check)
                                          : null,
                                      onTap: () =>
                                          Navigator.pop(context, family),
                                    );
                                  },
                                ),
                        ),
                      ],
                    );
                  },
                ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => ref.invalidate(systemFontFamiliesProvider),
        child: Text(context.l10n.sharedFontRefreshList),
      ),
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.l10n.actionCancel),
      ),
    ],
  );
}
