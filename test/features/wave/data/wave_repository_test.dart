import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/time_window.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';

void main() {
  test(
    'connectDefault sends the explicit source then the eight codes',
    () async {
      final engine = _RecordingEngine();
      final repo = WaveRepository(engine);

      await repo.connectDefault();

      expect(engine.calls, ['connectSources', 'subscribeChannels']);
      expect(engine.refresh, isFalse);
      expect(engine.sources, _fixture('default_source.json'));
      expect(engine.subscribed, [
        for (final nslc in defaultChannels) nslc.code,
      ]);
    },
  );

  test('subscribe, viewport, and disconnect forward the wire values', () async {
    final engine = _RecordingEngine();
    final repo = WaveRepository(engine);
    const channels = [Nslc(net: 'IU', sta: 'TATO', loc: '00', cha: 'BHZ')];
    final request = ViewportRequest(
      id: 'main',
      rows: const [Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ')],
      window: const LiveWindow(60),
      pxWidth: 900,
      axisPxWidth: 450,
      utcOffsetSecs: 28800,
      filter: const NoFilter(),
    );

    await repo.subscribe(channels);
    await repo.unsubscribe(channels);
    await repo.setViewport(request);
    await repo.removeViewport('main');
    await repo.disconnect();
    final found = await repo.searchStreams('BHZ');

    expect(engine.calls, [
      'subscribeChannels',
      'unsubscribeChannels',
      'setViewport',
      'removeViewport',
      'disconnect',
      'searchAvailableStreams',
    ]);
    expect(engine.subscribed, ['IU.TATO.00.BHZ']);
    expect(engine.unsubscribed, ['IU.TATO.00.BHZ']);
    expect(engine.viewport, request.toJson());
    expect(engine.viewport, _fixture('live_single.json'));
    expect(engine.removedId, 'main');
    expect(engine.searchQuery, 'BHZ');
    expect(engine.searchLimit, 60);
    expect(found, isEmpty);
  });

  test('search keeps codes that parse and honours the limit', () async {
    final engine = _RecordingEngine()
      ..searchResult = [
        'TW.KMNB..BHZ',
        'not-a-code',
        'IU.TATO.00.BHZ',
        'IU..00.BHZ',
      ];
    final repo = WaveRepository(engine);

    final found = await repo.searchStreams('bhz', limit: 12);

    expect(engine.searchQuery, 'bhz');
    expect(engine.searchLimit, 12);
    expect(found.map((nslc) => nslc.code), ['TW.KMNB..BHZ', 'IU.TATO.00.BHZ']);
  });

  test('a bad frame is logged and the next good frame still arrives', () async {
    final engine = _RecordingEngine();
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
    final engine = _RecordingEngine();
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
    final engine = _RecordingEngine();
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

final class _RecordingEngine implements EngineClient {
  final StreamController<Uint8List> _frames =
      StreamController<Uint8List>.broadcast();
  final StreamController<EngineNotice> _notices =
      StreamController<EngineNotice>.broadcast();

  final List<String> calls = [];
  List<Map<String, Object?>>? sources;
  bool? refresh;
  List<String>? subscribed;
  List<String>? unsubscribed;
  Map<String, Object?>? viewport;
  String? removedId;
  String? searchQuery;
  int? searchLimit;
  List<String> searchResult = const [];

  bool get framesHasListener => _frames.hasListener;

  bool get noticesHasListener => _notices.hasListener;

  void addFrame(Uint8List bytes) => _frames.add(bytes);

  void addNotice(EngineNotice notice) => _notices.add(notice);

  @override
  Stream<Uint8List> get frames => _frames.stream;

  @override
  Stream<EngineNotice> get notices => _notices.stream;

  @override
  Future<void> setViewport(Map<String, Object?> spec) async {
    calls.add('setViewport');
    viewport = spec;
  }

  @override
  Future<void> setHelicorder(Map<String, Object?> spec) async {}

  @override
  Future<void> removeViewport(String id) async {
    calls.add('removeViewport');
    removedId = id;
  }

  @override
  Future<void> connectDefault() async {
    calls.add('connectDefault');
  }

  @override
  Future<void> connectSources(
    List<Map<String, Object?>> sources, {
    required bool refresh,
  }) async {
    calls.add('connectSources');
    this.sources = sources;
    this.refresh = refresh;
  }

  @override
  Future<void> subscribeChannels(List<String> nslcs) async {
    calls.add('subscribeChannels');
    subscribed = nslcs;
  }

  @override
  Future<void> unsubscribeChannels(List<String> nslcs) async {
    calls.add('unsubscribeChannels');
    unsubscribed = nslcs;
  }

  @override
  Future<List<String>> searchAvailableStreams(
    String query, {
    required int limit,
  }) async {
    calls.add('searchAvailableStreams');
    searchQuery = query;
    searchLimit = limit;
    return searchResult;
  }

  @override
  Future<String> listAvailableStations() async => '[]';

  @override
  Future<void> disconnect() async {
    calls.add('disconnect');
  }

  @override
  Future<void> dispose() async {}
}
