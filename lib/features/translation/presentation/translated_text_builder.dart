import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/content_translation_providers.dart';
import '../domain/content_translator.dart';

/// Builds [builder] with [text], swapping in a translation once it is ready.
///
/// The original is shown immediately, so layout never waits on the network.
/// Without a [ProviderScope], with the setting off, for non-Chinese text, or
/// when the UI language is Chinese, it is a plain pass-through.
class TranslatedTextBuilder extends StatefulWidget {
  const TranslatedTextBuilder({
    super.key,
    required this.text,
    required this.builder,
  });

  final String text;
  final Widget Function(BuildContext context, String text) builder;

  @override
  State<TranslatedTextBuilder> createState() => _TranslatedTextBuilderState();
}

class _TranslatedTextBuilderState extends State<TranslatedTextBuilder> {
  ProviderContainer? _container;
  ProviderSubscription<bool>? _enabledSubscription;
  bool _enabled = false;
  String? _requestedKey;
  String? _result;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ProviderContainer? container;
    try {
      container = ProviderScope.containerOf(context, listen: false);
    } on Object {
      container = null;
    }
    if (identical(container, _container)) return;
    _enabledSubscription?.close();
    _container = container;
    _enabledSubscription = null;
    _enabled = false;
    if (container == null) return;
    try {
      _enabled = container.read(contentTranslationEnabledProvider);
      _enabledSubscription = container.listen<bool>(
        contentTranslationEnabledProvider,
        (_, enabled) {
          if (mounted) setState(() => _enabled = enabled);
        },
      );
    } on Object {
      // Settings may be unavailable (for example in isolated tests).
      _enabledSubscription = null;
    }
  }

  @override
  void dispose() {
    _enabledSubscription?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.text;
    final target = Localizations.maybeLocaleOf(context)?.languageCode;
    final container = _container;
    if (!_enabled ||
        container == null ||
        target == null ||
        target == 'zh' ||
        !needsTranslation(text)) {
      return widget.builder(context, text);
    }
    final service = container.read(contentTranslationServiceProvider);
    final trimmed = text.trim();
    final cached = service.cached(trimmed, target);
    if (cached != null) return widget.builder(context, cached);
    final key = '$target\u0000$trimmed';
    if (_requestedKey != key) {
      _requestedKey = key;
      _result = null;
      service.translate(trimmed, target).then((result) {
        if (!mounted || _requestedKey != key || result == null) return;
        setState(() => _result = result);
      });
    }
    return widget.builder(context, _result ?? text);
  }
}
