import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

/// Realistic notices in the engine's own JSON, taken from the desktop's tests
/// (`session.test.ts`, `page.test.ts`) and `notice.rs`.

/// A raw notice of [type] with [data] beside it.
EngineNotice notice(String type, [Map<String, Object?> data = const {}]) =>
    EngineNotice(type: type, data: data);

/// A running auto monitor.
const Map<String, Object?> runningMonitor = {
  'state': 'running',
  'busy': false,
  'stations_live': 12,
  'stations_total': 18,
  'last_cycle_at': 1794145800,
  'cycle_ms': 820,
  'lag_s': 3.2,
  'picks_10m': 14,
  'events_today': 2,
  'error': null,
  'replay': null,
  'teleseisms': <Object?>[],
};

/// An automatic event.
Map<String, Object?> autoItem(
  String id, [
  Map<String, Object?> over = const {},
]) => {
  'id': id,
  'status': 'open',
  'revision': 1,
  'created_at': 1794145800,
  'updated_at': 1794145800,
  'origin': {
    'time': 1794145780,
    'lat': 23.85,
    'lon': 121.6,
    'depth_km': 12,
    'depth_fixed': false,
    'depth_source': 'free',
    'rms': 0.2,
    'quality': 'B',
  },
  'magnitude': {'value': 3.4, 'type': 'ML', 'lower_bound': false},
  'picks': 14,
  'stations': 8,
  'place': null,
  'path': null,
  ...over,
};

/// A station with one vertical channel.
Map<String, Object?> station(String net, String sta, [String loc = '']) => {
  'id': {'net': net, 'sta': sta},
  'name': sta,
  'lat': 24.1,
  'lon': 121.5,
  'elev_m': 12.0,
  'channels': [
    {'loc': loc, 'cha': 'BHZ'},
  ],
};

/// A pick of the current event `e1`.
Map<String, Object?> pick(
  String id, {
  String nslc = 'TW.NACB..BHZ',
  String phase = 'P',
  double time = 30,
  String? event = 'e1',
}) => {
  'id': id,
  'event_id': event,
  'nslc': nslc,
  'phase': phase,
  'time': time,
  'uncertainty': 0.1,
  'weight': 0,
  'polarity': 'up',
  'source': 'Automatic',
  'method': 'phasenet',
  'probability': 0.9,
};

/// A located event view of one event.
Map<String, Object?> eventView([Map<String, Object?> over = const {}]) => {
  'revision': 3,
  'dirty': true,
  'path': null,
  'auto_id': null,
  'scope': {
    't0': 0,
    't1': 120,
    'channels': ['TW.NACB..BHZ'],
  },
  'reference': null,
  'origin_stale': false,
  'magnitudes_stale': false,
  'picks': [
    pick('p1'),
    pick('p2', nslc: 'TW.SSLB..BHZ', time: 34),
    pick('p3', phase: 'S', time: 41),
  ],
  'other_picks': [pick('p4', event: null, time: 77)],
  'events': [
    {
      'id': 'e1',
      'number': 1,
      'time': 25.5,
      'lat': 23.9,
      'lon': 121.6,
      'depth_km': 15,
      'depth_fixed': false,
      'depth_source': 'free',
      'magnitude': {'value': 4.2, 'type': 'ML', 'lower_bound': true},
      'quality': 'B',
      'n_picks': 3,
      'n_stations': 2,
      'located': true,
      'unreliable': false,
      'origin_stale': false,
      'dirty': true,
      'edited': true,
      'reference': null,
      'auto_id': null,
      'path': null,
    },
  ],
  'current_id': 'e1',
  'unassociated': 1,
  'origin': {
    'time': 25.5,
    'lat': 23.9,
    'lon': 121.6,
    'depth_km': 15,
    'depth_fixed': false,
    'depth_source': 'free',
    'rms': 0.12,
    'erh_km': 0.8,
    'erz_km': 1.4,
    'gap_deg': 120,
    'dmin_km': 14,
    'quality': 'B',
    'quality_fit': 'B',
    'quality_geometry': 'C',
    'n_stations': 2,
    'n_p': 2,
    'n_s': 1,
    'velocity_model': 'taiwan_h14_1d',
    'unreliable': false,
    'arrivals': <Object?>[],
  },
  'magnitudes': <Object?>[],
  'cmt': null,
  'wphase': null,
  'prerequisites': {'locate': null, 'autopick': null, 'magnitudes': null},
  'global_stations': {'block': null, 'suggested': false},
  'pending': null,
  'progress': null,
  'measuring': null,
  'message': null,
  'rejected': null,
  'associated': null,
  'tables': {
    'requested': 0,
    'ready': 0,
    'pending': 0,
    'building': 0,
    'failed': 0,
  },
  'fallback_1d': false,
  ...over,
};
