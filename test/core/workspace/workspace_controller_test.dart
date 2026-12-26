import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

void main() {
  late double now;
  late Duration elapsed;
  late WorkspaceController page;
  late int calls;

  setUp(() {
    now = 1000000;
    elapsed = Duration.zero;
    calls = 0;
    page = WorkspaceController(
      initial: WorkspaceState.monitor(),
      now: () => now,
      elapsed: () => elapsed,
    )..addListener(() => calls += 1);
  });

  tearDown(() => page.dispose());

  test('listeners hear real changes only', () {
    page
      ..setArmed(null)
      ..setArmed(PickPhase.s)
      ..setArmed(PickPhase.s);
    expect(calls, 1);
    expect(page.state.armed, PickPhase.s);
  });

  test('a slice fires for its own part and lets go when unused', () {
    final cursor = page.slice((s) => s.cursor);
    var heard = 0;
    void listener() => heard += 1;
    cursor.addListener(listener);
    page.setArmed(PickPhase.p);
    expect(heard, 0);
    page.setCursor(const Cursor(t: 5));
    expect(heard, 1);
    expect(cursor.value, const Cursor(t: 5));
    cursor.removeListener(listener);
    page.setCursor(null);
    expect(heard, 1);
  });

  test('actions use the injected clock', () {
    page.pan(-panStep);
    expect(page.state.window, FixedWindow(now - 720, now - 120));
    page.goLive();
    expect(page.isLive, isTrue);
    expect(page.edges, (t0: now - 600, t1: now));
    now += 10;
    expect(page.edges, (t0: now - 600, t1: now));
  });

  test('the startup span is taken only while the window is untouched', () {
    final first = page.state.window;
    page.seedLiveSpan(1800, untouched: first);
    expect(page.state.window, const LiveWindow(1800));
    page.seedLiveSpan(60, untouched: first);
    expect(page.state.window, const LiveWindow(1800));
  });

  group('a drag', () {
    test('into the past fixes the window, once for the history', () {
      page.beginGesture(focal: 0.5)
        ..dragTo(0.6)
        ..dragTo(0.7)
        ..end();
      expect(page.state.window, FixedWindow(now - 720, now - 120));
      expect(page.state.history, const [LiveWindow(600)]);
    });

    test('later leaves a live window live', () {
      page.beginGesture(focal: 0.5)
        ..dragTo(0.4)
        ..end();
      expect(page.isLive, isTrue);
      expect(page.state.history, isEmpty);
    });

    test('may show the future while it lasts, never after', () {
      page.setWindow(FixedWindow(now - 200, now - 100));
      final drag = page.beginGesture(focal: 1)..dragTo(-0.5);
      expect(page.state.window, FixedWindow(now - 50, now + 50));
      drag.end();
      expect(page.state.window, FixedWindow(now - 100, now));
      expect(page.state.history, hasLength(1));
    });

    test('cancelled puts the window back', () {
      page.beginGesture(focal: 0.5)
        ..dragTo(0.9)
        ..cancel();
      expect(page.state.window, const LiveWindow(600));
    });
  });

  group('a pinch', () {
    test('keeps a live window live', () {
      page.beginGesture(focal: 0.2)
        ..scaleTo(2, 0.2)
        ..end();
      expect(page.state.window, const LiveWindow(300));
      expect(page.state.history, const [LiveWindow(600)]);
    });

    test('keeps the time under the fingers of a fixed window', () {
      page.setWindow(FixedWindow(now - 1000, now - 900));
      page.beginGesture(focal: 0.25)
        ..scaleTo(2, 0.25)
        ..end();
      expect(page.state.window, FixedWindow(now - 987.5, now - 937.5));
    });

    test('moves the window with the fingers', () {
      page.setWindow(FixedWindow(now - 1000, now - 900));
      page.beginGesture(focal: 0.5).scaleTo(1, 0.6);
      expect(page.state.window, FixedWindow(now - 1010, now - 910));
    });

    test('never ends after now, and ignores a scale that is none', () {
      page.setWindow(FixedWindow(now - 100, now));
      final pinch = page.beginGesture(focal: 0.5)
        ..scaleTo(0, 0.5)
        ..scaleTo(double.nan, 0.5);
      expect(page.state.window, FixedWindow(now - 100, now));
      pinch.scaleTo(0.5, 0.5);
      expect(page.state.window, FixedWindow(now - 200, now));
    });
  });

  test('a finger landing beside the first continues the same step', () {
    page.beginGesture(focal: 0.5)
      ..dragTo(0.6)
      ..end();
    elapsed += const Duration(milliseconds: 100);
    page.beginGesture(focal: 0.5)
      ..scaleTo(2, 0.5)
      ..end();
    expect(page.state.history, hasLength(1));
    elapsed += const Duration(milliseconds: 500);
    page.beginGesture(focal: 0.5)
      ..scaleTo(2, 0.5)
      ..end();
    expect(page.state.history, hasLength(2));
  });
}
