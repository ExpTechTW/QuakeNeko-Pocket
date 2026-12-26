import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';
import 'settings_harness.dart';

void main() {
  Future<AppLocalizations> open(WidgetTester tester, FakeWindow window) =>
      pumpSettings(tester, window, section: SettingsSection.shortcuts);

  FakeWindow changed() => FakeWindow(
    stored: {
      'keybindings': {
        'overrides': {
          'global.goto': {'key': 'j', 'mod': true},
        },
      },
    },
  );

  List<Object?> sent(FakeWindow window) => [
    for (final cmd in configCommands(window, 'set'))
      if (cmd['section'] == 'keybindings') (cmd['patch']! as Map)['overrides'],
  ];

  /// The box of the row called [label], which reads its keys aloud.
  Finder box(String label) => find.byWidgetPredicate(
    (widget) =>
        widget is QnPressable &&
        (widget.semanticLabel?.startsWith('$label: ') ?? false),
  );

  testSectionFits(SettingsSection.shortcuts, prepare: changed);

  testWidgets('a tap records the next key, and the store has it by its id', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await open(tester, window);
    expect(find.text(l10n.inputKeyboardOnly), findsOneWidget);

    await tapOn(tester, box(l10n.keysFilter));
    expect(find.text(l10n.keysRecording), findsOneWidget);
    // Neither on its own is a key.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(find.text(l10n.keysRecording), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyB, character: 'B');
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pumpAndSettle();

    expect(find.text(l10n.keysRecording), findsNothing);
    expect(sent(window), [
      {
        'wave.filter': {'key': 'b', 'shift': true},
      },
    ]);
    expect(find.byType(QnDot), findsOneWidget);

    // Its own key again is no change, and nothing is left of it.
    await tapOn(tester, box(l10n.keysFilter));
    await tester.sendKeyEvent(LogicalKeyboardKey.keyF, character: 'f');
    await tester.pumpAndSettle();
    expect(sent(window).last, isEmpty);
    expect(find.byType(QnDot), findsNothing);
  });

  testWidgets('the keys that move the focus can be recorded too', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await open(tester, window);
    await tapOn(tester, box(l10n.keysLive));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab, character: '\t');
    await tester.pumpAndSettle();
    expect(sent(window), [
      {
        'wave.live': {'key': 'Tab'},
      },
    ]);
  });

  testWidgets('a key that is taken is refused, and the next one is heard', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await open(tester, window);
    await tapOn(tester, box(l10n.keysPickP));
    await tester.sendKeyEvent(LogicalKeyboardKey.keyS, character: 's');
    await tester.pumpAndSettle();
    expect(
      find.text(l10n.keysConflict(key: 'S', action: l10n.keysPickS)),
      findsOneWidget,
    );
    expect(sent(window), isEmpty);

    await tester.sendKeyEvent(LogicalKeyboardKey.keyQ, character: 'q');
    await tester.pumpAndSettle();
    expect(sent(window), hasLength(1));
    expect(
      find.text(l10n.keysConflict(key: 'S', action: l10n.keysPickS)),
      findsNothing,
    );
  });

  testWidgets('Esc and a second tap leave the recording', (tester) async {
    final window = FakeWindow();
    final l10n = await open(tester, window);
    await tapOn(tester, box(l10n.keysUndo));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text(l10n.keysRecording), findsNothing);

    await tapOn(tester, box(l10n.keysUndo));
    await tapOn(tester, box(l10n.keysUndo));
    expect(find.text(l10n.keysRecording), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyB, character: 'b');
    await tester.pumpAndSettle();
    expect(sent(window), isEmpty);
  });

  for (final all in [false, true]) {
    testWidgets('${all ? 'all go' : 'one goes'} back to its own key', (
      tester,
    ) async {
      final window = changed();
      final l10n = await open(tester, window);
      expect(find.byType(QnDot), findsOneWidget);
      await tapOn(
        tester,
        all
            ? find.text(l10n.keysResetAll)
            : find.bySemanticsLabel(l10n.keysResetOne),
      );
      expect(sent(window), [isEmpty]);
      expect(find.byType(QnDot), findsNothing);
      // With nothing changed the button is off, and says so.
      await tapOn(tester, find.text(l10n.keysResetAll));
      expect(sent(window), hasLength(1));
      await tester.pumpAndSettle(const Duration(seconds: 5));
    });
  }
}
