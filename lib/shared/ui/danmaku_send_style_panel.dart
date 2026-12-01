import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:bili_danmaku/bili_danmaku.dart';

import '../../l10n/l10n.dart';

// Ordinary RGB presets from the reference palette; retain the original three
// non-white choices so existing session selections remain directly available.
const _colors = [
  0xffffff,
  0xfe0302,
  0xff7204,
  0xffaa02,
  0xffd302,
  0xffff00,
  0xa0ee00,
  0x00cd00,
  0x019899,
  0x4266be,
  0x89d5ff,
  0xcc0273,
  0x222222,
  0x9b9b9b,
  0xff6699,
  0xffd700,
  0x00a1d6,
];
const _modes = [1, 5, 4];

String _colorName(AppLocalizations l10n, int rgb) => switch (rgb) {
  0xffffff => l10n.sharedColorWhite,
  0xfe0302 => l10n.sharedColorRed,
  0xff7204 => l10n.sharedColorOrange,
  0xffaa02 => l10n.sharedColorAmber,
  0xffd302 => l10n.sharedColorGoldenYellow,
  0xffff00 => l10n.sharedColorYellow,
  0xa0ee00 => l10n.sharedColorYellowGreen,
  0x00cd00 => l10n.sharedColorGreen,
  0x019899 => l10n.sharedColorCyan,
  0x4266be => l10n.sharedColorIndigo,
  0x89d5ff => l10n.sharedColorLightBlue,
  0xcc0273 => l10n.sharedColorMagenta,
  0x222222 => l10n.sharedColorDarkGray,
  0x9b9b9b => l10n.sharedColorGray,
  0xff6699 => l10n.sharedColorPink,
  0xffd700 => l10n.sharedColorGold,
  _ => l10n.sharedColorBlue,
};

String danmakuSendModeLabel(AppLocalizations l10n, int mode) => switch (mode) {
  4 => l10n.sharedDanmakuModeBottom,
  5 => l10n.sharedDanmakuModeTop,
  _ => l10n.sharedDanmakuModeScroll,
};

final class DanmakuSendStylePanel extends StatefulWidget {
  const DanmakuSendStylePanel({
    super.key,
    required this.initialStyle,
    required this.onApply,
    required this.onCancel,
    this.canSendColorful = false,
  });
  final ({int mode, int color, bool colorful}) initialStyle;
  final ValueChanged<({int mode, int color, bool colorful})> onApply;
  final VoidCallback onCancel;
  final bool canSendColorful;
  @override
  State<DanmakuSendStylePanel> createState() => _DanmakuSendStylePanelState();
}

final class _DanmakuSendStylePanelState extends State<DanmakuSendStylePanel> {
  late int _mode = widget.initialStyle.mode;
  late int _color = widget.initialStyle.color;
  late bool _colorful = widget.initialStyle.colorful;
  late bool _custom = !_colorful && !_colors.contains(_color);
  late final _hex = TextEditingController(text: _hexValue);
  bool _valid = true;
  String get _hexValue =>
      _color.toRadixString(16).padLeft(6, '0').toUpperCase();

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  void _setColor(int color) {
    setState(() {
      _color = color;
      _colorful = false;
      _valid = true;
      _hex.value = TextEditingValue(
        text: _hexValue,
        selection: TextSelection.collapsed(offset: 6),
      );
    });
  }

  void _apply() {
    if (_valid && (!_colorful || widget.canSendColorful)) {
      widget.onApply((mode: _mode, color: _color, colorful: _colorful));
    }
  }

  Widget _swatch(int rgb, String label) {
    final color = Color(0xff000000 | rgb);
    final selected = !_colorful && _color == rgb;
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: context.l10n.sharedColorSemantics(
        label,
        rgb.toRadixString(16).padLeft(6, '0').toUpperCase(),
      ),
      selected: selected,
      button: true,
      onTap: () => _setColor(rgb),
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: InkWell(
          excludeFromSemantics: true,
          key: ValueKey(
            'danmaku-send-color-${rgb.toRadixString(16).padLeft(6, '0')}',
          ),
          onTap: () => _setColor(rgb),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: 44,
            height: 44,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: selected ? scheme.primary : scheme.outlineVariant,
                width: selected ? 2 : 1,
              ),
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
              child: selected
                  ? Icon(
                      Icons.check,
                      size: 20,
                      color: color.computeLuminance() > .45
                          ? Colors.black
                          : Colors.white,
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _channel(String label, String name, int shift) {
    final value = (_color >> shift) & 0xff;
    return Row(
      children: [
        Text(label),
        const SizedBox(width: 8),
        Expanded(
          child: Slider(
            key: ValueKey('danmaku-send-$label'),
            value: value.toDouble(),
            min: 0,
            max: 255,
            divisions: 255,
            semanticFormatterCallback: (value) => '$name ${value.round()}',
            onChanged: (value) => _setColor(
              (_color & ~(0xff << shift)) | (value.round() << shift),
            ),
          ),
        ),
        SizedBox(
          width: MediaQuery.textScalerOf(context).scale(14) * 2,
          child: Text('$value', textAlign: TextAlign.end),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final modeLabel = danmakuSendModeLabel(l10n, _mode);
    final colorfulLabel = l10n.sharedDanmakuColorful;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.sharedDanmakuSendStyle,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              IconButton(
                tooltip: l10n.sharedDanmakuCloseStylePanel,
                onPressed: widget.onCancel,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(l10n.sharedDanmakuPosition, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final mode in _modes)
                ChoiceChip(
                  label: Text(danmakuSendModeLabel(l10n, mode)),
                  selected: _mode == mode,
                  onSelected: (_) => setState(() => _mode = mode),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(l10n.sharedDanmakuColor, style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: [
              for (final color in _colors)
                _swatch(color, _colorName(l10n, color)),
              Tooltip(
                message: widget.canSendColorful
                    ? colorfulLabel
                    : l10n.sharedDanmakuColorfulVipOnly,
                child: Semantics(
                  label: colorfulLabel,
                  selected: _colorful,
                  enabled: widget.canSendColorful,
                  button: true,
                  child: InkWell(
                    key: const ValueKey('danmaku-send-vip'),
                    onTap: !widget.canSendColorful
                        ? null
                        : () => setState(() {
                            _colorful = true;
                            _valid = true;
                            _custom = false;
                          }),
                    borderRadius: BorderRadius.circular(10),
                    child: Opacity(
                      opacity: widget.canSendColorful ? 1 : .4,
                      child: Container(
                        width: 44,
                        height: 44,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _colorful
                                ? theme.colorScheme.primary
                                : theme.colorScheme.outlineVariant,
                            width: _colorful ? 2 : 1,
                          ),
                        ),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: danmakuColorfulGradient,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(
                            _colorful ? Icons.check : Icons.workspace_premium,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () {
              if (_colorful) _setColor(_color);
              if (_custom && !_valid) _setColor(_color);
              setState(() => _custom = !_custom);
            },
            icon: Icon(_custom ? Icons.expand_less : Icons.tune),
            label: Text(l10n.sharedDanmakuCustomColor),
          ),
          if (_custom) ...[
            TextField(
              key: const ValueKey('danmaku-send-hex'),
              controller: _hex,
              autocorrect: false,
              enableSuggestions: false,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.done,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[0-9a-fA-F]')),
                LengthLimitingTextInputFormatter(6),
              ],
              decoration: InputDecoration(
                labelText: l10n.sharedDanmakuColorCode,
                prefixText: '#',
                hintText: 'RRGGBB',
                errorText: _valid ? null : l10n.sharedDanmakuColorCodeInvalid,
              ),
              onChanged: (value) => setState(() {
                final parsed = value.length == 6
                    ? int.tryParse(value, radix: 16)
                    : null;
                _valid = parsed != null;
                if (parsed != null) {
                  _color = parsed;
                  _colorful = false;
                }
              }),
              onSubmitted: (_) => _apply(),
            ),
            _channel('R', l10n.sharedColorRed, 16),
            _channel('G', l10n.sharedColorGreen, 8),
            _channel('B', l10n.sharedColorBlue, 0),
          ],
          const SizedBox(height: 8),
          Text(
            l10n.sharedDanmakuPreviewSummary(
              modeLabel,
              _colorful ? colorfulLabel : '#$_hexValue',
            ),
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: [
                for (final background in [
                  const Color(0xff171b24),
                  const Color(0xfff0f2f5),
                ])
                  Expanded(
                    child: ColoredBox(
                      color: background,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 12,
                        ),
                        child: _colorful
                            ? Stack(
                                alignment: Alignment.center,
                                children: [
                                  ShaderMask(
                                    shaderCallback:
                                        danmakuColorfulGradient.createShader,
                                    child: Text(
                                      l10n.sharedDanmakuPreview,
                                      style: TextStyle(
                                        fontSize: 18,
                                        foreground: Paint()
                                          ..color = Colors.white
                                          ..style = PaintingStyle.stroke
                                          ..strokeWidth = 2,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    l10n.sharedDanmakuPreview,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                l10n.sharedDanmakuPreview,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0xff000000 | _color),
                                ),
                              ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (_colorful && !widget.canSendColorful)
            Text(l10n.sharedDanmakuColorfulRequiresVip),
          OverflowBar(
            spacing: 8,
            overflowSpacing: 8,
            alignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: widget.onCancel,
                child: Text(l10n.actionCancel),
              ),
              FilledButton(
                onPressed: _valid && (!_colorful || widget.canSendColorful)
                    ? _apply
                    : null,
                child: Text(l10n.sharedDone),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
