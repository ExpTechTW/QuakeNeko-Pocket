import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/build_info.g.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/licenses/rust_licenses.dart';
import 'package:quakeneko_pocket/features/settings/domain/attributions.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../support/window_harness.dart';
import 'fake_settings_files.dart';
import 'settings_harness.dart';

void main() {
  testSectionFits(
    SettingsSection.about,
    providers: () => [FakeSettingsFiles().provider],
  );

  late FakeSettingsFiles files;
  setUp(() => files = FakeSettingsFiles());

  Future<AppLocalizations> show(WidgetTester tester, {bool engine = true}) =>
      pumpSettings(
        tester,
        FakeWindow(),
        section: SettingsSection.about,
        size: const Size(1194, 834),
        providers: [
          files.provider,
          if (engine)
            Provider<EngineInfo>.value(
              value: const EngineInfo(
                bridgeVersion: '0.1.0',
                engineVersion: '9.8.7',
              ),
            ),
        ],
      );

  testWidgets('names the build and the engine', (tester) async {
    final l10n = await show(tester);
    expect(
      find.text('${l10n.settingsAboutCommit} $kGitCommit'),
      findsOneWidget,
    );
    expect(find.text('${l10n.settingsAboutEngine} 9.8.7'), findsOneWidget);
  });

  testWidgets('says when the engine is not there', (tester) async {
    final l10n = await show(tester, engine: false);
    expect(find.text('${l10n.settingsAboutEngine} —'), findsOneWidget);
  });

  testWidgets('every work is listed, and opens its source', (tester) async {
    await show(tester);
    for (final work in attributions) {
      expect(find.text(work.name), findsOneWidget);
      expect(find.text(work.citation), findsOneWidget);
      if (work.terms case final terms?) {
        expect(find.text(terms), findsWidgets);
      }
    }
    await tapOn(tester, find.text('OpenStreetMap'));
    expect(files.links.single.host, 'www.openstreetmap.org');
    // One without a page is no control.
    await tapOn(tester, find.text('M+ 2p'));
    expect(files.links, hasLength(1));
  });

  testWidgets('a link no app opens says so', (tester) async {
    files.failure = Exception('no browser');
    final l10n = await show(tester);
    await tapOn(tester, find.text(l10n.settingsAboutSource));
    expect(find.textContaining('no browser'), findsOneWidget);
    files.failure = null;
    await tapOn(tester, find.text(l10n.settingsAboutSource));
    expect(find.textContaining('no browser'), findsNothing);
    expect(files.links.single.path, '/ExpTechTW/QuakeNeko-Pocket');
  });

  testWidgets('the licences of the packages open', (tester) async {
    final l10n = await show(tester);
    await tester.tap(find.text(l10n.settingsAboutPackages));
    // The page reads every licence, and shows a spinner until it has.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(LicensePage), findsOneWidget);
  });

  testWidgets('and those of the Rust crates with them', (tester) async {
    LicenseRegistry.reset();
    addTearDown(LicenseRegistry.reset);
    registerRustLicenses();
    final l10n = await show(tester);
    await tester.tap(find.text(l10n.settingsAboutPackages));
    await tester.pump();
    // The page unpacks the asset in an isolate, outside the test's clock, and
    // spins until it has. Only the page can say when that is: a second read of
    // the registry may end before the page's own.
    final crate = find.textContaining(RegExp(r'^aho-corasick .* \(Rust\)$'));
    for (var i = 0; i < 1000 && crate.evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump();
    }
    expect(crate, findsOne);
  });
}
