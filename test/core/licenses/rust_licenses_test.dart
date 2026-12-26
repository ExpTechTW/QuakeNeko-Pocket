import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/licenses/rust_licenses.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<LicenseEntry> entries;

  setUpAll(() async {
    LicenseRegistry.reset();
    addTearDown(LicenseRegistry.reset);
    registerRustLicenses();
    entries = await LicenseRegistry.licenses.toList();
  });

  /// The packages called [name], whatever their version.
  Set<String> named(String name) => {
    for (final entry in entries)
      for (final package in entry.packages)
        if (package == name || package.startsWith('$name ')) package,
  };

  test('has every crate the library is built from directly', () {
    final manifest = File('rust/Cargo.toml').readAsStringSync();
    final crates = [
      for (final section in RegExp(
        r'^\[(?:target\..*\.)?dependencies\]\n((?:[^\[].*\n|\n)*)',
        multiLine: true,
      ).allMatches(manifest))
        for (final line in section[1]!.split('\n'))
          ?RegExp(r'^([\w-]+) = ').firstMatch(line)?[1],
    ];
    expect(crates, containsAll(['qn-engine', 'android_logger', 'oslog']));
    for (final crate in crates) {
      expect(named(crate), isNotEmpty, reason: crate);
    }
    // One that nothing but the tests or a build script needs is not in it.
    expect(named('cc'), isEmpty);
  });

  test('has the engine and the fonts it draws a report with', () {
    String text(String package) => entries
        .where((entry) => entry.packages.contains(package))
        .expand((entry) => entry.paragraphs)
        .map((paragraph) => paragraph.text)
        .join(' ');
    expect(
      text(named('qn-engine').single),
      contains('GNU AFFERO GENERAL PUBLIC LICENSE'),
    );
    expect(text('Noto Sans CJK TC'), contains('SIL OPEN FONT LICENSE'));
    expect(text('TW-PS-H14 3-D'), contains('IRIS EMC'));
  });

  test('a text that crates share is there once', () {
    final texts = [
      for (final entry in entries)
        entry.paragraphs.map((paragraph) => paragraph.text).join('\n'),
    ];
    expect(texts.toSet(), hasLength(texts.length));
    expect(texts, everyElement(isNotEmpty));
  });
}
