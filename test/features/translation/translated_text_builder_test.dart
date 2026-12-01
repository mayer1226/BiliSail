import 'package:bilisail/app/app_locale.dart';
import 'package:bilisail/features/settings/application/settings_controller.dart';
import 'package:bilisail/features/settings/domain/app_settings.dart';
import 'package:bilisail/features/settings/domain/settings_repository.dart';
import 'package:bilisail/features/translation/application/content_translation_providers.dart';
import 'package:bilisail/features/translation/application/content_translation_service.dart';
import 'package:bilisail/features/translation/domain/content_translator.dart';
import 'package:bilisail/features/translation/presentation/translated_text_builder.dart';
import 'package:bilisail/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final class _Translator implements ContentTranslator {
  final calls = <String>[];

  @override
  Future<String?> translate(String text, {required String target}) async {
    calls.add('$target:$text');
    return 'dịch:$text';
  }
}

final class _Repository implements SettingsRepository {
  _Repository(bool translate)
    : settings = AppSettings(translateContent: translate);
  AppSettings settings;

  @override
  Future<AppSettings> load() async => settings;

  @override
  Future<void> save(AppSettings value) async => settings = value;
}

Widget _app(_Translator translator, {required bool enabled, Locale? locale}) =>
    ProviderScope(
      overrides: [
        settingsRepositoryProvider.overrideWithValue(_Repository(enabled)),
        contentTranslationServiceProvider.overrideWithValue(
          ContentTranslationService(translator),
        ),
      ],
      child: MaterialApp(
        locale: locale ?? const Locale('vi'),
        supportedLocales: [...supportedAppLocales, const Locale('zh')],
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: TranslatedTextBuilder(
          text: '你好',
          builder: (context, text) => Text(text),
        ),
      ),
    );

void main() {
  testWidgets('shows the original first, then the translation', (tester) async {
    final translator = _Translator();
    await tester.pumpWidget(_app(translator, enabled: true));
    await tester.pumpAndSettle();
    expect(find.text('dịch:你好'), findsOneWidget);
    expect(translator.calls, ['vi:你好']);
  });

  testWidgets('does nothing while the setting is off', (tester) async {
    final translator = _Translator();
    await tester.pumpWidget(_app(translator, enabled: false));
    await tester.pumpAndSettle();
    expect(find.text('你好'), findsOneWidget);
    expect(translator.calls, isEmpty);
  });

  testWidgets('never translates when the UI language is Chinese', (
    tester,
  ) async {
    final translator = _Translator();
    await tester.pumpWidget(
      _app(translator, enabled: true, locale: const Locale('zh')),
    );
    await tester.pumpAndSettle();
    expect(find.text('你好'), findsOneWidget);
    expect(translator.calls, isEmpty);
  });

  testWidgets('passes text through without a ProviderScope', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: TranslatedTextBuilder(
          text: '你好',
          builder: (context, text) => Text(text),
        ),
      ),
    );
    expect(find.text('你好'), findsOneWidget);
  });
}
