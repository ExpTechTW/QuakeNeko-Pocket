/// Intensity maps for the tests, as models and as the engine sends them.
library;

import 'package:quakeneko_pocket/core/engine/model/intensity.dart';

/// A reading of [label].
ScaleReading reading(double value, String label, int level) =>
    ScaleReading(value: value, label: label, level: level);

/// A station that measured next to nothing: level I on MMI and CSIS, and
/// exactly 0 on the others.
StationScales quietScales({
  ScaleReading? cwa,
  ScaleReading? cwaOld,
  ScaleReading? lpgm,
  double pgaGal = 0,
  double pgaAxisGal = 0,
  double pgvCmS = 0,
}) => StationScales(
  cwa: cwa ?? reading(0, '0', 0),
  cwaOld: cwaOld ?? reading(0, '0', 0),
  jma: reading(0, '0', 0),
  lpgm: lpgm ?? reading(0, '0', 0),
  mmi: reading(0.4, 'I', 1),
  csis: reading(0.2, 'I', 1),
  pgaGal: pgaGal,
  pgaAxisGal: pgaAxisGal,
  pgvCmS: pgvCmS,
);

/// The station [code] with [scales].
StationIntensity stationAt(
  String code,
  StationScales? scales, {
  IntensityStatus status = IntensityStatus.ok,
  double lat = 24,
  double lon = 121,
}) => StationIntensity(
  station: code,
  name: code,
  lat: lat,
  lon: lon,
  instrument: '$code..HN',
  status: status,
  start: 0,
  end: 60,
  triaxial: true,
  scales: scales,
);

/// The map of [stations] over [t0]–[t1].
IntensityMapView mapOf(
  List<StationIntensity> stations, {
  int id = 1,
  double t0 = 0,
  double t1 = 60,
}) => IntensityMapView(
  id: id,
  t0: t0,
  t1: t1,
  total: stations.length,
  measured: stations.where((s) => s.status == IntensityStatus.ok).length,
  cached: false,
  stations: stations,
);

Map<String, Object?>? _readingJson(ScaleReading? r) =>
    r == null ? null : {'value': r.value, 'class': r.label, 'level': r.level};

/// [view] in the engine's JSON.
Map<String, Object?> mapJson(IntensityMapView view) => {
  'id': view.id,
  't0': view.t0,
  't1': view.t1,
  'total': view.total,
  'measured': view.measured,
  'cached': view.cached,
  'stations': [
    for (final s in view.stations)
      {
        'station': s.station,
        'name': s.name,
        'lat': s.lat,
        'lon': s.lon,
        'instrument': s.instrument,
        'status': s.status.wire,
        'start': s.start,
        'end': s.end,
        'triaxial': s.triaxial,
        'scales': switch (s.scales) {
          null => null,
          final scales => {
            'cwa': _readingJson(scales.cwa),
            'cwa_old': _readingJson(scales.cwaOld),
            'jma': _readingJson(scales.jma),
            'lpgm': _readingJson(scales.lpgm),
            'mmi': _readingJson(scales.mmi),
            'csis': _readingJson(scales.csis),
            'pga_gal': scales.pgaGal,
            'pga_axis_gal': scales.pgaAxisGal,
            'pgv_cm_s': scales.pgvCmS,
          },
        },
      },
  ],
};
