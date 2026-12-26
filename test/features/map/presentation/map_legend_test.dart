import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/features/map/presentation/map_legend.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';

import '../../../support/window_harness.dart';

void main() {
  test('the wall keys its events, its circles and the stations', () {
    expect(LegendEntry.of(live: true, catalog: true, circles: true), [
      LegendEntry.origin,
      LegendEntry.erh,
      LegendEntry.reference,
      LegendEntry.source,
      LegendEntry.automatic,
      LegendEntry.newest,
      LegendEntry.catalog,
      LegendEntry.circleP,
      LegendEntry.circleS,
      LegendEntry.shown,
      LegendEntry.hidden,
      LegendEntry.ok,
      LegendEntry.warn,
      LegendEntry.danger,
      LegendEntry.none,
      LegendEntry.located,
      LegendEntry.magnitude,
    ]);
  });

  test('what the window or a toggle does not draw is left out', () {
    expect(LegendEntry.of(live: false, catalog: false, circles: false), [
      LegendEntry.origin,
      LegendEntry.erh,
      LegendEntry.reference,
      LegendEntry.current,
      LegendEntry.workspace,
      LegendEntry.shown,
      LegendEntry.hidden,
      LegendEntry.ok,
      LegendEntry.warn,
      LegendEntry.danger,
      LegendEntry.none,
      LegendEntry.located,
      LegendEntry.magnitude,
    ]);
  });

  for (final language in AppLanguage.values) {
    testWidgets('it says what every mark is in ${language.name}', (
      tester,
    ) async {
      final entries = LegendEntry.of(live: true, catalog: true, circles: true);
      final l10n = await pumpInWindow(
        tester,
        FakeWindow(),
        Scaffold(
          body: SingleChildScrollView(child: MapLegend(entries: entries)),
        ),
        language: language,
      );
      for (final entry in entries) {
        expect(find.text(entry.label(l10n)), findsWidgets, reason: entry.name);
      }
      for (final magnitude in ['M3', 'M5', 'M7']) {
        expect(find.text(magnitude), findsOneWidget);
      }
      expect(find.byType(LegendSwatch), findsNWidgets(entries.length));
    });
  }
}
