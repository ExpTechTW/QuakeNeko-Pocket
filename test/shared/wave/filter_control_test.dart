import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/filter_control.dart';
import 'package:quakeneko_pocket/shared/wave/filter_text.dart';

import '../../support/window_harness.dart';

void main() {
  test('a filter reads with its order and direction', () async {
    final zh = await AppLocalizations.delegate.load(AppLanguage.zhTW.locale);
    const band = BandpassFilter(lowHz: 0.2, highHz: 3);
    expect(filterLabel(band, zh), '帶通 0.2–3 Hz');
    final custom = band.copyWith(
      lowHz: 1,
      highHz: 10,
      order: 2,
      zeroPhase: true,
    );
    expect(filterLabel(custom, zh), '帶通 1–10 Hz · 2 階 · 雙向');
    expect(filterLabel(custom, zh, allowZeroPhase: false), '帶通 1–10 Hz · 2 階');
    expect(filterLabel(const NoFilter(), zh), '不濾波');
    // The chip on the plot always says how the plot is filtered.
    expect(filterChipText(band, zh), '帶通 0.2–3 Hz · 4 階 · 單向');
    expect(filterChipText(custom, zh), '帶通 1–10 Hz · 2 階 · 雙向');
    expect(
      filterChipText(custom, zh, allowZeroPhase: false),
      '帶通 1–10 Hz · 2 階 · 單向',
    );
    expect(filterChipText(const NoFilter(), zh), '不濾波');
  });

  group('the menu', () {
    late List<WaveFilter> chosen;
    setUp(() => chosen = []);

    Widget control(
      WaveFilter filter, {
      bool allowZeroPhase = false,
      bool more = false,
    }) => Scaffold(
      body: Align(
        alignment: Alignment.topLeft,
        child: more
            ? QnMenuButton(
                label: 'More',
                entries: (context) => [
                  filterSubmenu(
                    context,
                    filter: filter,
                    onFilter: chosen.add,
                    allowZeroPhase: allowZeroPhase,
                  ),
                ],
              )
            : FilterControl(
                filter: filter,
                onFilter: chosen.add,
                allowZeroPhase: allowZeroPhase,
              ),
      ),
    );

    testWidgets('a preset is one tap', (tester) async {
      final l10n = await pumpInWindow(
        tester,
        FakeWindow(),
        control(const NoFilter()),
      );
      await tester.tap(find.text(l10n.filterNone));
      await tester.pump();
      await tester.tap(find.text(l10n.filterHighpassHz(low: '2')));
      await tester.pump();
      expect(chosen, [const HighpassFilter(lowHz: 2)]);
      expect(find.text(l10n.waveFilterCustom), findsNothing);
    });

    for (final more in [false, true]) {
      testWidgets('a phone shows the form it unfolds, '
          '${more ? 'in a submenu' : 'in its own menu'}', (tester) async {
        final l10n = await pumpInWindow(
          tester,
          FakeWindow(),
          control(const NoFilter(), more: more),
          size: const Size(874, 402),
        );
        if (more) {
          await tester.tap(find.text('More'));
          await tester.pumpAndSettle();
          await tester.tap(find.text(l10n.waveToolbarFilter));
        } else {
          await tester.tap(find.text(l10n.filterNone));
        }
        await tester.pumpAndSettle();
        final custom = find.text(l10n.waveFilterCustom);
        await tester.ensureVisible(custom);
        await tester.pumpAndSettle();
        await tester.tap(custom);
        await tester.pumpAndSettle();
        expect(find.text(l10n.waveFilterTypeBandpass).hitTestable(), findsOne);
        expect(find.byType(TextField).hitTestable(), findsAtLeast(2));
      });
    }

    testWidgets('the form refuses in words, then applies', (tester) async {
      final l10n = await pumpInWindow(
        tester,
        FakeWindow(),
        control(const NoFilter(), allowZeroPhase: true),
        size: const Size(1194, 834),
      );
      await tester.tap(find.text(l10n.filterNone));
      await tester.pump();
      await tester.tap(find.text(l10n.waveFilterCustom));
      await tester.pump();
      final fields = find.byType(TextField);
      expect(fields, findsNWidgets(3));
      await tester.enterText(fields.first, '20');
      await tester.tap(find.text(l10n.waveFilterApply));
      await tester.pump();
      expect(find.text(l10n.waveFilterBadOrder), findsOneWidget);
      expect(chosen, isEmpty);

      await tester.enterText(fields.first, '0,5');
      await tester.pump();
      expect(find.text(l10n.waveFilterBadOrder), findsNothing);
      await tester.tap(find.text('6'));
      await tester.tap(find.text(l10n.waveFilterZeroPhase));
      await tester.pump();
      await tester.tap(find.text(l10n.waveFilterApply));
      await tester.pump();
      expect(chosen, [
        const BandpassFilter(lowHz: 0.5, highHz: 10, order: 6, zeroPhase: true),
      ]);
      expect(find.text(l10n.waveFilterApply), findsNothing);
    });

    testWidgets('it opens on the form of a filter that is no preset', (
      tester,
    ) async {
      const filter = LowpassFilter(highHz: 3, order: 8, zeroPhase: true);
      final l10n = await pumpInWindow(tester, FakeWindow(), control(filter));
      // A live window runs it one-way, and the button says that.
      expect(find.text('${l10n.filterLowpassHz(high: '3')} · O8'), findsOne);
      await tester.tap(find.byType(FilterControl));
      await tester.pump();
      expect(find.text(l10n.waveFilterZeroPhaseStaticOnly), findsOne);
      expect(find.byType(TextField), findsNWidgets(2));
      await tester.ensureVisible(find.text(l10n.waveFilterZeroPhase));
      await tester.tap(find.text(l10n.waveFilterZeroPhase));
      await tester.pump();
      await tester.ensureVisible(find.text(l10n.waveFilterApply));
      await tester.tap(find.text(l10n.waveFilterApply));
      await tester.pump(const Duration(seconds: 5));
      expect(chosen, [const LowpassFilter(highHz: 3, order: 8)]);
    });

    testWidgets('the overflow menu has the same menu and form', (tester) async {
      final l10n = await pumpInWindow(
        tester,
        FakeWindow(),
        control(const NoFilter(), more: true),
        size: const Size(1194, 834),
      );
      await tester.tap(find.text('More'));
      await tester.pump();
      await tester.tap(find.text(l10n.waveToolbarFilter));
      await tester.pump();
      await tester.tap(find.text(l10n.waveFilterCustom));
      await tester.pump();
      await tester.tap(find.text(l10n.waveFilterApply));
      await tester.pump();
      expect(chosen, [const BandpassFilter(lowHz: 1, highHz: 10)]);
      expect(find.text(l10n.waveToolbarFilter), findsNothing);
    });

    for (final (name, size) in testSizes) {
      for (final language in AppLanguage.values) {
        testWidgets('fits $name in ${language.name}', (tester) async {
          await pumpInWindow(
            tester,
            FakeWindow(),
            control(const BandpassFilter(lowHz: 0.25, highHz: 12.5, order: 20)),
            size: size,
            language: language,
          );
          await tester.tap(find.byType(FilterControl));
          await tester.pump();
          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
