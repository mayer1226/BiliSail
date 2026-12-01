import 'dart:ui' show Locale;

import '../features/settings/domain/app_settings.dart';

/// UI languages offered to users. The generated Chinese resources only
/// preserve the original copy and are never selected by the app.
const supportedAppLocales = <Locale>[Locale('en'), Locale('vi')];

/// A manual choice maps to a fixed locale; [AppLanguagePreference.system]
/// returns null so the platform locale keeps driving resolution.
Locale? localeForLanguage(AppLanguagePreference preference) =>
    switch (preference) {
      AppLanguagePreference.system => null,
      AppLanguagePreference.english => const Locale('en'),
      AppLanguagePreference.vietnamese => const Locale('vi'),
    };

/// Picks the first system locale whose language is supported, ignoring region
/// and script. Unsupported languages fall back to English.
Locale resolveAppLocale(
  List<Locale>? systemLocales,
  Iterable<Locale> supportedLocales,
) {
  for (final locale in systemLocales ?? const <Locale>[]) {
    for (final supported in supportedLocales) {
      if (supported.languageCode == locale.languageCode) return supported;
    }
  }
  return const Locale('en');
}
