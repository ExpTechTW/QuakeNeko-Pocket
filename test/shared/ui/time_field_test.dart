import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import 'pump.dart';

// 2026-11-10 03:43:20 UTC, 11:43:20 in Taipei.
const double t = 1794282200;

void main() {
  late List<(double, TimeFieldVia)> commits;
  late TimeFieldController field;
  final l10n = lookupAppLocalizations(const Locale('en'));

  setUp(() {
    commits = [];
    field = TimeFieldController(
      now: () => t + 3600,
      value: t,
      offsetSeconds: 8 * 3600,
      limits: const TimeLimits(min: t - 600, max: t + 600),
      onCommit: (epoch, {required via, required now}) =>
          commits.add((epoch, via)),
    );
    addTearDown(field.dispose);
  });

  Future<void> pump(WidgetTester tester) => pumpUi(
    tester,
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 280,
          child: TimeField(controller: field, label: 'Start'),
        ),
        const SizedBox(height: 40),
        const Text('Elsewhere'),
      ],
    ),
  );

  testWidgets('shows the time in the zone it names, and selects it whole', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('2026-11-10 11:43:20'), findsOneWidget);
    expect(find.text('UTC+8'), findsOneWidget);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    final text = tester.widget<TextField>(find.byType(TextField)).controller!;
    expect(text.selection.textInside(text.text), '2026-11-10 11:43:20');
  });

  testWidgets('the done key commits; a refused entry stays to be corrected', (
    tester,
  ) async {
    await pump(tester);
    await tester.enterText(find.byType(TextField), 'noon');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(commits, isEmpty);
    expect(find.text(l10n.topGotoInvalid), findsOneWidget);
    expect(find.text('noon'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '11:45');
    await tester.pump();
    expect(find.text(l10n.topGotoInvalid), findsNothing);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(commits, [(t + 100, TimeFieldVia.enter)]);
  });

  testWidgets('leaving the field commits, and an untouched one does not', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    await tester.tap(find.text('Elsewhere'));
    await tester.pump();
    expect(commits, isEmpty);
    await tester.enterText(find.byType(TextField), '11:40');
    await tester.tap(find.text('Elsewhere'));
    await tester.pump();
    expect(commits, [(t - 200, TimeFieldVia.blur)]);
  });

  testWidgets('Escape drops the edit, and the blur after it commits nothing', (
    tester,
  ) async {
    await pump(tester);
    await tester.enterText(find.byType(TextField), '11:40');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(find.text('2026-11-10 11:43:20'), findsOneWidget);
    await tester.tap(find.text('Elsewhere'));
    await tester.pump();
    expect(commits, isEmpty);
  });

  testWidgets('a snap moves the entry into the data and keeps the focus', (
    tester,
  ) async {
    await pump(tester);
    await tester.enterText(find.byType(TextField), '12:30');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.text(l10n.topGotoOutOfRange), findsOneWidget);
    await tester.tap(find.text(l10n.topGotoSnap));
    await tester.pump();
    expect(find.text('2026-11-10 11:53:20'), findsOneWidget);
    expect(commits, isEmpty);
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isTrue,
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(commits, [(t + 600, TimeFieldVia.enter)]);
  });

  testWidgets('follows its value while nobody types', (tester) async {
    await pump(tester);
    field.follow(value: t + 60, offsetSeconds: 0);
    await tester.pump();
    expect(find.text('2026-11-10 03:44:20'), findsOneWidget);
    expect(find.text('UTC'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '04:');
    field.follow(value: t + 120, offsetSeconds: 0);
    await tester.pump();
    expect(find.text('04:'), findsOneWidget);
  });
}
