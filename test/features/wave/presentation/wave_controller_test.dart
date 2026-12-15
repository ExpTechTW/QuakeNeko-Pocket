import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/time_window.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_feed.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_view.dart';

import '../fake_engine_client.dart';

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
    expect(
      harness.engine.calls.where((call) => call == 'setViewport'),
      isEmpty,
    );

    harness.controller.onCanvasSize(
      const WaveCanvasSize(pxWidth: 900, axisPxWidth: 450),
    );
    await tester.pump();

    expect(
      harness.engine.calls.where((call) => call == 'setViewport'),
      hasLength(1),
    );
    expect(
      harness.engine.viewport,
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

    final sends = harness.engine.calls.where((call) => call == 'setViewport');
    expect(sends.length, inInclusiveRange(1, 2));
    expect(harness.controller.live, isTrue);
    expect(harness.controller.spanS, _spanAfterTenHalves());
    final window = harness.engine.viewport!['window'] as Map<Object?, Object?>;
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

  testWidgets('toggleChannel subscribes and will not hide the last row', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    final kept = defaultChannels.first;

    for (final nslc in defaultChannels.skip(1)) {
      await harness.controller.toggleChannel(nslc);
    }
    expect(
      harness.engine.calls.where((call) => call == 'unsubscribeChannels'),
      hasLength(7),
    );
    expect(harness.controller.visible, {kept});

    final before = List<String>.of(harness.engine.calls);
    await harness.controller.toggleChannel(kept);
    expect(harness.engine.calls, before);
    expect(harness.controller.visible, {kept});

    await harness.controller.toggleChannel(defaultChannels[1]);
    expect(harness.engine.subscribed, [defaultChannels[1].code]);
    expect(harness.controller.visible.contains(defaultChannels[1]), isTrue);
  });

  testWidgets('a failed start is an error connection', (tester) async {
    final engine = FakeEngineClient()
      ..connectFailure = StateError('socket down');
    final repo = WaveRepository(engine);
    final controller = WaveController(_Feed(repo), EngineTimeSource());
    addTearDown(controller.dispose);
    await tester.pump();

    await controller.start();

    expect(controller.connection.phase, ConnectionPhase.error);
    expect(controller.connection.detail, 'Bad state: socket down');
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
    final engine = FakeEngineClient();
    final repo = WaveRepository(engine);
    final controller = WaveController(_Feed(repo, closed), EngineTimeSource());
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
    : engine = FakeEngineClient(),
      time = EngineTimeSource(),
      clock = _ManualClock() {
    repo = WaveRepository(engine);
    controller = WaveController(_Feed(repo), time, stopwatch: () => clock);
  }

  final FakeEngineClient engine;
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

final class _Feed implements WaveFeed {
  _Feed(this._repository, [this._closed]);

  final WaveRepository _repository;
  final Completer<void>? _closed;

  @override
  Stream<QnfrFrame> get frames => _repository.frames;

  @override
  Stream<ConnectionState> get connection => _repository.connection;

  @override
  Stream<EngineStats> get stats => _repository.stats;

  @override
  Future<void> connectDefault() => _repository.connectDefault();

  @override
  Future<void> subscribe(List<Nslc> channels) =>
      _repository.subscribe(channels);

  @override
  Future<void> unsubscribe(List<Nslc> channels) =>
      _repository.unsubscribe(channels);

  @override
  Future<void> setViewport(ViewportRequest request) =>
      _repository.setViewport(request);

  @override
  Future<void> dispose() {
    final result = _repository.dispose();
    if (_closed != null) {
      unawaited(result.whenComplete(_closed.complete));
    }
    return result;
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
