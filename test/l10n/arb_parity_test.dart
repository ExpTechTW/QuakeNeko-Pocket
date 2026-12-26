import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every ARB, as the generator wrote it. The gate compares the files with their
/// sources; this reads them as gen-l10n does.
final Map<String, Map<String, Object?>> _arbs = {
  for (final name in const ['en', 'ja', 'ko', 'zh', 'zh_TW'])
    name: jsonDecode(
      File('lib/l10n/app_$name.arb').readAsStringSync(),
    ) as Map<String, Object?>,
};

Map<String, String> _messages(Map<String, Object?> arb) => {
  for (final MapEntry(:key, :value) in arb.entries)
    if (!key.startsWith('@')) key: value! as String,
};

/// Placeholders of an ICU message. Text between apostrophes is quoted, and two
/// apostrophes are one.
Set<String> _placeholders(String message) => {
  for (final match in RegExp(
    r'\{(\w+)\}',
  ).allMatches(message.replaceAll(RegExp("'[^']*'"), '')))
    match.group(1)!,
};

void main() {
  test('there is no other ARB', () {
    final files = [
      for (final file in Directory('lib/l10n').listSync())
        if (file.path.endsWith('.arb')) file.uri.pathSegments.last,
    ]..sort();
    expect(files, [for (final name in _arbs.keys) 'app_$name.arb']);
  });

  final template = _messages(_arbs['en']!);

  test('every message declares the placeholders it uses, as Object', () {
    for (final MapEntry(:key, value: message) in template.entries) {
      final meta = _arbs['en']!['@$key']! as Map<String, Object?>;
      final declared =
          meta['placeholders'] as Map<String, Object?>? ?? const {};
      expect(declared.keys.toSet(), _placeholders(message), reason: key);
      for (final type in declared.values) {
        expect(type, {'type': 'Object'}, reason: key);
      }
    }
  });

  for (final MapEntry(key: name, value: arb) in _arbs.entries) {
    test('$name has the keys and placeholders of the template', () {
      final messages = _messages(arb);
      expect(arb['@@locale'], name);
      expect(messages.keys.toSet(), template.keys.toSet());
      for (final MapEntry(:key, value: message) in messages.entries) {
        expect(message.trim(), isNotEmpty, reason: key);
        expect(
          _placeholders(message),
          _placeholders(template[key]!),
          reason: key,
        );
      }
    });
  }
}
