import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import 'pump.dart';

void main() {
  group('a disabled control', () {
    const reason = 'There is nothing to undo';

    for (final (name, gesture)
        in <(String, Future<void> Function(WidgetTester, Finder))>[
          ('tap', (tester, finder) => tester.tap(finder)),
          ('long press', (tester, finder) => tester.longPress(finder)),
        ]) {
      testWidgets('tells its reason on a $name', (tester) async {
        await pumpUi(
          tester,
          const QnButton(label: 'Undo', onPressed: null, reason: reason),
        );
        expect(find.text(reason), findsNothing);
        await gesture(tester, find.text('Undo'));
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text(reason), findsOneWidget);
        // It goes away by itself.
        await tester.pump(const Duration(seconds: 4));
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text(reason), findsNothing);
      });
    }

    testWidgets('reads the reason aloud', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpUi(
        tester,
        const QnButton(label: 'Undo', onPressed: null, reason: reason),
      );
      expect(
        tester.getSemantics(find.text('Undo')),
        isSemantics(
          label: 'Undo',
          hint: reason,
          isButton: true,
          hasEnabledState: true,
          isEnabled: false,
        ),
      );
      semantics.dispose();
    });
  });

  testWidgets('an icon says what it does on a long press', (tester) async {
    var pressed = 0;
    await pumpUi(
      tester,
      QnButton.icon(
        icon: Icons.undo,
        tooltip: 'Undo',
        onPressed: () => pressed++,
      ),
    );
    await tester.longPress(find.byIcon(Icons.undo));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Undo'), findsOneWidget);
    expect(pressed, 0);
    await tester.tap(find.byIcon(Icons.undo));
    expect(pressed, 1);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('every control is a finger tall in every density', (
    tester,
  ) async {
    for (final density in Density.values) {
      await pumpUi(
        tester,
        density: density,
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            QnButton(label: 'One', onPressed: () {}),
            QnButton.icon(icon: Icons.undo, tooltip: 'Two', onPressed: () {}),
            QnSegmented<int>(
              segments: const [QnSegment(value: 0, label: 'Three')],
              value: 0,
              onSelected: (_) {},
            ),
            for (final look in QnTabLook.values)
              QnTabs<int>(
                look: look,
                tabs: [QnTab(value: 0, label: look.name)],
                value: 0,
                onSelected: (_) {},
              ),
            QnChip(label: 'Four', onPressed: () {}),
          ],
        ),
      );
      final controls = find.byType(QnPressable);
      expect(controls, findsNWidgets(8));
      for (final element in controls.evaluate()) {
        final size = element.size!;
        expect(size.height, greaterThanOrEqualTo(36), reason: density.name);
        expect(size.width, greaterThanOrEqualTo(36), reason: density.name);
      }
    }
  });

  testWidgets('the keyboard presses the focused control', (tester) async {
    var pressed = 0;
    await pumpUi(
      tester,
      QnButton(label: 'Save', autofocus: true, onPressed: () => pressed++),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(pressed, 2);
  });

  group('segmented', () {
    testWidgets('a choice can carry a mark that its name reads aloud', (
      tester,
    ) async {
      await pumpUi(
        tester,
        QnSegmented<int>(
          segments: const [
            QnSegment(
              value: 0,
              label: 'Auto',
              badge: QnCount('3'),
              semanticLabel: 'Auto, 3',
              tooltip: 'Failed',
            ),
          ],
          value: 0,
          onSelected: (_) {},
        ),
      );
      expect(find.text('3'), findsOneWidget);
      expect(find.bySemanticsLabel('Auto, 3'), findsOneWidget);
      await tester.longPress(find.text('Auto'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Failed'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
    });

    Widget control(int? value, ValueChanged<int> onSelected) =>
        QnSegmented<int>(
          segments: const [
            QnSegment(value: 0, label: 'W'),
            QnSegment(value: 1, label: 'S', reason: 'No spectrogram here'),
            QnSegment(value: 2, label: 'G'),
          ],
          value: value,
          onSelected: onSelected,
        );

    testWidgets('has at most one on, and presses the one that is on again', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      final chosen = <int>[];
      await pumpUi(tester, control(0, chosen.add));
      Matcher on({required bool selected}) => isSemantics(
        isButton: true,
        hasSelectedState: true,
        isSelected: selected,
        isInMutuallyExclusiveGroup: true,
      );
      expect(tester.getSemantics(find.text('W')), on(selected: true));
      expect(tester.getSemantics(find.text('G')), on(selected: false));
      await tester.tap(find.text('W'));
      await tester.tap(find.text('G'));
      expect(chosen, [0, 2]);

      await pumpUi(tester, control(null, chosen.add));
      for (final label in ['W', 'S', 'G']) {
        expect(tester.getSemantics(find.text(label)), on(selected: false));
      }
      semantics.dispose();
    });

    testWidgets('one choice can be disabled, with its reason', (tester) async {
      final chosen = <int>[];
      await pumpUi(tester, control(0, chosen.add));
      await tester.tap(find.text('S'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(chosen, isEmpty);
      expect(find.text('No spectrogram here'), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 5));
    });

    testWidgets('arrows move over what is disabled, and choose nothing', (
      tester,
    ) async {
      final chosen = <int>[];
      await pumpUi(tester, control(0, chosen.add));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(chosen, isEmpty);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(chosen, [2]);
      // One stop for the Tab key: the next one leaves the control.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(chosen, [2, 0]);
    });
  });

  testWidgets('arrows select the tab they land on', (tester) async {
    final selected = <int>[];
    await pumpUi(
      tester,
      QnTabs<int>(
        tabs: const [
          QnTab(value: 0, label: 'Stations'),
          QnTab(value: 1, label: 'Map'),
        ],
        value: 0,
        onSelected: selected.add,
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(selected, [1]);
    await tester.tap(find.text('Stations'));
    expect(selected, [1, 0]);
  });

  test('every status level has a shape of its own', () {
    expect({
      for (final level in StatusLevel.values) level.icon,
    }, hasLength(StatusLevel.values.length));
  });

  testWidgets('a row that is disabled still says why', (tester) async {
    await pumpUi(
      tester,
      const QnListRow(title: 'IU.TATO', reason: 'It sends no data'),
    );
    await tester.longPress(find.text('IU.TATO'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('It sends no data'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });
}
