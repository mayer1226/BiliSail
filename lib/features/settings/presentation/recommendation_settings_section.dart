import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../domain/recommendation_settings.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_dialog.dart';
import '../../../shared/ui/app_notice.dart';

final class RecommendationSettingsSection extends StatefulWidget {
  const RecommendationSettingsSection({
    super.key,
    required this.settings,
    required this.defaultSettings,
    required this.save,
  });

  final RecommendationSettings settings;
  final RecommendationSettings defaultSettings;
  final Future<void> Function(
    RecommendationSettings Function(RecommendationSettings) change,
  )
  save;

  @override
  State<RecommendationSettingsSection> createState() =>
      _RecommendationSettingsSectionState();
}

final class _RecommendationSettingsSectionState
    extends State<RecommendationSettingsSection> {
  Future<void> _save(
    RecommendationSettings Function(RecommendationSettings) change,
  ) async {
    try {
      await widget.save(change);
    } catch (_) {
      if (mounted) showAppNotice(context, context.l10n.settingsSaveFailed);
    }
  }

  Widget _toggle(
    String title,
    String subtitle,
    bool value,
    RecommendationSettings Function(RecommendationSettings, bool) change, {
    bool enabled = true,
  }) => SwitchListTile.adaptive(
    contentPadding: EdgeInsets.zero,
    title: Text(title),
    subtitle: Text(subtitle),
    value: value,
    onChanged: enabled
        ? (value) => _save((current) => change(current, value))
        : null,
  );

  Widget _threshold(
    String name,
    String title,
    int value,
    List<int> values,
    String suffix,
    int maximum,
    RecommendationSettings Function(RecommendationSettings, int) change,
  ) => Padding(
    key: ValueKey('recommendation-$name'),
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final threshold in {...values, value}.toList()..sort())
              ChoiceChip(
                label: Text(
                  threshold == 0
                      ? context.l10n.settingsRecommendUnlimited
                      : '$threshold$suffix',
                ),
                selected: value == threshold,
                onSelected: (_) =>
                    _save((current) => change(current, threshold)),
              ),
            ActionChip(
              label: Text(context.l10n.settingsRecommendCustom),
              onPressed: () async {
                final result = await showAppDialog<int>(
                  context: context,
                  builder: (_) => _NumberDialog(
                    title: title,
                    value: value,
                    suffix: suffix,
                    maximum: maximum,
                  ),
                );
                if (mounted && result != null) {
                  await _save((current) => change(current, result));
                }
              },
            ),
          ],
        ),
      ],
    ),
  );

  Future<void> _editKeywords(bool category) async {
    final words = category
        ? widget.settings.categoryKeywords
        : widget.settings.titleKeywords;
    final result = await showAppDialog<List<String>>(
      context: context,
      builder: (_) => _KeywordDialog(category: category, words: words),
    );
    if (!mounted || result == null) return;
    await _save(
      (current) => category
          ? current.copyWith(categoryKeywords: result)
          : current.copyWith(titleKeywords: result),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.settings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(context.l10n.settingsRecommendSource),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final source in RecommendationSource.values)
              ChoiceChip(
                label: Text(switch (source) {
                  RecommendationSource.web =>
                    context.l10n.settingsRecommendSourceWeb,
                  RecommendationSource.app =>
                    context.l10n.settingsRecommendSourceApp,
                  RecommendationSource.desktop =>
                    context.l10n.settingsRecommendSourceDesktop,
                }),
                selected: s.source == source,
                onSelected: (_) =>
                    _save((current) => current.copyWith(source: source)),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(context.l10n.settingsRecommendFeaturedSource),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final source in FeaturedSource.values)
              ChoiceChip(
                label: Text(switch (source) {
                  FeaturedSource.automatic =>
                    context.l10n.settingsRecommendFeaturedAuto,
                  FeaturedSource.desktop =>
                    context.l10n.settingsRecommendFeaturedDesktop,
                  FeaturedSource.mobile =>
                    context.l10n.settingsRecommendFeaturedMobile,
                }),
                selected: s.featuredSource == source,
                onSelected: (_) => _save(
                  (current) => current.copyWith(featuredSource: source),
                ),
              ),
          ],
        ),
        _toggle(
          context.l10n.settingsRecommendStoryTitle,
          context.l10n.settingsRecommendStoryDescription,
          s.openStoryCardsInFeed,
          (current, value) => current.copyWith(openStoryCardsInFeed: value),
        ),
        _toggle(
          context.l10n.settingsRecommendReportTitle,
          context.l10n.settingsRecommendReportDescription,
          s.reportInteractions,
          (current, value) => current.copyWith(reportInteractions: value),
        ),
        _toggle(
          context.l10n.settingsRecommendKeepTitle,
          context.l10n.settingsRecommendKeepDescription,
          s.keepPrevious,
          (current, value) => current.copyWith(keepPrevious: value),
        ),
        _toggle(
          context.l10n.settingsRecommendMarkerTitle,
          context.l10n.settingsRecommendMarkerDescription,
          s.showPreviousMarker,
          (current, value) => current.copyWith(showPreviousMarker: value),
          enabled: s.keepPrevious,
        ),
        const Divider(),
        _threshold(
          'like-ratio',
          context.l10n.settingsRecommendLikeRatio,
          s.minimumLikeRatio,
          RecommendationSettings.likeRatios,
          '%',
          RecommendationSettings.maximumLikeRatio,
          (current, value) => current.copyWith(minimumLikeRatio: value),
        ),
        Text(
          context.l10n.settingsRecommendLikeRatioHint,
          style: const TextStyle(fontSize: 12),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(context.l10n.settingsRecommendTitleKeywords),
          subtitle: Text(
            s.titleKeywords.isEmpty
                ? context.l10n.settingsRecommendNotSet
                : s.titleKeywords.join(context.l10n.settingsListSeparator),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _editKeywords(false),
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(context.l10n.settingsRecommendCategoryKeywords),
          subtitle: Text(
            s.categoryKeywords.isEmpty
                ? context.l10n.settingsRecommendCategoryKeywordsEmpty
                : s.categoryKeywords.join(context.l10n.settingsListSeparator),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _editKeywords(true),
        ),
        _threshold(
          'duration',
          context.l10n.settingsRecommendMinDuration,
          s.minimumDurationSeconds,
          RecommendationSettings.durations,
          context.l10n.settingsSecondsSuffix,
          RecommendationSettings.maximumDurationSeconds,
          (current, value) => current.copyWith(minimumDurationSeconds: value),
        ),
        Text(
          context.l10n.settingsRecommendDurationHint,
          style: const TextStyle(fontSize: 12),
        ),
        _threshold(
          'play-count',
          context.l10n.settingsRecommendMinPlays,
          s.minimumPlayCount,
          RecommendationSettings.playCounts,
          '',
          RecommendationSettings.maximumPlayCount,
          (current, value) => current.copyWith(minimumPlayCount: value),
        ),
        _toggle(
          context.l10n.settingsRecommendFollowedExempt,
          context.l10n.settingsRecommendFollowedExemptDescription,
          s.exemptFollowed,
          (current, value) => current.copyWith(exemptFollowed: value),
        ),
        _toggle(
          context.l10n.settingsRecommendFilterRelated,
          context.l10n.settingsRecommendFilterRelatedDescription,
          s.filterRelated,
          (current, value) => current.copyWith(filterRelated: value),
        ),
        Text(
          context.l10n.settingsRecommendFilterHint,
          style: const TextStyle(fontSize: 12),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => _save((_) => widget.defaultSettings),
            child: Text(context.l10n.settingsRecommendRestoreDefaults),
          ),
        ),
      ],
    );
  }
}

final class _NumberDialog extends StatefulWidget {
  const _NumberDialog({
    required this.title,
    required this.value,
    required this.suffix,
    required this.maximum,
  });
  final String title, suffix;
  final int value, maximum;
  @override
  State<_NumberDialog> createState() => _NumberDialogState();
}

final class _NumberDialogState extends State<_NumberDialog> {
  final _form = GlobalKey<FormState>();
  late final _controller = TextEditingController(text: '${widget.value}');
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.settingsRecommendCustomTitle(widget.title)),
    content: SizedBox(
      width: 360,
      child: Form(
        key: _form,
        child: TextFormField(
          key: const ValueKey('recommendation-custom-threshold'),
          controller: _controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          maxLength: widget.maximum.toString().length,
          decoration: InputDecoration(
            suffixText: widget.suffix,
            helperText: context.l10n.settingsRecommendCustomHelper(
              widget.maximum,
            ),
          ),
          validator: (text) {
            final value = int.tryParse(text ?? '');
            return value == null || value < 0 || value > widget.maximum
                ? context.l10n.settingsRecommendCustomInvalid(widget.maximum)
                : null;
          },
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.actionCancel),
      ),
      FilledButton(
        onPressed: () {
          final value = int.tryParse(_controller.text);
          if (_form.currentState?.validate() == true && value != null) {
            Navigator.of(context).pop(value);
          }
        },
        child: Text(context.l10n.settingsActionSave),
      ),
    ],
  );
}

final class _KeywordDialog extends StatefulWidget {
  const _KeywordDialog({required this.category, required this.words});
  final bool category;
  final List<String> words;
  @override
  State<_KeywordDialog> createState() => _KeywordDialogState();
}

final class _KeywordDialogState extends State<_KeywordDialog> {
  final _form = GlobalKey<FormState>();
  late final _controller = TextEditingController(text: widget.words.join('\n'));
  List<String> _words(String text) => text
      .split('\n')
      .map((word) => word.trim())
      .where((word) => word.isNotEmpty)
      .toSet()
      .toList();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(
      widget.category
          ? context.l10n.settingsRecommendCategoryKeywords
          : context.l10n.settingsRecommendTitleKeywords,
    ),
    content: SizedBox(
      width: 440,
      child: Form(
        key: _form,
        child: TextFormField(
          key: const ValueKey('recommendation-keywords'),
          controller: _controller,
          autofocus: true,
          minLines: 4,
          maxLines: 8,
          maxLength:
              RecommendationSettings.maximumKeywords *
              (RecommendationSettings.maximumKeywordLength + 1),
          decoration: InputDecoration(
            helperText: context.l10n.settingsRecommendKeywordsHelper,
            helperMaxLines: 3,
          ),
          validator: (text) {
            final words = _words(text ?? '');
            if (words.length > RecommendationSettings.maximumKeywords) {
              return context.l10n.settingsRecommendKeywordsTooMany;
            }
            if (words.any(
              (word) =>
                  word.length > RecommendationSettings.maximumKeywordLength,
            )) {
              return context.l10n.settingsRecommendKeywordTooLong;
            }
            return null;
          },
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.actionCancel),
      ),
      FilledButton(
        onPressed: () {
          if (_form.currentState?.validate() == true) {
            Navigator.of(context).pop(_words(_controller.text));
          }
        },
        child: Text(context.l10n.settingsActionSave),
      ),
    ],
  );
}
