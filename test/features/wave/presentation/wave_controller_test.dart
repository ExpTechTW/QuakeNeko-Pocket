import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/domain/time_window.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_view.dart';

import '../../../core/engine/fake_engine_hub.dart';
import '../fake_wave_feed.dart';

void main() {
  testWidgets('a frame goes stale only after it is older than 3 s', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);

    expect(harness.controller.isStale, isTrue);
    expect(harness.controller.frameAge, isNull);
    expect(harness.controller.displayLive, isFalse);
    expect(harness.controller.displayFixedT1, isNull);
    expect(harness.controller.connection.phase, ConnectionPhase.connecting);

    await harness.fresh(tester);
    expect(harness.controller.isStale, isFalse);
    expect(harness.controller.displayLive, isTrue);
    expect(harness.controller.displayFixedT1, isNull);

    harness.clock.elapsed = const Duration(seconds: 3);
    var notifies = 0;
    harness.controller.addListener(() => notifies++);
    await tester.pump(const Duration(seconds: 1));
    expect(harness.controller.isStale, isFalse);
    expect(notifies, 0);

    harness.clock.elapsed = const Duration(seconds: 3, microseconds: 1);
    await tester.pump(const Duration(seconds: 1));
    expect(harness.controller.isStale, isTrue);
    expect(notifies, 1);
    expect(harness.controller.displayLive, isFalse);
    expect(harness.controller.displayFixedT1, harness.controller.frame!.now);
    expect(harness.controller.live, isTrue);

    await tester.pump(const Duration(seconds: 4));
    expect(notifies, 1);
  });

  testWidgets('viewport waits for a canvas and then matches the request', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);

    harness.controller.zoom(2);
    harness.controller.zoom(0.5);
    await tester.pump(const Duration(milliseconds: 200));
    expect(_viewports(harness.engine), isEmpty);

    harness.controller.onCanvasSize(
      const WaveCanvasSize(pxWidth: 900, axisPxWidth: 450),
    );
    await tester.pump();

    expect(_viewports(harness.engine), hasLength(1));
    expect(
      _viewports(harness.engine).last,
      _liveRequest(harness.controller.spanS).toJson(),
    );
  });

  testWidgets('ten zooms inside 100 ms send at most two viewports', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    harness.controller.onCanvasSize(
      const WaveCanvasSize(pxWidth: 900, axisPxWidth: 450),
    );
    await tester.pump(const Duration(milliseconds: 100));
    harness.engine.calls.clear();

    for (var i = 0; i < 10; i++) {
      harness.controller.zoom(0.5);
    }
    await tester.pump(const Duration(milliseconds: 100));

    final sends = _viewports(harness.engine);
    expect(sends.length, inInclusiveRange(1, 2));
    expect(harness.controller.live, isTrue);
    expect(harness.controller.spanS, _spanAfterTenHalves());
    final window =
        _viewports(harness.engine).last['window'] as Map<Object?, Object?>;
    expect(window['kind'], 'live');
    expect(window['span_s'], harness.controller.spanS);
  });

  testWidgets('panBy fixes the window and returns to live past now', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    await harness.fresh(tester);
    harness.clock.elapsed = const Duration(seconds: 2);

    final liveRight = harness.controller.frame!.now + 2;
    harness.controller.panBy(10);
    expect(harness.controller.live, isFalse);
    expect(harness.controller.fixedT1, liveRight - 10);

    harness.controller.panBy(-30);
    expect(harness.controller.live, isTrue);
    expect(harness.controller.fixedT1, isNull);
  });

  testWidgets('toggleChannel changes the viewport and keeps a last row', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    harness.controller.onCanvasSize(
      const WaveCanvasSize(pxWidth: 900, axisPxWidth: 450),
    );
    final kept = defaultChannels.first;

    defaultChannels.skip(1).forEach(harness.controller.toggleChannel);
    await tester.pump(const Duration(milliseconds: 200));
    expect(harness.controller.visible, {kept});
    expect(_viewports(harness.engine).last['rows'], hasLength(1));

    harness.controller.toggleChannel(kept);
    expect(harness.controller.visible, {kept});

    harness.controller.toggleChannel(defaultChannels[1]);
    await tester.pump(const Duration(milliseconds: 200));
    expect(harness.controller.visible, {kept, defaultChannels[1]});
    expect(_viewports(harness.engine).last['rows'], hasLength(2));
    // The subscriptions are the engine's: a hidden row stays subscribed.
    expect(
      {for (final (name, _) in harness.engine.calls) name},
      {'set_viewport'},
    );
  });

  testWidgets('an engine that did not start is an error connection', (
    tester,
  ) async {
    final repo = WaveRepository(const UnavailableEngineHub().live);
    final controller = WaveController(FakeWaveFeed(repo), EngineTimeSource());
    addTearDown(controller.dispose);
    await tester.pump();

    expect(controller.connection.phase, ConnectionPhase.error);
    expect(controller.connection.detail, 'engine unavailable');
  });

  testWidgets('a stats notice updates the engine clock', (tester) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    harness.engine.addNotice(
      const EngineNotice(
        type: 'stats',
        data: {
          'now': 10,
          'packets_per_s': 1,
          'ntp': {'synced': true, 'offset_s': 0.25, 'server': 'pool.ntp.org'},
        },
      ),
    );
    await tester.pump();

    expect(harness.time.offset, const Duration(milliseconds: 250));
    expect(harness.time.isSynced, isTrue);
    expect(harness.controller.stats?.ntpOffsetS, 0.25);
  });

  test('dispose stops notifies and closes the repository streams', () async {
    final closed = Completer<void>();
    final engine = FakeEngineWindow();
    final repo = WaveRepository(engine);
    final controller = WaveController(
      FakeWaveFeed(repo, closed),
      EngineTimeSource(),
    );
    var notifies = 0;
    controller.addListener(() => notifies++);

    controller.dispose();
    await closed.future;
    engine.addNotice(
      const EngineNotice(
        type: 'status',
        data: {'phase': 'connected', 'detail': ''},
      ),
    );
    engine.addFrame(_frameBytes());
    await Future<void>.delayed(Duration.zero);

    expect(notifies, 0);
    await expectLater(repo.frames, emitsDone);
    await expectLater(repo.connection, emitsDone);
    await expectLater(repo.stats, emitsDone);
  });
}

final class _Harness {
  _Harness()
    : engine = FakeEngineWindow(),
      time = EngineTimeSource(),
      clock = _ManualClock() {
    repo = WaveRepository(engine);
    controller = WaveController(
      FakeWaveFeed(repo),
      time,
      stopwatch: () => clock,
    );
  }

  final FakeEngineWindow engine;
  final EngineTimeSource time;
  final _ManualClock clock;
  late final WaveRepository repo;
  late final WaveController controller;

  void dispose() => controller.dispose();

  Future<void> fresh(WidgetTester tester) async {
    engine.addNotice(
      const EngineNotice(
        type: 'status',
        data: {'phase': 'connected', 'detail': '8 streams'},
      ),
    );
    engine.addFrame(_frameBytes());
    await tester.pump();
  }
}

final class _ManualClock extends Stopwatch {
  Duration _elapsed = Duration.zero;

  @override
  Duration get elapsed => _elapsed;

  set elapsed(Duration value) => _elapsed = value;

  @override
  void start() {
    _elapsed = Duration.zero;
    super.start();
  }
}

Uint8List _frameBytes() {
  return Uint8List.fromList(
    File('test/fixtures/qnfr/columns_basic.qnfr').readAsBytesSync(),
  );
}

double _spanAfterTenHalves() {
  var span = defaultLiveSpanS;
  for (var i = 0; i < 10; i++) {
    span = clampSpan(span * 0.5);
  }
  return span;
}

ViewportRequest _liveRequest(double spanS) {
  return ViewportRequest(
    id: defaultViewportId,
    rows: defaultChannels,
    window: LiveWindow(spanS),
    pxWidth: 900,
    axisPxWidth: 450,
    utcOffsetSecs: 28800,
    filter: const NoFilter(),
  );
}

/// The specs of every viewport sent so far.
List<Map<String, Object?>> _viewports(FakeEngineWindow engine) => [
  for (final (name, args) in engine.calls)
    if (name == 'set_viewport') args['spec']! as Map<String, Object?>,
];
