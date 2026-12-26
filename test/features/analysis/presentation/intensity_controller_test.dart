import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';
import 'package:quakeneko_pocket/features/analysis/domain/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/intensity_controller.dart';

import '../../../core/engine/fake_engine_hub.dart';
import '../intensity_fixtures.dart';

void main() {
  late FakeEngineWindow engine;
  late ValueNotifier<IntensityProgress?> progress;
  late List<Completer<Object?>> asked;
  late MeasuredWindow? window;
  late Duration now;

  setUp(() {
    engine = FakeEngineWindow();
    progress = ValueNotifier(null);
    asked = [];
    window = (t0: 40, t1: 100, live: true);
    now = Duration.zero;
    engine.answers['intensity_map'] = (Map<String, Object?> _) =>
        (asked..add(Completer())).last.future;
  });

  // A widget test for its clock: a timer runs when `pass` says so.
  void run(
    String name,
    Future<void> Function(
      IntensityController reader,
      Future<void> Function(Duration) pass,
    )
    body,
  ) => testWidgets(name, (tester) async {
    final reader = IntensityController(
      engine: engine,
      progress: progress,
      window: () => window,
      clock: () => now,
    );
    addTearDown(progress.dispose);
    await body(reader, (time) async {
      for (var left = time; left > Duration.zero;) {
        const step = Duration(milliseconds: 250);
        now += step;
        left -= step;
        await tester.pump(step);
      }
    });
    reader.dispose();
  });

  final view = mapOf([stationAt('TW.A', quietScales())]);

  run('reads a live window at once and again 5 s later', (reader, pass) async {
    expect(engine.calls, isEmpty);
    reader.setShown(shown: true);
    expect(engine.lastArgs('intensity_map'), {'t0': 40.0, 't1': 100.0});
    expect((reader.pending, reader.view), (true, null));

    asked.single.complete(mapJson(view));
    await pass(const Duration(seconds: 1));
    expect((reader.pending, reader.view), (false, view));
    window = (t0: 45, t1: 105, live: true);
    await pass(const Duration(seconds: 3));
    expect(asked, hasLength(1));
    await pass(const Duration(seconds: 1));
    expect(asked, hasLength(2));
    expect(engine.lastArgs('intensity_map'), {'t0': 45.0, 't1': 105.0});
    expect(reader.view, view, reason: 'the old reading stays meanwhile');
    asked.last.complete(null);
  });

  run("shows the engine's count, and only while it reads", (
    reader,
    pass,
  ) async {
    progress.value = const IntensityProgress(id: 1, done: 3, total: 9);
    reader.setShown(shown: true);
    expect(reader.done, isNull, reason: 'the count of an older request');
    progress.value = const IntensityProgress(id: 2, done: 4, total: 9);
    expect(reader.done, (done: 4, total: 9));
    asked.single.complete(mapJson(view));
    await pass(const Duration(milliseconds: 250));
    expect(reader.done, isNull);
    progress.value = const IntensityProgress(id: 2, done: 9, total: 9);
    expect(reader.done, isNull);
  });

  run('keeps the last reading beside an error, and drops the error', (
    reader,
    pass,
  ) async {
    reader.setShown(shown: true);
    asked.last.complete(mapJson(view));
    await pass(liveRefresh);
    asked.last.completeError(
      const EngineCommandException(intensityWindowTooLong),
    );
    await pass(liveRefresh);
    expect((reader.view, reader.error), (view, intensityWindowTooLong));
    // Another request took its place: that is no failure, and nothing new.
    asked.last.completeError(const EngineCommandException(intensitySuperseded));
    await pass(liveRefresh);
    expect(reader.error, intensityWindowTooLong);
    asked.last.complete(mapJson(view));
    await pass(const Duration(milliseconds: 250));
    expect(reader.error, isNull);
  });

  run('keeps the answer to the newest window', (reader, pass) async {
    window = (t0: 0, t1: 60, live: false);
    reader.setShown(shown: true);
    expect(asked, isEmpty, reason: 'it may still be moving');
    await pass(const Duration(milliseconds: 500));
    expect(asked, hasLength(1));
    window = (t0: 100, t1: 160, live: false);
    await pass(const Duration(milliseconds: 750));
    expect(asked, hasLength(2));
    final newer = mapOf([], id: 2, t0: 100, t1: 160);
    asked[1].complete(mapJson(newer));
    await pass(const Duration(milliseconds: 250));
    asked[0].complete(mapJson(view));
    await pass(const Duration(milliseconds: 250));
    expect(reader.view, newer);
  });

  run('reads nothing while it is hidden, and drops what comes then', (
    reader,
    pass,
  ) async {
    reader
      ..setShown(shown: true)
      ..setShown(shown: false);
    expect(reader.pending, isFalse);
    asked.single.complete(mapJson(view));
    await pass(const Duration(seconds: 20));
    expect((asked.length, reader.view), (1, null));
    reader.setShown(shown: true);
    expect(asked, hasLength(2), reason: 'at once, as at the start');
    asked.last.complete(mapJson(view));
    await pass(const Duration(milliseconds: 250));
    expect(reader.view, view);
  });
}
