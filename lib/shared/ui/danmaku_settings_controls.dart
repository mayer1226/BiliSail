import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import 'system_font_picker.dart';

import '../../features/settings/domain/app_settings.dart';

/// Shared editor for global settings and the in-player dialog.
final class DanmakuSettingsControls extends StatefulWidget {
  const DanmakuSettingsControls({
    super.key,
    required this.settings,
    required this.save,
  });
  final AppSettings settings;
  final Future<void> Function(AppSettings Function(AppSettings)) save;
  @override
  State<DanmakuSettingsControls> createState() =>
      _DanmakuSettingsControlsState();
}

final class _DanmakuSettingsControlsState
    extends State<DanmakuSettingsControls> {
  final _word = TextEditingController();
  late final _offset = TextEditingController(
    text: _seconds(widget.settings.danmakuOffset),
  );
  final _offsetFocus = FocusNode();
  String? _error;

  static String _seconds(Duration value) =>
      (value.inMilliseconds / 1000).toString();
  @override
  void didUpdateWidget(covariant DanmakuSettingsControls oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_offsetFocus.hasFocus) {
      _offset.text = _seconds(widget.settings.danmakuOffset);
    }
  }

  @override
  void dispose() {
    _word.dispose();
    _offset.dispose();
    _offsetFocus.dispose();
    super.dispose();
  }

  Future<void> _save(AppSettings Function(AppSettings) change) async {
    try {
      await widget.save(change);
      if (mounted) setState(() => _error = null);
    } catch (_) {
      if (mounted) setState(() => _error = context.l10n.settingsSaveFailed);
    }
  }

  Widget _toggle(
    String title,
    bool value,
    AppSettings Function(AppSettings, bool) change,
  ) => SwitchListTile.adaptive(
    contentPadding: EdgeInsets.zero,
    title: Text(title),
    value: value,
    onChanged: (v) => _save((s) => change(s, v)),
  );

  Widget _slider(
    String title,
    String key,
    double value,
    double min,
    double max,
    AppSettings Function(AppSettings, double) change, {
    int? divisions,
    String suffix = '',
  }) => _DanmakuSlider(
    key: ValueKey(key),
    title: title,
    value: value,
    min: min,
    max: max,
    divisions: divisions,
    suffix: suffix,
    save: (v) => _save((s) => change(s, v)),
  );

  Widget _choice<T>(
    String title,
    String key,
    T value,
    Map<T, String> choices,
    AppSettings Function(AppSettings, T) change,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title),
      DropdownButton<T>(
        key: ValueKey(key),
        isExpanded: true,
        value: value,
        items: [
          for (final e in choices.entries)
            DropdownMenuItem(value: e.key, child: Text(e.value)),
        ],
        onChanged: (v) {
          if (v != null) _save((s) => change(s, v));
        },
      ),
    ],
  );

  Future<void> _setOffset() async {
    final seconds = double.tryParse(_offset.text.trim());
    if (seconds == null || !seconds.isFinite || seconds < -60 || seconds > 60) {
      setState(() => _error = context.l10n.sharedDanmakuOffsetRange);
      return;
    }
    _offsetFocus.unfocus();
    await _save(
      (s) => s.copyWith(
        danmakuOffset: Duration(milliseconds: (seconds * 1000).round()),
      ),
    );
    if (mounted) _offset.text = _seconds(widget.settings.danmakuOffset);
  }

  Future<void> _adjustOffset(Duration delta, {bool reset = false}) async {
    _offsetFocus.unfocus();
    await _save(
      (s) => s.copyWith(
        danmakuOffset: reset ? Duration.zero : s.danmakuOffset + delta,
      ),
    );
    if (mounted) _offset.text = _seconds(widget.settings.danmakuOffset);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.settings;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _toggle(
          l10n.sharedDanmakuShow,
          s.danmakuEnabled,
          (s, v) => s.copyWith(danmakuEnabled: v),
        ),
        _toggle(
          l10n.sharedDanmakuHideScrolling,
          !s.danmakuScrollEnabled,
          (s, v) => s.copyWith(danmakuScrollEnabled: !v),
        ),
        _slider(
          l10n.sharedDanmakuArea,
          'danmaku-area',
          s.danmakuArea,
          .25,
          1,
          (s, v) => s.copyWith(danmakuArea: v),
        ),
        Text(l10n.sharedDanmakuAreaHint),
        _slider(
          l10n.sharedDanmakuFontScale,
          'danmaku-font-scale',
          s.danmakuFontScale,
          .2,
          1.5,
          (s, v) => s.copyWith(danmakuFontScale: v),
          suffix: '×',
        ),
        _slider(
          l10n.sharedDanmakuSpeed,
          'danmaku-speed',
          s.danmakuSpeed,
          .5,
          2,
          (s, v) => s.copyWith(danmakuSpeed: v),
          suffix: '×',
        ),
        _slider(
          l10n.sharedDanmakuLineSpacing,
          'danmaku-line-spacing',
          s.danmakuLineSpacing,
          0,
          100,
          (s, v) => s.copyWith(danmakuLineSpacing: v),
          divisions: 100,
          suffix: ' px',
        ),
        Text(l10n.sharedDanmakuLineSpacingHint),
        _slider(
          l10n.sharedDanmakuOpacity,
          'danmaku-opacity',
          s.danmakuOpacity,
          .2,
          1,
          (s, v) => s.copyWith(danmakuOpacity: v),
        ),
        _slider(
          l10n.sharedDanmakuTopMargin,
          'danmaku-top-margin',
          s.danmakuTopMargin,
          0,
          200,
          (s, v) => s.copyWith(danmakuTopMargin: v),
          divisions: 50,
          suffix: ' px',
        ),
        _slider(
          l10n.sharedDanmakuMaxOnScreen,
          'danmaku-on-screen',
          s.danmakuMaxOnScreen.toDouble(),
          0,
          120,
          (s, v) => s.copyWith(danmakuMaxOnScreen: v.round()),
          divisions: 120,
          suffix: l10n.sharedDanmakuUnitItems,
        ),
        Text(l10n.sharedDanmakuMaxOnScreenHint),
        _slider(
          l10n.sharedDanmakuMaxPerSecond,
          'danmaku-density',
          s.danmakuMaxPerSecond.toDouble(),
          0,
          100,
          (s, v) => s.copyWith(danmakuMaxPerSecond: v.round()),
          divisions: 100,
          suffix: l10n.sharedDanmakuUnitItems,
        ),
        _choice(l10n.sharedDanmakuFont, 'danmaku-font', s.danmakuFont, {
          DanmakuFontPreference.system: l10n.fontSystemDefault,
          DanmakuFontPreference.harmonyOsSans: 'HarmonyOS Sans',
          DanmakuFontPreference.douyinSans: l10n.fontDouyinSans,
          if (s.danmakuFont == DanmakuFontPreference.installed)
            DanmakuFontPreference.installed: l10n.sharedSystemFontNamed(
              s.danmakuSystemFontFamily,
            ),
        }, (s, v) => s.copyWith(danmakuFont: v)),
        SystemFontPicker(
          family: s.danmakuFont == DanmakuFontPreference.installed
              ? s.danmakuSystemFontFamily
              : null,
          onSelected: (family) => _save(
            (s) => s.copyWith(
              danmakuFont: DanmakuFontPreference.installed,
              danmakuSystemFontFamily: family,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(l10n.sharedDanmakuOffsetSeconds),
        Text(
          l10n.sharedDanmakuOffsetHint,
          style: const TextStyle(fontSize: 12),
        ),
        const SizedBox(height: 6),
        TextField(
          key: const ValueKey('danmaku-offset'),
          controller: _offset,
          focusNode: _offsetFocus,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          onSubmitted: (_) => _setOffset(),
          decoration: InputDecoration(
            isDense: true,
            suffixText: l10n.sharedUnitSeconds,
            suffixIcon: IconButton(
              tooltip: l10n.sharedDanmakuApplyOffset,
              onPressed: _setOffset,
              icon: const Icon(Icons.check),
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          children: [
            TextButton(
              onPressed: () => _adjustOffset(const Duration(seconds: -1)),
              child: Text(l10n.sharedDanmakuOffsetMinusOne),
            ),
            TextButton(
              onPressed: () => _adjustOffset(const Duration(seconds: 1)),
              child: Text(l10n.sharedDanmakuOffsetPlusOne),
            ),
            TextButton(
              onPressed: () => _adjustOffset(Duration.zero, reset: true),
              child: Text(l10n.sharedDanmakuOffsetReset),
            ),
          ],
        ),
        _toggle(
          l10n.sharedDanmakuBold,
          s.danmakuBold,
          (s, v) => s.copyWith(danmakuBold: v),
        ),
        _choice(l10n.sharedDanmakuStyle, 'danmaku-style', s.danmakuStyle, {
          DanmakuStylePreference.shadow: l10n.sharedDanmakuStyleShadow,
          DanmakuStylePreference.stroke: l10n.sharedDanmakuStyleStroke,
          DanmakuStylePreference.plain: l10n.sharedDanmakuStylePlain,
        }, (s, v) => s.copyWith(danmakuStyle: v)),
        _toggle(
          l10n.sharedDanmakuMergeDuplicates,
          s.danmakuMergeDuplicates,
          (s, v) => s.copyWith(danmakuMergeDuplicates: v),
        ),
        _slider(
          l10n.sharedDanmakuBlockLevel,
          'danmaku-weight',
          s.danmakuMinimumWeight.toDouble(),
          0,
          10,
          (s, v) => s.copyWith(danmakuMinimumWeight: v.round()),
          divisions: 10,
          suffix: l10n.sharedDanmakuUnitLevel,
        ),
        _toggle(
          l10n.sharedDanmakuShowVipColor,
          s.danmakuShowVip,
          (s, v) => s.copyWith(danmakuShowVip: v),
        ),
        _toggle(
          l10n.sharedDanmakuBlockColored,
          s.danmakuBlockColored,
          (s, v) => s.copyWith(danmakuBlockColored: v),
        ),
        _toggle(
          l10n.sharedDanmakuTop,
          s.danmakuTopEnabled,
          (s, v) => s.copyWith(danmakuTopEnabled: v),
        ),
        _toggle(
          l10n.sharedDanmakuBottom,
          s.danmakuBottomEnabled,
          (s, v) => s.copyWith(danmakuBottomEnabled: v),
        ),
        Text(l10n.sharedDanmakuKeywordBlockTitle),
        TextField(
          key: const ValueKey('danmaku-blocked-word'),
          controller: _word,
          maxLength: 100,
          decoration: InputDecoration(
            hintText: l10n.sharedDanmakuKeywordBlockHint,
          ),
        ),
        TextButton.icon(
          icon: const Icon(Icons.add),
          label: Text(l10n.sharedDanmakuAddKeyword),
          onPressed: () async {
            final word = _word.text.trim();
            if (word.isEmpty) return;
            await _save(
              (s) => s.copyWith(
                danmakuBlockedWords: [...s.danmakuBlockedWords, word],
              ),
            );
            if (mounted && _error == null) _word.clear();
          },
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final word in s.danmakuBlockedWords)
              InputChip(
                label: Text(word),
                onDeleted: () => _save(
                  (s) => s.copyWith(
                    danmakuBlockedWords: s.danmakuBlockedWords
                        .where((v) => v != word)
                        .toList(),
                  ),
                ),
              ),
          ],
        ),
        if (_error != null)
          Text(
            _error ?? '',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
    );
  }
}

final class _DanmakuSlider extends StatefulWidget {
  const _DanmakuSlider({
    super.key,
    required this.title,
    required this.value,
    required this.min,
    required this.max,
    required this.save,
    required this.suffix,
    this.divisions,
  });
  final String title, suffix;
  final double value, min, max;
  final int? divisions;
  final Future<void> Function(double) save;
  @override
  State<_DanmakuSlider> createState() => _DanmakuSliderState();
}

final class _DanmakuSliderState extends State<_DanmakuSlider> {
  double? _draft;
  @override
  Widget build(BuildContext context) {
    final value = (_draft ?? widget.value).clamp(widget.min, widget.max);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Text(
            '${widget.title}  ${value.toStringAsFixed(widget.max > 3 ? 0 : 2)}${widget.suffix}',
          ),
        ),
        Slider(
          value: value,
          min: widget.min,
          max: widget.max,
          divisions:
              widget.divisions ?? ((widget.max - widget.min) * 20).round(),
          onChanged: (v) => setState(() => _draft = v),
          onChangeEnd: (v) async {
            await widget.save(v);
            if (mounted) setState(() => _draft = null);
          },
        ),
      ],
    );
  }
}
