import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/plot_clock.dart';

import '../../../../core/engine/notices.dart';
import '../../../../support/frames.dart';
import '../../../../support/window_harness.dart';

void main() {
  /// A clock over a fake window, on the test's own time.
  PlotClock clockOf(WidgetTester tester, FakeWindow window) {
    final start = tester.binding.clock.now();
    final clock = PlotClock(
      scope: window.scope,
      vsync: tester,
      elapsed: () => tester.binding.clock.now().difference(start),
    );
    addTearDown(clock.dispose);
    return clock;
  }

  Future<void> link(WidgetTester tester, FakeWindow window, String phase) {
    window.engine.addNotice(
      notice('status', {'source': 'a', 'phase': phase, 'detail': ''}),
    );
    return tester.pump();
  }

  testWidgets('a fixed window stands still', (tester) async {
    final window = FakeWindow();
    window.scope.workspace.setWindow(const FixedWindow(100, 160));
    final clock = clockOf(tester, window)..devicePx = 600;
    expect(clock.value.left, 100);
    expect(clock.value.span, 60);
    var told = 0;
    clock.addListener(() => told++);
    await tester.pump(const Duration(seconds: 10));
    expect(told, 0);
    expect(clock.outage.value, isNull);
    window.scope.workspace.setWindow(const FixedWindow(200, 230));
    expect((clock.value.left, clock.value.span), (200, 30));
    expect(told, 1);
  });

  testWidgets(
    'a live window that gets no frames stops, and says for how long',
    (tester) async {
      final window = FakeWindow();
      await link(tester, window, 'connected');
      window.scope.workspace.setWindow(const LiveWindow(300));
      final clock = clockOf(tester, window)..devicePx = 600;
      window.scope.frames.add(frameOf([], now: 1000, t0: 700, t1: 1000));
      await tester.pump(const Duration(seconds: 2));
      expect(clock.outage.value, isNull);
      expect(clock.value.span, 300);
      await tester.pump(const Duration(milliseconds: 1100));
      expect(clock.outage.value, 3);
      // At the time of the last data, not where the clock would be. Within the
      // device pixel it stopped in, half a second here: the frames' own clock
      // is a real one, and the plot does not move for less.
      expect(clock.value.right, closeTo(1000, 0.5));
      final stopped = clock.value;
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(clock.outage.value, 5);
      expect(clock.value.left, stopped.left);
      window.scope.frames.add(frameOf([], now: 1005, t0: 705, t1: 1005));
      await tester.pump();
      expect(clock.outage.value, isNull);
      expect(clock.value.right, closeTo(1005, 0.6));
    },
  );

  testWidgets('a link that is down stops the plot, whatever frames say', (
    tester,
  ) async {
    final window = FakeWindow();
    await link(tester, window, 'connected');
    window.scope.workspace.setWindow(const LiveWindow(300));
    final clock = clockOf(tester, window)..devicePx = 600;
    window.scope.frames.add(frameOf([], now: 1000, t0: 700, t1: 1000));
    await tester.pump();
    await link(tester, window, 'reconnecting');
    expect(clock.outage.value, 0);
    window.scope.frames.add(frameOf([], now: 1002, t0: 702, t1: 1002));
    await tester.pump(const Duration(seconds: 2));
    expect(clock.outage.value, 2);
    // Within a device pixel, as above.
    expect(clock.value.right, closeTo(1000, 0.5));
    // A fixed window shows data that is there, so nothing is stale about it.
    window.scope.workspace.setWindow(const FixedWindow(700, 1000));
    await tester.pump();
    expect(clock.outage.value, isNull);
    window.scope.workspace.setWindow(const LiveWindow(300));
    await link(tester, window, 'connected');
    expect(clock.outage.value, isNull);
  });

  testWidgets('it draws no more often than the plot moves a pixel', (
    tester,
  ) async {
    final window = FakeWindow();
    await link(tester, window, 'connected');
    window.scope.workspace.setWindow(const LiveWindow(600));
    final clock = clockOf(tester, window)..devicePx = 600;
    window.scope.frames.add(frameOf([], now: 1000, t0: 400, t1: 1000));
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);
    // Ten seconds across: two hundred pixels a second, a ticker's job.
    window.scope.workspace.setWindow(const LiveWindow(3));
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isTrue);
    clock.active = false;
    await tester.pump();
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
