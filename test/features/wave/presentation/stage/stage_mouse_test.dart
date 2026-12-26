/// The wave stage under a mouse and a trackpad: the desktop's `WaveStage.tsx`
/// and `RowLabel.tsx`. That fingers still do what they did is
/// `wave_stage_test.dart`'s.
library;

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_menus.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/wave_stage.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../../core/engine/notices.dart';
import '../../../../support/window_harness.dart';
import '../../support.dart';

void main() {
  late List<String> calls;
  setUp(() => calls = []);

  final stage = find.byType(WaveStage);

  /// The stage of `wave_stage_test.dart`: 120 s on a plot 732 wide beside
  /// labels of 112, and six rows of some 59 each.
  Future<AppLocalizations> pump(
    WidgetTester tester,
    FakeWindow window, {
    Widget? over,
  }) async {
    final l10n = await pumpInWindow(
      tester,
      window,
      Material(
        child: Stack(
          fit: StackFit.expand,
          children: [
            WaveStage(
              links: WaveLinks(
                onOpenHelicorder: (nslc) => calls.add('heli $nslc'),
                onOpenChannel: (_) {},
                onOpenAnalysis: (_, _, _) {},
                onAnalyzeWindow: (_, _) {},
              ),
            ),
            ?over,
          ],
        ),
      ),
    );
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 2));
    });
    return l10n;
  }

  FakeWindow desk({int? rowPx}) {
    final window = FakeWindow(
      mode: WindowMode.desk,
      stored: {
        if (rowPx != null) 'display': {'row_height_px': rowPx},
      },
    );
    showWaves(window);
    window.scope.workspace.setWindow(const FixedWindow(0, 120));
    return window;
  }

  Offset at(double time, int index) =>
      Offset(112 + time / 120 * 732, (index + 0.5) * 59);

  Offset label(int index) => Offset(50, (index + 0.5) * 59);

  List<Map<Object?, Object?>> commands(FakeWindow window) => [
    for (final (name, args) in window.engine.calls)
      if (name == 'event_command') args['cmd']! as Map<Object?, Object?>,
  ];

  /// A mouse that is somewhere over the rows.
  Future<TestGesture> mouse(WidgetTester tester, Offset at) async {
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: at);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(at);
    await tester.pump();
    return mouse;
  }

  Future<void> click(WidgetTester tester, TestGesture mouse, Offset at) async {
    await mouse.down(at);
    await mouse.up();
    await tester.pump();
  }

  /// A click of the second button, and the mouse that did it.
  Future<TestGesture> menuAt(WidgetTester tester, Offset at) async {
    final mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryMouseButton,
    );
    await mouse.addPointer(location: at);
    await click(tester, mouse, at);
    await tester.pumpAndSettle();
    return mouse;
  }

  Future<void> wheel(WidgetTester tester, Offset at, Offset delta) async {
    final pointer = TestPointer(90, PointerDeviceKind.mouse)..hover(at);
    await tester.sendEventToBinding(pointer.scroll(delta));
    await tester.pump();
  }

  Future<void> holding(
    WidgetTester tester,
    LogicalKeyboardKey key,
    Future<void> Function() act,
  ) async {
    await tester.sendKeyDownEvent(key);
    await act();
    await tester.sendKeyUpEvent(key);
  }

  MouseCursor? cursorOf() =>
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1);

  group('a wheel', () {
    FixedWindow shown(FakeWindow window) =>
        window.scope.workspace.state.window as FixedWindow;

    testWidgets('scrolls the rows, and moves the time with Shift', (
      tester,
    ) async {
      final window = desk(rowPx: 180);
      await pump(tester, window);
      final list = tester.state<ScrollableState>(find.byType(Scrollable).first);
      await wheel(tester, const Offset(500, 100), const Offset(0, 60));
      expect(list.position.pixels, 60);
      expect(shown(window), const FixedWindow(0, 120));

      await holding(
        tester,
        LogicalKeyboardKey.shiftLeft,
        () => wheel(tester, const Offset(500, 100), const Offset(0, -73.2)),
      );
      expect(shown(window).t0, closeTo(-12, 0.01));
      expect(shown(window).t1, closeTo(108, 0.01));
      expect(list.position.pixels, 60);
    });

    testWidgets('moves the time with the sideways way of it', (tester) async {
      final window = desk();
      await pump(tester, window);
      await wheel(tester, at(60, 0), const Offset(-73.2, 5));
      expect(shown(window).t0, closeTo(-12, 0.01));
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

    testWidgets('that is tilted left on Android goes back', (tester) async {
      final window = desk();
      await pump(tester, window);
      // The engine turns the sign of Android's own axis round.
      await wheel(tester, at(60, 0), const Offset(73.2, 0));
      expect(shown(window).t0, closeTo(-12, 0.01));
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));

    testWidgets('zooms around the pointer with ⌘ or Ctrl', (tester) async {
      for (final key in [
        LogicalKeyboardKey.metaLeft,
        LogicalKeyboardKey.controlLeft,
      ]) {
        final window = desk(rowPx: 180);
        await pump(tester, window);
        await holding(
          tester,
          key,
          () => wheel(tester, at(30, 0), const Offset(0, -100)),
        );
        final FixedWindow(:t0, :t1) = shown(window);
        // exp(-100 × 0.004) of the span, and 30 s where it was.
        expect(t1 - t0, closeTo(120 * 0.67032, 0.01));
        expect((30 - t0) / (t1 - t0), closeTo(0.25, 1e-6));
        final list = tester.state<ScrollableState>(
          find.byType(Scrollable).first,
        );
        expect(list.position.pixels, 0);
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('is one step back for one burst', (tester) async {
      final window = desk();
      await pump(tester, window);
      final workspace = window.scope.workspace;
      final entries = workspace.state.history.length;
      for (var i = 0; i < 4; i++) {
        await holding(
          tester,
          LogicalKeyboardKey.shiftLeft,
          () => wheel(tester, at(60, 0), const Offset(0, -20)),
        );
      }
      expect(workspace.state.history, hasLength(entries + 1));
      workspace.back();
      expect(shown(window), const FixedWindow(0, 120));
    });

    testWidgets('leaves a live window live unless it goes back', (
      tester,
    ) async {
      final window = FakeWindow();
      showWaves(window);
      final workspace = window.scope.workspace
        ..setWindow(const LiveWindow(120));
      await pump(tester, window);
      Future<void> sideways(double dy) => holding(
        tester,
        LogicalKeyboardKey.shiftLeft,
        () => wheel(tester, at(60, 2), Offset(0, dy)),
      );
      await sideways(50);
      expect(workspace.state.window, const LiveWindow(120));
      await holding(
        tester,
        LogicalKeyboardKey.metaLeft,
        () => wheel(tester, at(60, 2), const Offset(0, 100)),
      );
      expect((workspace.state.window as LiveWindow).spanS, closeTo(179, 0.1));
      await sideways(-50);
      expect(workspace.state.window, isA<FixedWindow>());
    });
  });

  group('a trackpad', () {
    Future<TestGesture> fingers(WidgetTester tester, Offset at) async {
      final pad = await tester.createGesture(kind: PointerDeviceKind.trackpad);
      await pad.panZoomStart(at);
      return pad;
    }

    FixedWindow shown(FakeWindow window) =>
        window.scope.workspace.state.window as FixedWindow;

    testWidgets('moves the time with two fingers sideways', (tester) async {
      final window = desk();
      await pump(tester, window);
      final pad = await fingers(tester, at(60, 0));
      await pad.panZoomUpdate(at(60, 0), pan: const Offset(12, 0));
      await pad.panZoomUpdate(at(60, 0), pan: const Offset(12 + 73.2, 0));
      await pad.panZoomEnd();
      await tester.pump();
      // The page goes with the fingers: what was before comes in on the left.
      expect(shown(window).t0, closeTo(-12, 0.01));
    });

    testWidgets('scrolls the rows with two fingers up', (tester) async {
      final window = desk(rowPx: 180);
      await pump(tester, window);
      final pad = await fingers(tester, const Offset(500, 100));
      for (var i = 1; i <= 5; i++) {
        await pad.panZoomUpdate(
          const Offset(500, 100),
          pan: Offset(2, -30.0 * i),
        );
      }
      await tester.pump();
      final list = tester.state<ScrollableState>(find.byType(Scrollable).first);
      expect(list.position.pixels, greaterThan(100));
      expect(shown(window), const FixedWindow(0, 120));
      await pad.panZoomEnd();
      await tester.pumpAndSettle();
    });

    testWidgets('zooms around the pointer with a pinch', (tester) async {
      final window = desk();
      await pump(tester, window);
      final pad = await fingers(tester, at(30, 0));
      await pad.panZoomUpdate(at(30, 0), scale: 1.1);
      await pad.panZoomUpdate(at(30, 0), scale: 2.2);
      await pad.panZoomEnd();
      await tester.pump();
      final FixedWindow(:t0, :t1) = shown(window);
      expect(t1 - t0, closeTo(60, 0.01));
      expect((30 - t0) / (t1 - t0), closeTo(0.25, 1e-6));
    });
  });

  testWidgets('the crosshair goes with the pointer and leaves with it', (
    tester,
  ) async {
    final window = desk();
    await pump(tester, window);
    final workspace = window.scope.workspace;
    final pointer = await mouse(tester, at(60, 0));
    expect(workspace.state.cursor!.t, closeTo(60, 0.01));
    expect(workspace.state.cursor!.nslc, waveRows[0]);
    expect(cursorOf(), SystemMouseCursors.basic);
    await pointer.moveTo(at(60, 5));
    await tester.pump();
    expect(workspace.state.cursor!.t, isNaN);
    await pointer.moveTo(label(1));
    await tester.pump();
    expect(workspace.state.cursor, isNull);
    expect(cursorOf(), SystemMouseCursors.grab);
    expect(workspace.state.selection, isEmpty);
  });

  testWidgets('a click selects one row, ⌘ adds and Shift extends', (
    tester,
  ) async {
    final window = desk();
    await pump(tester, window);
    final workspace = window.scope.workspace..setSelectedPick('p1');
    final pointer = await mouse(tester, at(60, 1));
    await click(tester, pointer, at(60, 1));
    expect(workspace.state.selection, [waveRows[1]]);
    expect(workspace.state.selectedPick, isNull);
    await holding(
      tester,
      LogicalKeyboardKey.metaLeft,
      () => click(tester, pointer, at(60, 3)),
    );
    expect(workspace.state.selection, [waveRows[1], waveRows[3]]);
    await click(tester, pointer, at(60, 0));
    await holding(
      tester,
      LogicalKeyboardKey.shiftLeft,
      () => click(tester, pointer, at(60, 2)),
    );
    expect(workspace.state.selection, waveRows.sublist(0, 3));
  });

  testWidgets('a drag draws a box, and does not move the time', (tester) async {
    final window = desk();
    await pump(tester, window);
    final workspace = window.scope.workspace;
    final pointer = await mouse(tester, at(24, 0));
    await pointer.down(at(24, 0));
    await pointer.moveTo(at(48, 1));
    await tester.pump();
    expect(workspace.state.window, const FixedWindow(0, 120));
    await pointer.up();
    await tester.pump();
    final FixedWindow(:t0, :t1) = workspace.state.window as FixedWindow;
    expect(t0, closeTo(24, 0.01));
    expect(t1, closeTo(48, 0.01));
    workspace.back();

    // Three pixels are a click that slipped.
    await pointer.down(at(24, 0));
    await pointer.moveBy(const Offset(3, 0));
    await pointer.up();
    expect(workspace.state.window, const FixedWindow(0, 120));
    expect(workspace.state.selection, [waveRows[0]]);

    // Esc leaves it, and letting go then does nothing.
    await pointer.down(at(24, 2));
    await pointer.moveTo(at(48, 2));
    expect(tester.state<WaveStageState>(stage).cancelTouch(), isTrue);
    await pointer.up();
    expect(workspace.state.window, const FixedWindow(0, 120));
    expect(workspace.state.selection, [waveRows[0]]);
    expect(tester.state<WaveStageState>(stage).cancelTouch(), isFalse);
  });

  testWidgets('⌥ and the middle button drag the time', (tester) async {
    final window = desk();
    await pump(tester, window);
    final workspace = window.scope.workspace;
    final pointer = await mouse(tester, at(60, 0));
    await holding(tester, LogicalKeyboardKey.altLeft, () async {
      await pointer.down(at(60, 0));
      await pointer.moveBy(const Offset(73.2, 0));
      await tester.pump();
      expect(cursorOf(), SystemMouseCursors.grabbing);
      await pointer.up();
    });
    expect((workspace.state.window as FixedWindow).t0, closeTo(-12, 0.01));

    final middle = await tester.startGesture(
      at(60, 0),
      kind: PointerDeviceKind.mouse,
      buttons: kMiddleMouseButton,
    );
    await middle.moveBy(const Offset(-73.2, 0));
    await middle.up();
    expect((workspace.state.window as FixedWindow).t0, closeTo(0, 0.01));
  });

  group('a pick', () {
    testWidgets('is pointed at within 8 px, for the keys too', (tester) async {
      final window = desk();
      await pump(tester, window);
      final state = tester.state<WaveStageState>(stage);
      final pointer = await mouse(tester, at(30, 1) + const Offset(-10, 0));
      expect(state.pointedPick, isNull);
      await pointer.moveTo(at(30, 1) + const Offset(-7, 0));
      await tester.pump();
      expect(state.pointedPick, 'p1');
      expect(cursorOf(), SystemMouseCursors.resizeLeftRight);
      expect(window.scope.workspace.state.selectedPick, isNull);
    });

    testWidgets('is dragged without being selected first', (tester) async {
      final window = desk();
      await pump(tester, window);
      final pointer = await mouse(tester, at(30, 0));
      await pointer.down(at(30, 0));
      await pointer.moveTo(at(40, 0));
      await tester.pump();
      expect(find.byType(RawMagnifier), findsNothing);
      expect(find.textContaining('(+10.00s)', findRichText: true), findsOne);
      await pointer.up();
      await tester.pump();
      final command = commands(window).single;
      expect(command['type'], 'move_pick');
      expect(command['time'], closeTo(40, 0.01));
      expect(window.scope.workspace.state.selectedPick, 'p1');
      expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
    });

    testWidgets('is selected by a click, with its row', (tester) async {
      final window = desk();
      await pump(tester, window);
      final pointer = await mouse(tester, at(30, 1));
      await click(tester, pointer, at(30, 1));
      expect(window.scope.workspace.state.selectedPick, 'p1');
      expect(window.scope.workspace.state.selection, [waveRows[1]]);
      expect(commands(window), isEmpty);
    });

    testWidgets('has its menu on the second button, and stays pointed at', (
      tester,
    ) async {
      final window = desk();
      final l10n = await pump(tester, window);
      final state = tester.state<WaveStageState>(stage);
      final pointer = await menuAt(tester, at(30, 0));
      await pointer.moveTo(at(100, 2));
      await tester.pumpAndSettle();
      expect(find.text(l10n.waveWeight), findsOneWidget);
      expect(window.scope.workspace.state.selectedPick, isNull);
      expect(state.pointedPick, 'p1');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text(l10n.waveWeight), findsNothing);
      expect(state.pointedPick, isNull);
    });
  });

  testWidgets('the second button opens the menu of a row, again elsewhere', (
    tester,
  ) async {
    final window = desk();
    final l10n = await pump(tester, window);
    var button = await menuAt(tester, at(60, 1));
    expect(find.text('NACB BHN'), findsOneWidget);
    await button.removePointer();
    button = await menuAt(tester, label(3));
    await button.removePointer();
    expect(find.text('NACB BHN'), findsNothing);
    expect(find.text('SSLB BHZ'), findsOneWidget);
    expect(window.scope.workspace.state.selection, isEmpty);
    // A click beside it closes it, and does nothing else.
    final pointer = await mouse(tester, at(100, 0));
    await click(tester, pointer, at(100, 0));
    await tester.pumpAndSettle();
    expect(find.text('SSLB BHZ'), findsNothing);
    expect(find.text(l10n.wavePlaceP), findsNothing);
    expect(window.scope.workspace.state.selection, isEmpty);
  });

  testWidgets('a click that closes a panel over the waves does only that', (
    tester,
  ) async {
    final window = desk();
    var closed = 0;
    await pump(
      tester,
      window,
      over: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => closed++,
      ),
    );
    final pointer = await mouse(tester, at(60, 1));
    await click(tester, pointer, at(60, 1));
    expect(closed, 1);
    expect(window.scope.workspace.state.selection, isEmpty);
    // A drag goes through to the waves.
    await pointer.down(at(50, 1));
    await pointer.moveTo(at(60, 1));
    await pointer.moveTo(at(100, 1));
    await pointer.up();
    await tester.pump();
    expect(closed, 1);
    final zoomed = window.scope.workspace.state.window as FixedWindow;
    expect(zoomed.t0, closeTo(50, 0.1));
    expect(zoomed.span, closeTo(50, 0.1));
  });

  testWidgets('an armed phase goes to where the button goes down', (
    tester,
  ) async {
    final window = desk();
    final l10n = await pump(tester, window);
    final workspace = window.scope.workspace;
    final pointer = await mouse(tester, at(10, 4));
    workspace.setArmed(PickPhase.s);
    await tester.pump();
    await tester.pump();
    // The pointer did not move: what it stands on changed.
    expect(cursorOf(), SystemMouseCursors.forbidden);
    expect(find.text(l10n.waveNoTime), findsOneWidget);
    await click(tester, pointer, at(10, 4));
    expect(commands(window), isEmpty);
    await pointer.moveTo(at(50, 0));
    await tester.pump();
    expect(cursorOf(), SystemMouseCursors.precise);
    await pointer.down(at(50, 0));
    await tester.pump();
    final command = commands(window).single;
    expect(command['type'], 'place_pick');
    expect(command['time'], closeTo(50, 0.01));
    await pointer.up();
    expect(workspace.state.armed, isNull);
  });

  testWidgets('a job that runs is said beside a pick', (tester) async {
    final window = desk();
    final l10n = await pump(tester, window);
    window.engine.addNotice(
      notice('event', {
        'event': {...eventView(), 'pending': 'locate'},
      }),
    );
    await tester.pump();
    final pointer = await mouse(tester, at(30, 0));
    expect(find.text(l10n.eventsBusy), findsOneWidget);
    expect(cursorOf(), SystemMouseCursors.progress);
    await pointer.down(at(30, 0));
    await pointer.moveTo(at(40, 0));
    await pointer.up();
    await tester.pump();
    expect(commands(window), isEmpty);
    expect(window.scope.workspace.state.selectedPick, 'p1');
    expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
  });

  group('a label', () {
    testWidgets('is clicked as a row, and opens the helicorder on two', (
      tester,
    ) async {
      final window = desk();
      await pump(tester, window);
      final workspace = window.scope.workspace;
      final pointer = await mouse(tester, label(0));
      await click(tester, pointer, label(0));
      expect(workspace.state.selection, [waveRows[0]]);
      await click(tester, pointer, label(1));
      // The one row, not one more as for a finger.
      expect(workspace.state.selection, [waveRows[1]]);
      expect(calls, isEmpty);
      await click(tester, pointer, label(1));
      expect(calls, ['heli ${waveRows[1]}']);
      await holding(
        tester,
        LogicalKeyboardKey.metaLeft,
        () => click(tester, pointer, label(2)),
      );
      expect(workspace.state.selection, [waveRows[2]]);
    });

    testWidgets('is dragged at once to another place', (tester) async {
      final window = desk();
      await pump(tester, window);
      final pointer = await mouse(tester, label(0));
      await pointer.down(label(0));
      await pointer.moveTo(label(2));
      await tester.pump();
      expect(cursorOf(), SystemMouseCursors.grabbing);
      await pointer.up();
      await tester.pump();
      final rows = window.scope.workspace.state.rows;
      expect(rows.map((row) => row.nslc).take(3), [
        waveRows[1],
        waveRows[2],
        waveRows[0],
      ]);
      expect(window.scope.workspace.state.selection, isEmpty);
    });

    testWidgets('sets the height of the rows with its lower edge', (
      tester,
    ) async {
      final window = desk(rowPx: 60);
      await pump(tester, window);
      final display = window.scope.config.display;
      final pointer = await mouse(tester, const Offset(50, 58));
      expect(cursorOf(), SystemMouseCursors.resizeUpDown);
      await pointer.down(const Offset(50, 58));
      await pointer.moveBy(const Offset(0, 40));
      await tester.pump();
      expect(display.value.rowHeightPx, 60);
      await pointer.up();
      await tester.pumpAndSettle();
      expect(display.value.rowHeightPx, 100);
      expect(window.scope.workspace.state.selection, isEmpty);

      // Twice on it, and the rows share the pane again.
      await pointer.moveTo(const Offset(50, 98));
      await click(tester, pointer, const Offset(50, 98));
      await click(tester, pointer, const Offset(50, 98));
      await tester.pumpAndSettle();
      expect(display.value.rowHeightPx, isNull);
      expect(calls, isEmpty);
    });
  });

  testWidgets('a finger beside the mouse still moves the time', (tester) async {
    final window = desk();
    await pump(tester, window);
    await mouse(tester, at(100, 1));
    final finger = await tester.startGesture(at(60, 0), pointer: 7);
    await finger.moveBy(const Offset(12, 0));
    await finger.moveBy(const Offset(73.2, 0));
    await finger.up();
    await tester.pump();
    final FixedWindow(:t0, :t1) =
        window.scope.workspace.state.window as FixedWindow;
    expect(t0, closeTo(-12, 0.01));
    expect(t1 - t0, closeTo(120, 1e-6));
  });
}
