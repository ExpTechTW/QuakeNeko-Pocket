import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/keys/key_rules.dart';
import 'package:quakeneko_pocket/app/keys/window_keys.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';

import '../../support/window_harness.dart';

Future<void> press(
  WidgetTester tester,
  LogicalKeyboardKey key, {
  LogicalKeyboardKey? holding,
  String? character,
}) async {
  if (holding != null) await tester.sendKeyDownEvent(holding);
  await tester.sendKeyEvent(key, character: character);
  if (holding != null) await tester.sendKeyUpEvent(holding);
  await tester.pump();
}

void main() {
  List<Object?> events(FakeWindow window) => [
    for (final (command, args) in window.engine.calls)
      if (command == 'event_command') (args['cmd']! as Map)['type'],
  ];

  testWidgets('the desk undoes, redoes, saves and starts an event', (
    tester,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    await pumpInWindow(
      tester,
      window,
      WindowKeys(scope: window.scope, child: const SizedBox.expand()),
    );
    const meta = LogicalKeyboardKey.metaLeft;
    await press(tester, LogicalKeyboardKey.keyZ, holding: meta);
    await press(tester, LogicalKeyboardKey.keyY, holding: meta);
    await press(tester, LogicalKeyboardKey.keyS, holding: meta);
    await press(tester, LogicalKeyboardKey.keyN, holding: meta);
    expect(events(window), ['undo', 'redo', 'save_event', 'new_event']);
  });

  testWidgets('the monitor wall has nothing to undo', (tester) async {
    final window = FakeWindow();
    await pumpInWindow(
      tester,
      window,
      WindowKeys(scope: window.scope, child: const SizedBox.expand()),
    );
    await press(
      tester,
      LogicalKeyboardKey.keyZ,
      holding: LogicalKeyboardKey.controlLeft,
    );
    expect(events(window), isEmpty);
  });

  testWidgets('other keys go to the waves, and none from a text field', (
    tester,
  ) async {
    final window = FakeWindow();
    final keys = <WaveKey>[];
    await pumpInWindow(
      tester,
      window,
      WindowKeys(
        scope: window.scope,
        onWaveKey: (key) {
          keys.add(key);
          return true;
        },
        child: const Scaffold(body: TextField()),
      ),
    );
    await press(tester, LogicalKeyboardKey.keyP, character: 'p');
    expect(keys.single, isA<PlaceKey>());

    await tester.tap(find.byType(TextField));
    await tester.pump();
    await press(tester, LogicalKeyboardKey.keyP, character: 'p');
    expect(keys, hasLength(1));

    // Esc leaves the field, and the next key is the waves' again.
    await press(tester, LogicalKeyboardKey.escape);
    await press(tester, LogicalKeyboardKey.keyP, character: 'p');
    expect(keys, hasLength(2));
  });

  testWidgets('Esc leaves the innermost thing first', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    var dragging = true;
    await pumpInWindow(
      tester,
      window,
      WindowKeys(
        scope: window.scope,
        onEscape: () {
          final was = dragging;
          dragging = false;
          return was;
        },
        child: const SizedBox.expand(),
      ),
    );
    final workspace = window.scope.workspace
      ..setArmed(PickPhase.p)
      ..setSelectedPick('a');
    await press(tester, LogicalKeyboardKey.escape);
    expect(workspace.state.armed, PickPhase.p);
    await press(tester, LogicalKeyboardKey.escape);
    expect(workspace.state.armed, isNull);
    expect(workspace.state.selectedPick, 'a');
    await press(tester, LogicalKeyboardKey.escape);
    expect(workspace.state.selectedPick, isNull);
  });

  testWidgets('a shortcut the user changed works in place of its own', (
    tester,
  ) async {
    final window = FakeWindow(
      mode: WindowMode.desk,
      stored: {
        'keybindings': {
          'overrides': {
            'global.undo': {'key': 'b', 'mod': true},
          },
        },
      },
    );
    var opened = 0;
    await pumpInWindow(
      tester,
      window,
      WindowKeys(
        scope: window.scope,
        onShortcuts: () => opened++,
        child: const SizedBox.expand(),
      ),
    );
    const meta = LogicalKeyboardKey.metaLeft;
    await press(tester, LogicalKeyboardKey.keyZ, holding: meta);
    expect(events(window), isEmpty);
    await press(tester, LogicalKeyboardKey.keyB, holding: meta);
    expect(events(window), ['undo']);
    await press(
      tester,
      LogicalKeyboardKey.slash,
      holding: LogicalKeyboardKey.shiftLeft,
      character: '?',
    );
    expect(opened, 1);
  });

  testWidgets('a page above this one has the keys', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    late BuildContext inside;
    await pumpInWindow(
      tester,
      window,
      WindowKeys(
        scope: window.scope,
        child: Builder(
          builder: (context) {
            inside = context;
            return const SizedBox.expand();
          },
        ),
      ),
    );
    showDialog<void>(context: inside, builder: (_) => const Text('x')).ignore();
    await tester.pumpAndSettle();
    await press(
      tester,
      LogicalKeyboardKey.keyS,
      holding: LogicalKeyboardKey.metaLeft,
    );
    expect(events(window), isEmpty);
  });
}
