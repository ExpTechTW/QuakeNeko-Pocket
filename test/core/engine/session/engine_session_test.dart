import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';

import '../notices.dart';
import 'fake_engine.dart';

Map<String, Object?> _stats(double now, {List<Object?> latency = const []}) => {
  'packets_per_s': 12.5,
  'median_latency_s': 1.5,
  'now': now,
  'ntp': {'synced': true, 'offset_s': 0.01, 'server': 'time.example'},
  'latency': latency,
};

Map<String, Object?> _latency(String sta, double? seconds) => {
  'nslc': {'net': 'TW', 'sta': sta, 'loc': '', 'cha': 'BHZ'},
  'latency_s': seconds,
};

Map<String, Object?> _progress(int done) => {
  'stage': 'picking',
  'done': done,
  'total': 10,
  'rows': [
    {'station': 'TW.NACB', 'state': 'running', 't': 100 + done, 'error': null},
    {'station': 'TW.SSLB', 'state': 'waiting', 't': null, 'error': null},
  ],
};

const _files = {
  'mseed': {
    'files': ['gdms_m5.mseed'],
    'channels': [
      {'net': 'TW', 'sta': 'YULB', 'loc': '', 'cha': 'BHZ'},
      {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
    ],
    't0': 100,
    't1': 220,
    'traces': 2,
  },
};

Map<String, Object?> _history(String state, {bool? merged}) => {
  'history': {
    'state': state,
    't0': 100,
    't1': 700,
    'channels': <Object?>[],
    'traces': 0,
    'error': state == 'error' ? 'no data' : null,
    'merged': ?merged,
  },
};

void main() {
  late FakeEngine engine;
  late Duration clock;
  late EngineSession session;

  setUp(() {
    engine = FakeEngine(
      answer: (command, _) => command == 'engine_info' ? '26.1.0' : null,
    );
    clock = Duration.zero;
    session = EngineSession(
      notices: engine.notices,
      invoke: engine.invoke,
      clock: () => clock,
    );
  });

  tearDown(() async {
    session.dispose();
    await engine.close();
  });

  /// How often each listenable is told while [run] runs.
  List<int> counts(List<Listenable> parts, void Function() run) {
    final counts = List.filled(parts.length, 0);
    final listeners = [
      for (var i = 0; i < parts.length; i++) () => counts[i] += 1,
    ];
    for (var i = 0; i < parts.length; i++) {
      parts[i].addListener(listeners[i]);
    }
    run();
    for (var i = 0; i < parts.length; i++) {
      parts[i].removeListener(listeners[i]);
    }
    return counts;
  }

  test('keeps status, stats and stations', () {
    engine
      ..push('status', {
        'source': 'EarthScope',
        'phase': 'connected',
        'detail': '',
      })
      ..push('stats', _stats(1700000000))
      ..push('stations', {
        'stations': [station('TW', 'NACB')],
      });
    expect(session.status.value.phase, LinkPhase.connected);
    expect(session.stats.value.packetsPerS, 12.5);
    expect(session.stats.value.medianLatencyS, 1.5);
    expect(session.stats.value.now, 1700000000);
    expect(session.stats.value.ntp.server, 'time.example');
    expect(session.stations.value, hasLength(1));
  });

  test('starts empty, and says what it does not know yet', () {
    final state = session.state;
    expect(state.status.phase, LinkPhase.starting);
    expect(state.liveChannels, isNull);
    expect([
      state.catalog,
      state.savedEvents,
      state.monitor,
      state.event,
      state.mseed,
      state.history,
    ], everyElement(isNull));
    expect(session.workspaceEvents.value, isEmpty);
    expect(session.engineNow, isNull);
  });

  test('the engine clock runs on from the last stats', () {
    clock = const Duration(seconds: 10);
    engine.push('stats', _stats(5000));
    expect(session.engineNow, 5000);
    clock = const Duration(milliseconds: 12500);
    expect(session.engineNow, 5002.5);
    // A stats notice without a clock is not a clock of zero.
    engine.push('stats', {..._stats(0), 'now': null});
    expect(session.engineNow, isNull);
  });

  test('the version comes from the engine', () async {
    await settle();
    expect(session.version.value, '26.1.0');
  });

  test('a channel is live while its newest sample is within the grace', () {
    engine.push(
      'stats',
      _stats(
        1,
        latency: [
          _latency('NACB', 2),
          _latency('SSLB', 180),
          _latency('YULB', 180.5),
          _latency('TPUB', null),
        ],
      ),
    );
    final live = session.liveChannels.value;
    expect(live, {'TW.NACB..BHZ', 'TW.SSLB..BHZ'});
    // The same channels, in another order: the same set.
    engine.push(
      'stats',
      _stats(2, latency: [_latency('SSLB', 3), _latency('NACB', 1)]),
    );
    expect(session.liveChannels.value, same(live));
  });

  test('a fast notice does not wake what it does not change', () {
    engine
      ..push('event', {'event': eventView()})
      ..push('stations', {
        'stations': [station('TW', 'NACB')],
      })
      ..push('stats', _stats(1, latency: [_latency('NACB', 1)]));
    final told = counts(
      [
        session.stats,
        session.event,
        session.workspaceEvents,
        session.stations,
        session.liveChannels,
        session,
      ],
      () {
        for (var i = 2; i < 7; i++) {
          engine.push(
            'stats',
            _stats(i.toDouble(), latency: [_latency('NACB', 1)]),
          );
        }
      },
    );
    expect(told, [5, 0, 0, 0, 0, 0]);
  });

  test('an equal notice changes nothing at all', () {
    final notices = <(String, Map<String, Object?>)>[
      ('status', {'source': 'a', 'phase': 'connected', 'detail': ''}),
      (
        'stations',
        {
          'stations': [station('TW', 'NACB')],
        },
      ),
      ('sources', {'sources': <Object?>[]}),
      ('monitor', {'monitor': runningMonitor}),
      (
        'auto_events',
        {
          'items': [autoItem('a')],
        },
      ),
      ('monitor_picks', {'picks': <Object?>[]}),
      ('monitor_scan', {'scan': null}),
      (
        'event',
        {
          'event': eventView({'progress': _progress(1)}),
        },
      ),
      ('mseed_loaded', _files),
      ('history', _history('loading')),
      (
        'station_qc',
        {
          'issues': [
            {'station': 'TW.ETLH', 'reason': 'baseline_drift'},
          ],
          'channels': <Object?>[],
        },
      ),
      ('intensity_progress', {'id': 1, 'done': 1, 'total': 3}),
    ];
    for (final (type, data) in notices) {
      // The file's channels are the stations', so that pair is told apart.
      if (type == 'mseed_loaded') engine.push('stations');
      engine.push(type, data);
      final held = session.state;
      final told = counts([session], () => engine.push(type, data));
      expect(session.state, same(held), reason: type);
      expect(told, [0], reason: type);
    }
  });

  test('the catalogue and the event folder are replaced as a whole', () {
    engine.push('catalog', {
      'catalog': {
        'state': 'ready',
        'items': [
          {'id': 'us1', 'time': 1, 'lat': 23, 'lon': 121, 'place': 'Hualien'},
        ],
      },
    });
    expect(session.catalog.value!.items.single.id, 'us1');
    engine.push('catalog', {
      'catalog': {
        'state': 'failed',
        'items': [
          {'id': 'us2', 'time': 2, 'lat': 22, 'lon': 121, 'place': 'Taitung'},
          {'id': 'us1', 'time': 1, 'lat': 23, 'lon': 121, 'place': 'Hualien'},
        ],
        'message': {
          'key': 'catalog.fetch_failed',
          'args': {'text': 'down'},
        },
      },
    });
    expect(session.catalog.value!.state, CatalogState.failed);
    expect(session.catalog.value!.items.map((item) => item.id), ['us2', 'us1']);

    engine
      ..push('saved_events', {
        'dir': '/data/events',
        'items': [
          {'path': 'a.json', 'name': 'a', 'time': 1},
        ],
      })
      ..push('saved_events', {'dir': '', 'items': <Object?>[]});
    expect(session.savedEvents.value!.items, isEmpty);
  });

  test('problems keep the newest and count every one', () {
    for (var i = 0; i < maxProblems + 5; i++) {
      engine.push('problem', {'message': 'p$i'});
    }
    final log = session.problems.value;
    expect(log.count, maxProblems + 5);
    expect(log.messages, hasLength(maxProblems));
    expect((log.messages.first, log.messages.last), ('p5', 'p204'));
  });

  test('quality flags are keyed, and cleared by an empty notice', () {
    engine.push('station_qc', {
      'issues': [
        {'station': 'TW.ETLH', 'reason': 'baseline_drift'},
        {'station': 'TW.EHYH', 'reason': 'dead_channel'},
      ],
      'channels': [
        {'nslc': 'HK.HKPS..HNZ', 'reason': 'dead_channel'},
      ],
    });
    expect(session.qc.value.stations, {
      'TW.ETLH': 'baseline_drift',
      'TW.EHYH': 'dead_channel',
    });
    expect(session.qc.value.channels, {'HK.HKPS..HNZ': 'dead_channel'});
    engine.push('station_qc');
    expect(session.qc.value, const QcFlags());
  });

  group('event', () {
    void push([Map<String, Object?> over = const {}]) =>
        engine.push('event', {'event': eventView(over)});

    test('keeps its identity when only the progress changes', () {
      push({'pending': 'picking', 'progress': _progress(1)});
      final event = session.event.value;
      final first = session.jobProgress.value;
      expect(first!.done, 1);

      final told = counts([
        session.event,
        session.jobProgress,
        session,
      ], () => push({'pending': 'picking', 'progress': _progress(2)}));
      expect(told, [0, 1, 0]);
      expect(session.event.value, same(event));
      // The kept view lags; the progress beside it is the live one.
      expect(session.event.value!.progress!.done, 1);
      expect(session.jobProgress.value!.done, 2);
      // The station that did not move is the same row.
      expect(session.jobProgress.value!.rows[1], same(first.rows[1]));

      push({'pending': 'picking'});
      expect(session.event.value, same(event));
      expect(session.jobProgress.value, isNull);
    });

    test('keeps the progress when only the rest changes', () {
      push({'progress': _progress(1)});
      final (event, progress) = (
        session.event.value,
        session.jobProgress.value,
      );
      push({'progress': _progress(1), 'revision': 4});
      expect(session.event.value, isNot(same(event)));
      expect(session.jobProgress.value, same(progress));
    });

    test('changes when any other field does', () {
      push({'progress': _progress(1)});
      final held = session.state;
      final base = Notice.parse(
        notice('event', {
          'event': eventView({'progress': _progress(1)}),
        }),
      );
      final changed = <String, Object?>{
        'revision': 9,
        'dirty': false,
        'path': 'a.json',
        'auto_id': 'auto-7',
        'scope': {'t0': 0, 't1': 60, 'channels': <Object?>[]},
        'reference': {'catalog_id': 'quake-a', 'time': 100},
        'origin_stale': true,
        'magnitudes_stale': true,
        'picks': [pick('p1')],
        'other_picks': <Object?>[],
        'events': [
          {'id': 'e1', 'number': 1},
          {'id': 'e2', 'number': 2},
        ],
        'current_id': 'e2',
        'unassociated': 5,
        'origin': {'time': 1, 'lat': 24.1, 'lon': 121},
        'magnitudes': [
          {'mag_type': 'ML', 'value': 3.2, 'uncertainty': 0.1, 'n_used': 4},
        ],
        'magnitude_diagnostics': [
          {'mag_type': 'Mw', 'reason': 'no_response'},
        ],
        'cmt': {'mw': 5.1},
        'wphase': {'mw': 6.1, 'misfit': 0.2},
        'prerequisites': {
          'autopick': {'key': 'event.busy'},
        },
        'global_stations': {'suggested': true},
        'pending': 'locating',
        'measuring': _progress(0),
        'message': {'key': 'event.cancelled'},
        'rejected': 2,
        'associated': 1,
        'tables': {'requested': 5},
        'fallback_1d': true,
      };
      // Every field of the view but the progress is in the list above.
      expect(
        changed.keys.toSet(),
        {...eventView().keys, 'magnitude_diagnostics'}..remove('progress'),
      );
      for (final MapEntry(:key, :value) in changed.entries) {
        final view = Notice.parse(
          notice('event', {
            'event': eventView({'progress': _progress(1), key: value}),
          }),
        );
        final next = reduceNotice(held, view);
        expect(next.event, isNot(same(held.event)), reason: key);
        expect(next.event, (view as EventNotice).event, reason: key);
        expect(view, isNot(base), reason: key);
      }
    });

    test('shares the parts that did not change', () {
      push();
      final before = session.event.value!;
      final told = counts(
        [session.event, session.workspaceEvents],
        () => push({
          'picks': [
            pick('p1'),
            pick('p2', nslc: 'TW.SSLB..BHZ', time: 35),
            pick('p3', phase: 'S', time: 41),
          ],
        }),
      );
      final after = session.event.value!;
      expect(told, [1, 0]);
      expect(after.origin, same(before.origin));
      expect(after.prerequisites, same(before.prerequisites));
      expect(after.events, same(before.events));
      expect(after.otherPicks, same(before.otherPicks));
      expect(after.picks[0], same(before.picks[0]));
      expect(after.picks[2], same(before.picks[2]));
      expect(after.picks[1].time, 35);
    });

    test('fills the workspace fields a sender left out', () {
      engine.push('event', {'event': <String, Object?>{}});
      expect(session.workspaceEvents.value.single.id, 'current');
      expect(session.event.value, isA<EventView>());
    });
  });

  group('files and history', () {
    test(
      'a fetch that fills the gaps keeps the files, a new one drops them',
      () {
        for (final (state, merged, kept) in [
          ('loading', null, true),
          ('ready', true, true),
          ('ready', false, false),
          ('ready', null, false),
        ]) {
          engine
            ..push('mseed_loaded', _files)
            ..push('history', _history(state, merged: merged));
          expect(session.mseed.value != null, kept, reason: '$state $merged');
        }
      },
    );

    test('loading files clears a failed fetch only', () {
      engine
        ..push('history', _history('error'))
        ..push('mseed_loaded', _files);
      expect(session.history.value, isNull);
      engine
        ..push('history', _history('loading'))
        ..push('mseed_loaded', _files);
      expect(session.history.value!.state, HistoryState.loading);
    });

    test('closing a channel drops it from the files, the last one all', () {
      engine
        ..push('mseed_loaded', _files)
        ..push('stations', {
          'stations': [station('TW', 'NACB')],
        });
      expect(session.mseed.value!.channels.map((c) => c.key), ['TW.NACB..BHZ']);
      engine.push('stations', {'stations': <Object?>[]});
      expect(session.mseed.value, isNull);
    });
  });

  test('intensity progress never goes back', () {
    void push(int id, int done) =>
        engine.push('intensity_progress', {'id': id, 'done': done, 'total': 9});
    push(2, 3);
    push(2, 1);
    expect(session.intensityProgress.value!.done, 3);
    push(1, 8);
    expect(session.intensityProgress.value!.id, 2);
    push(3, 0);
    expect(session.intensityProgress.value!.done, 0);
  });

  test('an alert is not state and is raised once per event', () async {
    final alerted = <String>[];
    session.alerts.listen((event) => alerted.add(event.id));
    final held = session.state;
    engine
      ..push('monitor_alert', {'event': autoItem('a')})
      ..push('monitor_alert', {
        'event': autoItem('a', {'revision': 2}),
      })
      ..push('monitor_alert', {'event': autoItem('b')});
    expect(session.state, same(held));
    engine.push('auto_events', {
      'items': [autoItem('c')],
    });
    await settle();
    expect(alerted, ['a', 'b']);
  });

  test('a hand-off waits for the desk to listen, and is said once', () async {
    engine
      ..push('review', {
        'event': {'kind': 'auto', 'id': 'qn-a', 'time': 10},
      })
      ..push('review', {
        'event': {'kind': 'hologram', 'id': 'x'},
      });
    await settle();
    final first = <String>[];
    session.reviews.listen((ref) => first.add(ref.id));
    await settle();
    expect(first, ['qn-a']);
    final second = <String>[];
    session.reviews.listen((ref) => second.add(ref.id));
    engine.push('review', {
      'event': {'kind': 'auto', 'id': 'qn-b'},
    });
    await settle();
    expect(first, ['qn-a', 'qn-b']);
    expect(second, ['qn-b']);
  });

  test('notices are handed on after the state took them', () async {
    final seen = <(Type, int)>[];
    session.notices.listen(
      (n) => seen.add((n.runtimeType, session.stations.value.length)),
    );
    engine
      ..push('stations', {
        'stations': [station('TW', 'NACB')],
      })
      ..push('config');
    await settle();
    expect(seen, [(StationsNotice, 1)]);
  });

  test('a listener sees every part of the new state', () {
    final seen = <(bool, bool)>[];
    session.history.addListener(
      () => seen.add((
        session.history.value != null,
        session.mseed.value != null,
      )),
    );
    engine
      ..push('mseed_loaded', _files)
      ..push('history', _history('ready'));
    expect(seen, [(true, false)]);
  });

  test('nothing arrives after dispose', () async {
    final other = EngineSession(notices: engine.notices, invoke: engine.invoke)
      ..dispose();
    engine.push('problem', {'message': 'late'});
    await settle();
    expect(other.state.problems.count, 0);
    expect(other.state.version, isEmpty);
  });
}
