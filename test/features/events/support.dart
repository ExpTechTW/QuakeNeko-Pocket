/// Events for this feature's tests, read from the engine's own JSON.
library;

import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';

import '../../core/engine/notices.dart';

/// 2026-11-10 03:43:20 in Taipei.
final double at =
    DateTime.utc(2026, 11, 9, 19, 43, 20).millisecondsSinceEpoch / 1000;

/// An origin at [at].
Map<String, Object?> autoOrigin([Map<String, Object?> over = const {}]) => {
  'time': at,
  'lat': 23.85,
  'lon': 121.6,
  'depth_km': 12,
  'depth_fixed': false,
  'depth_source': 'free',
  'rms': 0.2,
  'quality': 'B',
  ...over,
};

/// An automatic event at [at].
AutoEventItem auto(String id, [Map<String, Object?> over = const {}]) =>
    AutoEventItem.fromJson(autoItem(id, {'origin': autoOrigin(), ...over}));

/// An event view with nothing in it but [over].
EventView view([Map<String, Object?> over = const {}]) => EventView.fromJson({
  'current_id': 'e1',
  'events': [
    {'id': 'e1', 'number': 1},
  ],
  ...over,
});

/// A located origin.
Map<String, Object?> origin([Map<String, Object?> over = const {}]) => {
  'time': at + 1,
  'lat': 23.952,
  'lon': 121.604,
  'depth_km': 14.6,
  'depth_fixed': false,
  'depth_source': 'free',
  'rms': 0.14,
  'erh_km': 1.8,
  'erz_km': 2.6,
  'gap_deg': 142,
  'dmin_km': 12,
  'quality': 'B',
  'quality_fit': 'A',
  'quality_geometry': 'B',
  'n_stations': 2,
  'n_p': 2,
  'n_s': 1,
  'velocity_model': 'taiwan_h14_1d',
  'unreliable': false,
  'arrivals': <Object?>[],
  ...over,
};

/// The catalogue's words for an earthquake.
Map<String, Object?> reference([Map<String, Object?> over = const {}]) => {
  'catalog_id': 'us7000abcd',
  'time': at - 60,
  'lat': 23.5,
  'lon': 121.4,
  'depth_km': 12.5,
  'magnitude': 4.2,
  'mag_type': 'mb',
  'place': 'Hualien, Taiwan',
  ...over,
};

/// A magnitude row.
Map<String, Object?> magnitude(
  String type,
  double value, [
  Map<String, Object?> over = const {},
]) => {
  'mag_type': type,
  'value': value,
  'uncertainty': null,
  'n_used': 2,
  ...over,
};

/// Three picks at two stations.
final List<Map<String, Object?>> threePicks = [
  pick('p1', time: at + 5),
  pick('p2', phase: 'S', time: at + 9),
  pick('p3', nslc: 'TW.SSLB..BHZ', time: at + 7),
];

/// The engine's words for a magnitude of two stations.
const Map<String, Object?> fewStations = {
  'key': 'event.mag_warning.few_stations',
  'args': {'n': '2'},
};
