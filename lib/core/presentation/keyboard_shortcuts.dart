import '../../l10n/current_l10n.dart';

String shortcutLabel(String key, {bool useAppleLabels = false}) => key
    .split('+')
    .map(
      (part) => switch (part) {
        'Meta' when useAppleLabels => '⌘ Command',
        'Alt' when useAppleLabels => '⌥ Option',
        'BracketLeft' => '[',
        'BracketRight' => ']',
        'Comma' => ',',
        'Period' => '.',
        'MouseBack' => CurrentL10n.value.miscMouseBackButton,
        'MouseForward' => CurrentL10n.value.miscMouseForwardButton,
        _ => part,
      },
    )
    .join('+');
