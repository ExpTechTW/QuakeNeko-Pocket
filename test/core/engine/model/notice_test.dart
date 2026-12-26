import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

import '../notices.dart';

T _read<T extends Notice>(String type, Map<String, Object?> data) {
  final parsed = Notice.parse(notice(type, data));
  expect(parsed, isA<T>());
  return parsed as T;
}

void main() {
  test('link, clock and counters', () {
    final status = _read<StatusNotice>('status', {
      'source': 'EarthScope',
      'phase': 'connected',
      'detail': '',
    });
    expect((status.source, status.phase), ('EarthScope', LinkPhase.connected));

    final stats = _read<StatsNotice>('stats', {
      'packets_per_s': 12.5,
      'median_latency_s': 1.5,
      'now': 1700000000,
      'ntp': {'synced': true, 'offset_s': 0.01, 'server': 'time.example'},
      'latency': [
        {
          'nslc': {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
          'latency_s': 2.5,
        },
        {
          'nslc': {'net': 'TW', 'sta': 'SSLB', 'loc': '', 'cha': 'BHZ'},
          'latency_s': null,
        },
      ],
    });
    expect((stats.packetsPerS, stats.medianLatencyS), (12.5, 1.5));
    expect(stats.now, 1700000000);
    expect(
      stats.ntp,
      const NtpStatus(server: 'time.example', synced: true, offsetS: 0.01),
    );
    expect(stats.latency.map((l) => (l.nslc.key, l.latencyS)), [
      ('TW.NACB..BHZ', 2.5),
      ('TW.SSLB..BHZ', null),
    ]);
  });

  test('sources and stations', () {
    final sources = _read<SourcesNotice>('sources', {
      'sources': [
        {
          'id': 'earthscope-tw',
          'name': 'EarthScope',
          'protocol': 'seedlink',
          'endpoint': 'rtserve.earthscope.org:18000',
          'phase': 'reconnecting',
          'detail': 'eof',
          'channels': 8,
        },
      ],
    }).sources.single;
    expect(sources.phase, LinkPhase.reconnecting);
    expect(sources.streams, isEmpty);
    expect(sources.availableStations, 0);

    final stations = _read<StationsNotice>('stations', {
      'stations': [station('TW', 'NACB'), station('IU', 'TATO', '00')],
    }).stations;
    expect(stations.expand((s) => s.nslcKeys), [
      'TW.NACB..BHZ',
      'IU.TATO.00.BHZ',
    ]);
    expect((stations.first.lat, stations.first.elevM), (24.1, 12.0));

    final changed = _read<DataChangedNotice>('data_changed', {
      'nslcs': [
        {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
      ],
      'version': 9,
    });
    expect((changed.nslcs.single.key, changed.version), ('TW.NACB..BHZ', 9));
    _read<CoverageChangedNotice>('coverage_changed', {});

    final qc = _read<StationQcNotice>('station_qc', {
      'issues': [
        {'station': 'TW.ETLH', 'reason': 'baseline_drift'},
      ],
      'channels': [
        {'nslc': 'HK.HKPS..HNZ', 'reason': 'dead_channel'},
      ],
    });
    expect(QcReason.parse(qc.issues.single.reason), QcReason.baselineDrift);
    expect(QcReason.parse(qc.channels.single.reason), QcReason.deadChannel);
  });

  test('catalogue and event folder', () {
    final catalog = _read<CatalogNotice>('catalog', {
      'catalog': {
        'state': 'failed',
        'items': [
          {
            'id': 'us1',
            'time': 1700000000,
            'lat': 23,
            'lon': 121,
            'depth_km': null,
            'magnitude': 4.2,
            'mag_type': 'mb',
            'place': 'Hualien',
          },
        ],
        'fetched_at': 1700000100,
        'message': {
          'key': 'catalog.fetch_failed',
          'args': {'text': 'down'},
        },
      },
    }).catalog;
    expect(catalog.state, CatalogState.failed);
    expect(
      (catalog.items.single.id, catalog.items.single.depthKm),
      ('us1', null),
    );
    expect(catalog.message!.key, 'catalog.fetch_failed');

    final saved = _read<SavedEventsNotice>('saved_events', {
      'dir': '/data/events',
      'items': [
        {
          'path': '20261108T135000Z_us1.json',
          'name': 'Hualien',
          'time': 1794145800,
          'magnitude': 5.1,
          'mag_type': 'ML',
          'n_picks': 12,
          'located': true,
          'lat': 23.85,
          'lon': 121.6,
          'source': {'kind': 'auto', 'id': 'qn-a'},
        },
      ],
    }).savedEvents;
    expect(saved.dir, '/data/events');
    expect(
      saved.items.single.source,
      const SavedSource(kind: 'auto', id: 'qn-a'),
    );
  });

  test('the monitor', () {
    final monitor = _read<MonitorNotice>('monitor', {
      'monitor': runningMonitor,
    }).monitor;
    expect(monitor.state, MonitorState.running);
    expect(
      (monitor.stationsLive, monitor.lagS, monitor.picks10m),
      (12, 3.2, 14),
    );

    final items = _read<AutoEventsNotice>('auto_events', {
      'items': [
        autoItem('b'),
        autoItem('a', {'status': 'final'}),
      ],
    }).items;
    expect(items.map((item) => (item.id, item.status)), [
      ('b', AutoEventStatus.open),
      ('a', AutoEventStatus.finished),
    ]);
    expect(items.first.magnitude!.value, 3.4);

    final alert = _read<MonitorAlertNotice>('monitor_alert', {
      'event': autoItem('a'),
    });
    expect(alert.event.id, 'a');

    final scan = _read<MonitorScanNotice>('monitor_scan', {
      'scan': {
        't0': 100,
        't1': 200,
        'rows': [
          {'station': 'TW.YULB', 'state': 'running', 't': 150, 'error': null},
        ],
      },
    }).scan!;
    expect(scan.rows.single.state, RowState.running);
    expect(
      _read<MonitorScanNotice>('monitor_scan', {'scan': null}).scan,
      isNull,
    );

    final picks = _read<MonitorPicksNotice>('monitor_picks', {
      'picks': [
        {
          'id': 'auto|TW.YULB..BHZ|P|150.000',
          'nslc': 'TW.YULB..BHZ',
          'phase': 'P',
          'time': 150,
          'probability': 0.91,
          'method': 'auto',
          'auto_id': '20261212154449',
        },
      ],
    }).picks;
    expect(picks.single.autoId, '20261212154449');

    final circles = _read<MonitorCirclesNotice>('monitor_circles', {
      'circles': {
        'event_id': '20261212154449',
        'lat': 23.74,
        'lon': 121.81,
        'depth_km': 16.9,
        'erh_km': 0.7,
        'circles': [
          {
            'station': 'TW.YULB',
            'lat': 23.39,
            'lon': 121.3,
            'phase': 'P',
            'distance_km': 64,
            'residual': 0.1,
            'radius_km': 64.6,
          },
        ],
      },
    }).circles!;
    expect(circles.circles.single.radiusKm, 64.6);
    expect(circles.magnitudeStations, isEmpty);
  });

  test('files and history', () {
    final mseed = _read<MseedLoadedNotice>('mseed_loaded', {
      'mseed': {
        'files': ['a.mseed'],
        'channels': [
          {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
        ],
        't0': 10,
        't1': 40,
        'traces': 2,
      },
    }).mseed;
    expect(mseed.files, ['a.mseed']);
    expect((mseed.channels.single.key, mseed.traces), ('TW.NACB..BHZ', 2));
    expect(mseed.hasSpan, isTrue);

    final history = _read<HistoryNotice>('history', {
      'history': {
        'state': 'loading',
        't0': 10,
        't1': 40,
        'channels': <Object?>[],
        'progress': {'stage': 'fallback', 'done': 1, 'total': 3},
      },
    }).history;
    expect(history.state, HistoryState.loading);
    expect(history.progress!.stage, HistoryStage.fallback);
    expect(history.report, isNull);

    final intensity = _read<IntensityProgressNotice>('intensity_progress', {
      'id': 4,
      'done': 2,
      'total': 9,
    });
    expect((intensity.id, intensity.done, intensity.total), (4, 2, 9));
  });

  test('a hand-off names its event, and one nobody can open is null', () {
    ReviewRef? read(Object? event) =>
        _read<ReviewNotice>('review', {'event': event}).event;
    expect(read({'kind': 'auto', 'id': 'a1'})!.kind, ReviewKind.auto);
    expect(read({'kind': 'hologram', 'id': 'a1'}), isNull);
    expect(read(null), isNull);
  });

  test('a notice of a later build is unknown, not an error', () {
    expect(
      Notice.parse(notice('aurora', {'kp': 9})),
      const Notice.unknown('aurora'),
    );
  });

  test('raw notices parse through the same path as the bridge', () {
    final raw = EngineNotice.fromJson(
      '{"type":"problem","message":"disk full"}',
    )!;
    expect(Notice.parse(raw), const Notice.problem('disk full'));
  });

  test('equal notices are equal values', () {
    // The session's "nothing changed" test rests on this.
    final a = Notice.parse(notice('event', {'event': eventView()}));
    final b = Notice.parse(notice('event', {'event': eventView()}));
    expect(a, b);
    expect(
      const ChannelLatency(
        nslc: Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ'),
        latencyS: 1,
      ),
      isNot(
        const ChannelLatency(
          nslc: Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ'),
          latencyS: null,
        ),
      ),
    );
  });
}
