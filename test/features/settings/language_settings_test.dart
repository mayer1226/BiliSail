import 'package:bilisail/app/app_locale.dart';
import 'package:bilisail/features/settings/application/settings_controller.dart';
import 'package:bilisail/features/settings/domain/app_settings.dart';
import 'package:bilisail/features/settings/domain/settings_repository.dart';
import 'package:bilisail/features/settings/presentation/settings_screen.dart';
import 'package:bilisail/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('locale resolution', () {
    test('manual choices map to fixed locales and system defers to the OS', () {
      expect(localeForLanguage(AppLanguagePreference.system), isNull);
      expect(
        localeForLanguage(AppLanguagePreference.english),
        const Locale('en'),
      );
      expect(
        localeForLanguage(AppLanguagePreference.vietnamese),
        const Locale('vi'),
      );
    });

    test('regional variants resolve to their language', () {
      for (final (system, expected) in [
        (const Locale('en', 'US'), const Locale('en')),
        (const Locale('en', 'GB'), const Locale('en')),
        (const Locale('vi', 'VN'), const Locale('vi')),
      ]) {
        expect(resolveAppLocale([system], supportedAppLocales), expected);
      }
    });

    test('unsupported or missing system locales fall back to English', () {
      for (final system in [
        [const Locale('zh', 'CN')],
        [const Locale('ja', 'JP')],
        <Locale>[],
        null,
      ]) {
        expect(
          resolveAppLocale(system, supportedAppLocales),
          const Locale('en'),
        );
      }
    });

    test('the first supported system language wins', () {
      expect(
        resolveAppLocale([
          const Locale('ja'),
          const Locale('vi'),
          const Locale('en'),
        ], supportedAppLocales),
        const Locale('vi'),
      );
    });
  });

  testWidgets('language selector switches the UI immediately and persists', (
    tester,
  ) async {
    final repository = _Repository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [settingsRepositoryProvider.overrideWithValue(repository)],
        child: Consumer(
          builder: (context, ref, _) {
            final language =
                ref.watch(settingsControllerProvider).value?.language ??
                AppLanguagePreference.system;
            return MaterialApp(
              locale: localeForLanguage(language),
              supportedLocales: supportedAppLocales,
              localeListResolutionCallback: resolveAppLocale,
              localizationsDelegates: [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              home: const Scaffold(body: SettingsScreen()),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Tiếng Việt'));
    await tester.pumpAndSettle();
    expect(repository.settings.language, AppLanguagePreference.vietnamese);
    expect(find.text('Cài đặt'), findsOneWidget);
    expect(find.text('Ngôn ngữ'), findsOneWidget);
    expect(find.text('Settings'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'English'));
    await tester.pumpAndSettle();
    expect(repository.settings.language, AppLanguagePreference.english);
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'System Default'));
    await tester.pumpAndSettle();
    expect(repository.settings.language, AppLanguagePreference.system);
  });
}

final class _Repository implements SettingsRepository {
  AppSettings settings = const AppSettings.defaults();

  @override
  Future<AppSettings> load() async => settings;

  @override
  Future<void> save(AppSettings value) async => settings = value;
}
