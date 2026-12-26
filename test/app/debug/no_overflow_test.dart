import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/debug/gallery_page.dart';
import 'package:quakeneko_pocket/app/debug/shell_demo_page.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// Every component and the shell on every kind of screen, with large text.
/// An overflow is an exception in a test, so there is nothing else to expect.
///
/// The test font is wider than any real one: a label that fits here fits.
void main() {
  const sizes = [
    // The narrowest phone upright, and a third of a tablet.
    Size(320, 568),
    Size(568, 320),
    Size(667, 375),
    Size(844, 390),
    Size(874, 402),
    Size(1194, 834),
    Size(1366, 1024),
    Size(402, 874),
    Size(1024, 1366),
  ];

  Future<void> pump(
    WidgetTester tester,
    Widget page,
    Size size,
    double textScale,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // A page of its own each time: its state must not outlive its size.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      MaterialApp(
        theme: qnThemeData(brightness: Brightness.dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLanguage.locales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: page,
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }

  for (final density in Density.values) {
    for (final textScale in [1.0, 1.3]) {
      final name = '${density.name} at text scale $textScale';

      testWidgets('the gallery, $name', (tester) async {
        for (final size in sizes) {
          await pump(tester, GalleryPage(density: density), size, textScale);
          expect(tester.takeException(), isNull, reason: 'top at $size');
          final list = find.byType(Scrollable).first;
          for (var i = 0; i < 12; i++) {
            await tester.drag(list, const Offset(0, -400), warnIfMissed: false);
            await tester.pump(const Duration(milliseconds: 50));
            expect(tester.takeException(), isNull, reason: 'page $i at $size');
          }
        }
      });

      testWidgets('the shell, $name', (tester) async {
        for (final size in sizes) {
          for (final initial in [
            WorkspaceState.monitor(folded: true),
            WorkspaceState.monitor(),
            WorkspaceState.monitor()
                .setLeft(tab: LeftTab.channels)
                .setArmed(PickPhase.p),
            WorkspaceState.monitor(folded: true).openModal(
              const WorkspaceModal.confirm(ConfirmAction.clearWorkspace()),
            ),
          ]) {
            for (final review in [false, true]) {
              await pump(
                tester,
                ShellDemoPage(
                  density: density,
                  initial: initial,
                  review: review,
                ),
                size,
                textScale,
              );
              expect(
                tester.takeException(),
                isNull,
                reason: '$size, review: $review, ${initial.left}',
              );
            }
          }
        }
      });
    }
  }
}
