/// What the station tests push into a window.
library;

import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../../map/map_fixtures.dart';

/// The stations of the tests: two of TW, one of IU.
final List<Map<String, Object?>> stationsJson = [
  nacbJson,
  stationJson(
    'YHNB',
    name: 'Yeheng',
    lat: 24.67,
    lon: 121.37,
    channels: const ['HHZ', 'HHN', 'HHE'],
  ),
  stationJson('TATO', name: 'Taipei', net: 'IU', lat: 24.97, lon: 121.5),
];

/// The notice of [stations].
EngineNotice stationsNotice([List<Map<String, Object?>>? stations]) =>
    notice('stations', {'stations': stations ?? stationsJson});

/// The latency of [channels]: they are live.
EngineNotice liveNotice(Iterable<String> channels) => notice('stats', {
  'now': nowS,
  'latency': [
    for (final nslc in channels) {'nslc': nslc, 'latency_s': 1.0},
  ],
});

/// One connected source that streams [streams].
Map<String, Object?> sourceJson(
  String id, {
  List<String> streams = const [],
  int available = 0,
  String phase = 'connected',
}) => {
  'id': id,
  'name': id.toUpperCase(),
  'protocol': 'seedlink',
  'endpoint': 'example.org:18000',
  'phase': phase,
  'detail': '',
  'channels': streams.length,
  'streams': streams,
  'available_stations': available,
};

/// The notice of [sources].
EngineNotice sourcesNotice(List<Map<String, Object?>> sources) =>
    notice('sources', {'sources': sources});

/// The channels [window] draws.
List<String> rowsOf(FakeWindow window) => [
  for (final row in window.scope.workspace.state.rows) row.nslc,
];

/// How often [command] was sent.
int callsOf(FakeWindow window, String command) =>
    window.engine.calls.where((call) => call.$1 == command).length;
