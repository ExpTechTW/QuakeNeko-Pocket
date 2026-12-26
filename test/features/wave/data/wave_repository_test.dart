import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';

import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/time_window.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';

import '../../../core/engine/fake_engine_hub.dart';

void main() {
  test('the viewport is all it asks for', () async {
    final engine = FakeEngineWindow();
    final repo = WaveRepository(engine);
    expect(engine.calls, isEmpty);
    final request = ViewportRequest(
      id: 'main',
      rows: const [Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ')],
      window: const LiveWindow(60),
      pxWidth: 900,
      axisPxWidth: 450,
      utcOffsetSecs: 28800,
      filter: const NoFilter(),
    );

    await repo.setViewport(request);

    expect(engine.calls.single.$1, 'set_viewport');
    expect(engine.calls.single.$2['spec'], _fixture('live_single.json'));
  });

  test('a bad frame is logged and the next good frame still arrives', () async {
    final engine = FakeEngineWindow();
    final repo = WaveRepository(engine);
    final frames = <String>[];
    final errors = <Object>[];
    final sub = repo.frames.listen(
      (frame) => frames.add(frame.viewport),
      onError: errors.add,
    );
    final logged = Log.talker.history.length;
    final good = Uint8List.fromList(
      File('test/fixtures/qnfr/columns_basic.qnfr').readAsBytesSync(),
    );

    engine.addFrame(Uint8List.fromList(const [1, 2, 3, 4]));
    engine.addFrame(good);
    engine.addFrame(Uint8List(0));
    engine.addFrame(good);
    await _settle();

    expect(errors, isEmpty);
    expect(frames, ['columns', 'columns']);
    expect(repo.frames.isBroadcast, isTrue);
    expect(Log.talker.history.length, greaterThan(logged));
    await sub.cancel();
  });

  test('status and stats notices go to different streams', () async {
    final engine = FakeEngineWindow();
    final repo = WaveRepository(engine);
    final states = <ConnectionState>[];
    final stats = <EngineStats>[];
    final errors = <Object>[];
    final stateSub = repo.connection.listen(states.add, onError: errors.add);
    final statsSub = repo.stats.listen(stats.add, onError: errors.add);

    engine.addNotice(
      const EngineNotice(type: 'problem', data: {'message': 'seedlink down'}),
    );
    engine.addNotice(
      const EngineNotice(
        type: 'status',
        data: {
          'source': 'EarthScope',
          'phase': 'connected',
          'detail': '8 streams',
        },
      ),
    );
    engine.addNotice(
      EngineNotice(
        type: 'stats',
        data: {
          'now': 'soon',
          'packets_per_s': 1.5,
          'median_latency_s': null,
          'ntp': {'synced': false, 'offset_s': 0, 'server': ''},
          'latency': [
            {
              'nslc': {'net': 'TW', 'sta': 'KMNB', 'loc': '', 'cha': 'BHZ'},
              'latency_s': 1.2,
            },
          ],
        },
      ),
    );
    await _settle();

    expect(errors, isEmpty);
    expect(states, const [
      ConnectionState(phase: ConnectionPhase.connected, detail: '8 streams'),
    ]);
    expect(stats, hasLength(1));
    expect(stats.single.now, 0);
    expect(stats.single.packetsPerS, 1.5);
    expect(stats.single.medianLatencyS, isNull);
    expect(stats.single.ntpSynced, isFalse);
    expect(stats.single.latencies['TW.KMNB..BHZ'], 1.2);
    expect(repo.connection.isBroadcast, isTrue);
    expect(repo.stats.isBroadcast, isTrue);
    await stateSub.cancel();
    await statsSub.cancel();
  });

  test('dispose closes the three streams and can run twice', () async {
    final engine = FakeEngineWindow();
    final repo = WaveRepository(engine);
    expect(engine.framesHasListener, isTrue);
    expect(engine.noticesHasListener, isTrue);

    await repo.dispose();
    await repo.dispose();
    engine.addFrame(Uint8List.fromList(const [1, 2, 3, 4]));
    engine.addNotice(
      const EngineNotice(
        type: 'status',
        data: {'phase': 'connected', 'detail': '8 streams'},
      ),
    );
    await _settle();

    await expectLater(repo.frames, emitsDone);
    await expectLater(repo.connection, emitsDone);
    await expectLater(repo.stats, emitsDone);
    expect(engine.framesHasListener, isFalse);
    expect(engine.noticesHasListener, isFalse);
  });
}

Future<void> _settle() => Future<void>.delayed(Duration.zero);

Object? _fixture(String name) {
  return jsonDecode(File('test/fixtures/viewport/$name').readAsStringSync());
}
