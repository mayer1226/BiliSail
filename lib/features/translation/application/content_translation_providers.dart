import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/credential_store.dart';
import '../../settings/application/settings_controller.dart';
import '../../settings/domain/app_settings.dart';
import '../data/google_content_translator.dart';
import '../data/keyed_content_translators.dart';
import '../domain/content_translator.dart';
import 'content_translation_service.dart';

/// Where each provider's API key lives; credentials stay in the system store.
final translationKeyStoreProvider =
    Provider.family<CredentialStore, TranslationProvider>(
      (ref, provider) => SystemCredentialStore(
        keyPrefix: 'bilisail.translation_key.v1.${provider.name}',
      ),
    );

final contentTranslationServiceProvider = Provider<ContentTranslationService>((
  ref,
) {
  final provider = ref.watch(
    settingsControllerProvider.select(
      (settings) =>
          settings.value?.translationProvider ?? TranslationProvider.googleFree,
    ),
  );
  Future<String?> readKey() =>
      ref.read(translationKeyStoreProvider(provider)).read();
  final ContentTranslator translator;
  final void Function() close;
  switch (provider) {
    case TranslationProvider.googleFree:
      final value = GoogleContentTranslator();
      translator = value;
      close = value.close;
    case TranslationProvider.googleCloud:
      final value = GoogleCloudContentTranslator(readKey: readKey);
      translator = value;
      close = value.close;
    case TranslationProvider.deepl:
      final value = DeepLContentTranslator(readKey: readKey);
      translator = value;
      close = value.close;
  }
  final service = ContentTranslationService(translator);
  ref.onDispose(() {
    service.close();
    close();
  });
  return service;
});

final contentTranslationEnabledProvider = Provider<bool>(
  (ref) => ref.watch(
    settingsControllerProvider.select(
      (settings) => settings.value?.translateContent ?? false,
    ),
  ),
);

/// Whether the user already accepted that text they translate is sent to the
/// provider.
final translationConsentedProvider = Provider<bool>(
  (ref) => ref.watch(
    settingsControllerProvider.select(
      (settings) => settings.value?.translationConsented ?? false,
    ),
  ),
);
