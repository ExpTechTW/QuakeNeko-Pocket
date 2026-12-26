/// Events for this feature's tests, read from the engine's own JSON.
library;

import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';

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

/// The `auto_events` notice's items for [auto].
Map<String, Object?> autoJson(
  String id, [
  Map<String, Object?> over = const {},
]) => autoItem(id, {'origin': autoOrigin(), ...over});

/// Everything the event column lists: two automatic events, two earthquakes,
/// one saved event reviewed from the first.
List<EngineNotice> listNotices() => [
  notice('monitor', {'monitor': runningMonitor}),
  notice('auto_events', {
    'items': [
      autoJson('qn2', {
        'revision': 3,
        'place': '花蓮縣秀林鄉近海東方 12 公里',
        'magnitude': {
          'value': 6.3,
          'type': 'Mw',
          'lower_bound': true,
          'warnings': [fewStations],
        },
      }),
      autoJson('qn1', {'status': 'final'}),
    ],
  }),
  notice('catalog', {
    'catalog': {
      'state': 'ready',
      'fetched_at': at,
      'message': null,
      'items': [
        {
          'id': 'us1',
          'time': at,
          'lat': 23.5,
          'lon': 121.4,
          'depth_km': 12.5,
          'magnitude': 4.2,
          'mag_type': 'mb',
          'place': '18 km SSE of Hualien City, Taiwan',
        },
        {
          'id': 'us2',
          'time': at - 3600,
          'lat': 22.5,
          'lon': 120.4,
          'depth_km': null,
          'magnitude': null,
          'mag_type': null,
          'place': 'Taiwan region',
        },
      ],
    },
  }),
  notice('saved_events', {
    'dir': '/events',
    'items': [savedJson()],
  }),
];

/// A saved event reviewed from the automatic event `qn1`.
Map<String, Object?> savedJson() => {
  'path': '/events/20261109T194320Z_ML34.json',
  'name': '20261109T194320Z_ML34.json',
  'time': at,
  'magnitude': 3.4,
  'mag_type': 'ML',
  'n_picks': 14,
  'located': true,
  'lat': 23.9,
  'lon': 121.6,
  'source': {'kind': 'auto', 'id': 'qn1'},
};

/// An `event` notice of a view with [over].
EngineNotice eventNotice([Map<String, Object?> over = const {}]) =>
    notice('event', {
      'event': {
        'current_id': 'e1',
        'events': [
          {'id': 'e1', 'number': 1},
        ],
        ...over,
      },
    });

/// The engine's alert about the event [id].
EngineNotice alertNotice(String id, [Map<String, Object?> over = const {}]) =>
    notice('monitor_alert', {'event': autoJson(id, over)});

/// The monitor's list is [items] now.
EngineNotice autoNotice(List<Map<String, Object?>> items) =>
    notice('auto_events', {'items': items});

/// A magnitude of an automatic event.
Map<String, Object?> autoMagnitude(double value) => {
  'magnitude': {
    'value': value,
    'type': 'ML',
    'lower_bound': false,
    'warnings': <Object?>[],
  },
};

/// The system's notifications, on paper.
final class FakeNotifier implements EventNotifier {
  /// Whether they may be shown.
  bool allowed = true;

  /// What [show] throws, if anything.
  Exception? failure;

  /// Whether anybody asked the user.
  bool asked = false;

  /// What was shown.
  final List<({EventMessage message, String channel, bool sound})> shown = [];

  @override
  Future<bool> granted() async => allowed;

  @override
  Future<bool> request() async {
    asked = true;
    return allowed;
  }

  @override
  Future<void> show(
    EventMessage message, {
    required String channel,
    required bool sound,
  }) async {
    if (failure case final failure?) throw failure;
    shown.add((message: message, channel: channel, sound: sound));
  }

  /// The user taps the notification of an event; null before anybody listens.
  void Function(String id)? tap;

  /// The event whose notification started the app.
  String? launch;

  @override
  Future<void> listen(void Function(String id) onTap) async {
    // The system's answer never comes at once.
    await Future<void>.value();
    tap = onTap;
    if (launch case final launch?) onTap(launch);
  }
}
