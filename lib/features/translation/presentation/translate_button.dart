import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_dialog.dart';
import '../../settings/application/settings_controller.dart';
import '../../settings/domain/app_settings.dart';
import '../application/comment_translation_controller.dart';
import '../application/content_translation_providers.dart';
import '../../comments/domain/comments_repository.dart';
import '../domain/content_translator.dart';

enum TranslateButtonState { idle, loading, translated, failed }

/// The small "Translate / Show original" action shown under foreign text.
/// Its height never depends on the state, so measured lists stay valid.
class TranslateButton extends StatelessWidget {
  const TranslateButton({super.key, required this.state, this.onPressed});

  static const height = 28.0;

  final TranslateButtonState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final label = switch (state) {
      TranslateButtonState.idle => l10n.translateAction,
      TranslateButtonState.loading => l10n.translateLoading,
      TranslateButtonState.translated => l10n.translateShowOriginal,
      TranslateButtonState.failed => l10n.translateFailed,
    };
    final failed = state == TranslateButtonState.failed;
    return SizedBox(
      height: height,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: state == TranslateButtonState.loading ? null : onPressed,
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (state == TranslateButtonState.loading)
                      const Padding(
                        padding: EdgeInsets.only(right: 6),
                        child: SizedBox.square(
                          dimension: 12,
                          child: CircularProgressIndicator(strokeWidth: 1.5),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Icon(
                          Icons.translate,
                          size: 14,
                          color: failed
                              ? theme.colorScheme.error
                              : theme.colorScheme.primary,
                        ),
                      ),
                    Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: failed
                            ? theme.colorScheme.error
                            : theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (state == TranslateButtonState.translated)
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    l10n.translateMachineBadge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Text worth offering a translation for in the current UI language.
bool canOfferTranslation(BuildContext context, String text) {
  final language = Localizations.maybeLocaleOf(context)?.languageCode;
  return language != null && language != 'zh' && needsTranslation(text);
}

bool commentOffersTranslation(BuildContext context, CommentEntry comment) {
  final language = Localizations.maybeLocaleOf(context)?.languageCode;
  return language != null &&
      language != 'zh' &&
      commentNeedsTranslation(comment);
}

String translationProviderName(TranslationProvider provider) =>
    switch (provider) {
      TranslationProvider.googleFree => 'Google Translate',
      TranslationProvider.googleCloud => 'Google Cloud Translation',
      TranslationProvider.deepl => 'DeepL',
    };

/// Asks once before the first translation, because it sends the user's
/// chosen text to a third party. Returns whether translating may proceed.
Future<bool> ensureTranslationConsent(
  BuildContext context,
  ProviderContainer container,
) async {
  if (container.read(translationConsentedProvider)) return true;
  final provider =
      container.read(settingsControllerProvider).value?.translationProvider ??
      TranslationProvider.googleFree;
  final accepted = await showAppDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.translateConsentTitle),
      content: Text(
        context.l10n.translateConsentMessage(translationProviderName(provider)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(context.l10n.translateConsentConfirm),
        ),
      ],
    ),
  );
  if (accepted != true) return false;
  try {
    await container
        .read(settingsControllerProvider.notifier)
        .setTranslationConsented(true);
  } on Object {
    // The choice still applies to this request; it is asked again next run.
  }
  return true;
}
