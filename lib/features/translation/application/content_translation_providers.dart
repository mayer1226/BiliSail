import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/application/settings_controller.dart';
import '../data/google_content_translator.dart';
import 'content_translation_service.dart';

final contentTranslationServiceProvider = Provider<ContentTranslationService>((
  ref,
) {
  final translator = GoogleContentTranslator();
  final service = ContentTranslationService(translator);
  ref.onDispose(() {
    service.close();
    translator.close();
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
