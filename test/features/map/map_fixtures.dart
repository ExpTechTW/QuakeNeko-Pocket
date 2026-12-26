/// Stations and events around Hualien for the map's tests.
library;

import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';

/// The JSON of a station whose [channels] are channel codes.
Map<String, Object?> stationJson(
  String sta, {
  double? lat,
  double? lon,
  List<String> channels = const ['BHZ', 'BHN', 'BHE'],
  String? name,
  String net = 'TW',
}) => {
  'id': {'net': net, 'sta': sta},
  'name': name ?? sta,
  'lat': lat,
  'lon': lon,
  'elev_m': 0,
  'channels': [
    for (final cha in channels) {'loc': '', 'cha': cha, 'sensitivity': 6.3e8},
  ],
};

/// Nanao, on the coast.
final Map<String, Object?> nacbJson = stationJson(
  'NACB',
  name: 'Nanao',
  lat: 24.17,
  lon: 121.6,
  channels: const ['BHE', 'BHN', 'BHZ', 'HHZ', 'HHN', 'HHE'],
);

/// A station of one horizontal, whose name repeats its code.
final Map<String, Object?> yhnbJson = stationJson(
  'YHNB',
  lat: 24.67,
  lon: 121.76,
  channels: const ['BH1'],
);

/// An island station without channels.
final Map<String, Object?> kmnbJson = stationJson(
  'KMNB',
  name: 'Kinmen',
  lat: 24.46,
  lon: 118.39,
  channels: const [],
);

/// A station without coordinates.
final Map<String, Object?> sslbJson = stationJson('SSLB', name: 'Shuili');

/// [nacbJson] and the others, decoded.
final Station nacb = Station.fromJson(nacbJson);

/// See [yhnbJson].
final Station yhnb = Station.fromJson(yhnbJson);

/// See [kmnbJson].
final Station kmnb = Station.fromJson(kmnbJson);

/// See [sslbJson].
final Station sslb = Station.fromJson(sslbJson);

/// An arrival of [nslc].
Map<String, Object?> arrivalJson(
  String nslc,
  String phase, {
  double? distance,
  double? radius,
  bool used = true,
}) => {
  'nslc': nslc,
  'phase': phase,
  'distance_km': distance,
  'azimuth': 0,
  'residual': 0.1,
  'weight': 1,
  'used': used,
  'radius_km': ?radius,
};

/// An origin off Hualien.
Map<String, Object?> originJson({
  double? lat = 23.95,
  double? lon = 121.6,
  double? erh = 1.8,
  List<Map<String, Object?>> arrivals = const [],
}) => {
  'time': 100,
  'lat': lat,
  'lon': lon,
  'depth_km': 14.6,
  'depth_fixed': false,
  'depth_source': 'free',
  'rms': 0.1,
  'erh_km': erh,
  'erz_km': 2.6,
  'gap_deg': 140,
  'dmin_km': 8,
  'quality': 'B',
  'quality_fit': 'A',
  'quality_geometry': 'B',
  'n_stations': 7,
  'n_p': 7,
  'n_s': 5,
  'velocity_model': 'taiwan_h14_1d',
  'unreliable': false,
  'arrivals': arrivals,
};

/// The catalogue's place of the same earthquake.
Map<String, Object?> referenceJson([String id = 'us7000qn1a']) => {
  'catalog_id': id,
  'time': 90,
  'lat': 23.9,
  'lon': 121.62,
  'depth_km': 14,
  'magnitude': 4.6,
  'mag_type': 'mb',
  'place': '13 km SSE of Hualien City, Taiwan',
};

/// An open event with [over] in it.
EventView eventOf([Map<String, Object?> over = const {}]) =>
    EventView.fromJson({'revision': 1, 'current_id': 'e1', ...over});

/// The engine's clock in the tests of automatic events.
const double nowS = 1794145800;

/// An automatic event that is [ageS] old at [nowS].
Map<String, Object?> autoJson(
  String id,
  double ageS, {
  String status = 'open',
  double? magnitude = 3.4,
  double? lat = 23.85,
}) => {
  'id': id,
  'status': status,
  'revision': 1,
  'created_at': nowS - ageS + 20,
  'updated_at': nowS - ageS + 20,
  'origin': {
    'time': nowS - ageS,
    'lat': lat ?? double.nan,
    'lon': 121.6,
    'depth_km': 12,
    'depth_fixed': false,
    'depth_source': 'free',
    'rms': 0.2,
    'quality': 'B',
  },
  'magnitude': magnitude == null ? null : {'value': magnitude, 'type': 'ML'},
  'picks': 14,
  'stations': 8,
  'place': null,
  'path': null,
};

/// [autoJson], decoded.
AutoEventItem auto(
  String id,
  double ageS, {
  String status = 'open',
  double? magnitude = 3.4,
  double? lat = 23.85,
}) => AutoEventItem.fromJson(
  autoJson(id, ageS, status: status, magnitude: magnitude, lat: lat),
);

/// A catalogue earthquake.
Map<String, Object?> quakeJson(
  String id, {
  double lat = 24,
  double lon = 121.5,
  double? magnitude = 5,
}) => {
  'id': id,
  'time': 20,
  'lat': lat,
  'lon': lon,
  'depth_km': 8,
  'magnitude': magnitude,
  'mag_type': 'mb',
  'place': 'Hualien',
};

/// [quakeJson], decoded.
CatalogItem quake(
  String id, {
  double lat = 24,
  double lon = 121.5,
  double? magnitude = 5,
}) => CatalogItem.fromJson(
  quakeJson(id, lat: lat, lon: lon, magnitude: magnitude),
);

/// A workspace event.
WorkspaceEvent workspaceEvent(
  String id,
  int number, {
  double? lat = 23.8,
  double? lon = 121.6,
  double? magnitude = 3.4,
}) => WorkspaceEvent.fromJson({
  'id': id,
  'number': number,
  'time': 100 + number,
  'lat': lat,
  'lon': lon,
  'depth_km': 12,
  'magnitude': magnitude == null ? null : {'value': magnitude, 'type': 'ML'},
  'n_picks': 8,
  'n_stations': 5,
  'located': lat != null,
});

/// A station at the latitude [lat] on the coast.
Station stationWith(String sta, double lat) =>
    Station.fromJson(stationJson(sta, lat: lat, lon: 121.6));
