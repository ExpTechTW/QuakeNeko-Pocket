import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import 'pump.dart';

void main() {
  test('a percentage is never 100 before the work is done', () {
    expect(progressPercent(199, 200), 99);
    expect(progressPercent(200, 200), 100);
    expect(progressPercent(1, 3), 33);
    expect(progressPercent(0, 0), isNull);
    expect(progressPercent(double.nan, 5), isNull);
  });

  test('figures say nothing while the total is not known', () {
    final part = ProgressFigures.of(199, 200);
    expect(part.fraction, 199 / 200);
    expect(part.count, '199 / 200');
    expect(part.percent, '99%');
    expect(
      ProgressFigures.of(2, 5, counted: '2 / 5 stations').count,
      '2 / 5 stations',
    );
    final unknown = ProgressFigures.of(0, 0, counted: '0 / 0 stations');
    expect(unknown.fraction, isNull);
    expect(unknown.count, isNull);
    expect(unknown.percent, isNull);
  });

  testWidgets('the bar is as long as the real fraction', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpUi(
      tester,
      const SizedBox(
        width: 200,
        child: QnProgressBar(fraction: 0.375, label: 'Fetching'),
      ),
    );
    await tester.pumpAndSettle();
    final fill = find.descendant(
      of: find.byType(AnimatedFractionallySizedBox),
      matching: find.byType(DecoratedBox),
    );
    expect(tester.getSize(fill).width, 75);
    expect(
      tester.getSemantics(find.byType(QnProgressBar)),
      isSemantics(label: 'Fetching', value: '37%'),
    );
    semantics.dispose();
  });

  testWidgets('a total may be lost and found again', (tester) async {
    for (final fraction in [null, 0.5, null, 0.75, null]) {
      await pumpUi(
        tester,
        SizedBox(
          width: 200,
          child: QnProgressBar(fraction: fraction, label: 'Fetching'),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull);
      expect(
        find.descendant(
          of: find.byType(QnProgressBar),
          matching: find.byType(FadeTransition),
        ),
        fraction == null ? findsOneWidget : findsNothing,
      );
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('an unknown total breathes over the whole track', (tester) async {
    final semantics = tester.ensureSemantics();
    Widget bar(double? fraction) => SizedBox(
      width: 200,
      child: QnProgressBar(fraction: fraction, label: 'Fetching'),
    );
    await pumpUi(tester, bar(null));
    expect(
      find.descendant(
        of: find.byType(QnProgressBar),
        matching: find.byType(FadeTransition),
      ),
      findsOneWidget,
    );
    expect(tester.hasRunningAnimations, isTrue);
    // No value: nobody reported one.
    expect(
      tester.getSemantics(find.byType(QnProgressBar)),
      isSemantics(label: 'Fetching', value: ''),
    );
    // The total arrives, and the breathing ends.
    await pumpUi(tester, bar(0.5));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
    semantics.dispose();
  });

  testWidgets('nothing moves when the system asks for less motion', (
    tester,
  ) async {
    await pumpUi(
      tester,
      const SizedBox(
        width: 200,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            QnProgressBar(fraction: null, label: 'Fetching'),
            QnSpinner(),
          ],
        ),
      ),
      reducedMotion: true,
    );
    await tester.pump();
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('a label is the stage, then the figures', (tester) async {
    await pumpUi(
      tester,
      QnProgressLabel(
        stage: 'Auto-picking',
        figures: ProgressFigures.of(3, 8, counted: '3 / 8 stations'),
      ),
    );
    final x = [
      for (final part in ['Auto-picking', '3 / 8 stations', '38%'])
        tester.getTopLeft(find.text(part)).dx,
    ];
    expect(x, orderedEquals([...x]..sort()));
  });
}
