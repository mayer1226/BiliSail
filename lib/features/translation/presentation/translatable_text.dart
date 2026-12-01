import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../application/comment_translation_controller.dart';
import '../application/content_translation_providers.dart';
import 'translate_button.dart';

/// Shows [builder] with the original [text] and a "Translate" action below.
/// The user chooses when to translate, and can switch back to the original.
/// For long, free-standing blocks such as descriptions; list rows with fixed
/// extents use the comment controller instead.
class TranslatableText extends StatefulWidget {
  const TranslatableText({
    super.key,
    required this.text,
    required this.builder,
  });

  final String text;
  final Widget Function(BuildContext context, String text) builder;

  @override
  State<TranslatableText> createState() => _TranslatableTextState();
}

class _TranslatableTextState extends State<TranslatableText> {
  TranslateButtonState _state = TranslateButtonState.idle;
  String? _translated;
  // A newer text or language invalidates an in-flight request.
  int _generation = 0;

  @override
  void didUpdateWidget(TranslatableText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) _reset();
  }

  void _reset() {
    _generation++;
    _state = TranslateButtonState.idle;
    _translated = null;
  }

  Future<void> _press() async {
    if (_state == TranslateButtonState.translated) {
      setState(() => _state = TranslateButtonState.idle);
      return;
    }
    final cached = _translated;
    if (cached != null) {
      setState(() => _state = TranslateButtonState.translated);
      return;
    }
    final container = ProviderScope.containerOf(context, listen: false);
    if (!await ensureTranslationConsent(context, container) || !mounted) {
      return;
    }
    final generation = ++_generation;
    final target = Localizations.localeOf(context).languageCode;
    setState(() => _state = TranslateButtonState.loading);
    final service = container.read(contentTranslationServiceProvider);
    final result = await translateKeepingEdges(service, widget.text, target);
    if (!mounted || generation != _generation) return;
    setState(() {
      _translated = result;
      _state = result == null
          ? TranslateButtonState.failed
          : TranslateButtonState.translated;
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.text;
    final show =
        _state == TranslateButtonState.translated && _translated != null;
    final body = widget.builder(context, show ? _translated! : text);
    if (!canOfferTranslation(context, text)) return body;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        body,
        TranslateButton(state: _state, onPressed: _press),
      ],
    );
  }
}
