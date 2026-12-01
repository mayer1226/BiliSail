import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _load(String locale) =>
    jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
        as Map<String, dynamic>;

Set<String> _messageKeys(Map<String, dynamic> arb) =>
    arb.keys.where((key) => !key.startsWith('@')).toSet();

Set<String> _placeholders(String message) =>
    RegExp(r'\{(\w+)\}')
        .allMatches(message)
        .map((match) => match.group(1)!)
        .toSet();

void main() {
  final english = _load('en');
  final englishKeys = _messageKeys(english);

  for (final locale in ['vi', 'zh']) {
    group('app_$locale.arb', () {
      final arb = _load(locale);

      test('has exactly the template keys', () {
        expect(_messageKeys(arb), englishKeys);
      });

      test('keeps the same placeholders as the template', () {
        for (final key in englishKeys) {
          expect(
            _placeholders(arb[key] as String),
            _placeholders(english[key] as String),
            reason: key,
          );
        }
      });

      test('has no empty messages unless the template is empty', () {
        for (final key in englishKeys) {
          if ((english[key] as String).isEmpty) continue;
          expect((arb[key] as String).trim(), isNotEmpty, reason: key);
        }
      });
    });
  }

  test('placeholders used by the template are declared', () {
    for (final key in englishKeys) {
      final used = _placeholders(english[key] as String);
      if (used.isEmpty) continue;
      final declared = (english['@$key']?['placeholders'] as Map?)?.keys;
      expect(declared?.toSet(), used, reason: key);
    }
  });

  test('ARB files contain no duplicate keys', () {
    for (final locale in ['en', 'vi', 'zh']) {
      final raw = File('lib/l10n/app_$locale.arb').readAsStringSync();
      final keys = RegExp(
        r'^  "([^"@][^"]*)":',
        multiLine: true,
      ).allMatches(raw).map((match) => match.group(1)!).toList();
      expect(keys.toSet().length, keys.length, reason: locale);
    }
  });
}
