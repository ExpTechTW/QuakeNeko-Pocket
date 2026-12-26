/// Ported from `event/load.test.ts`. `replaceRows` is
/// `WorkspaceActions.replaceRows` here, and tested there.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/event_load.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

Station _station(String sta, [double? lat, double? lon]) =>
    Station(net: 'TW', sta: sta, name: sta, lat: lat, lon: lon);

// Hualien-ish; NACB 24.6 km, SSLB 68.6 km, YULB 69.6 km, KMNB 331 km.
const _epicentre = (lat: 23.952, lon: 121.604);
final List<Station> _stations = [
  _station('KMNB', 24.464, 118.388),
  _station('NACB', 24.173, 121.595),
  _station('SSLB', 23.787, 120.954),
  _station('YULB', 23.392, 121.298),
  _station('NOPOS'),
];

const _reference = EventReference(
  catalogId: 'us1',
  time: 1000,
  lat: 23.952,
  lon: 121.604,
  depthKm: 14,
  magnitude: 4.6,
  magType: 'mb',
  place: 'Hualien',
);

OriginView _origin(double lat, double lon) =>
    OriginView.fromJson({'lat': lat, 'lon': lon});

PickItem _pick(String nslc, double time) =>
    PickItem.fromJson({'nslc': nslc, 'phase': 'P', 'time': time});

void main() {
  test('each instrument keeps its Z, else its first channel', () {
    expect(
      verticalChannels([
        'TW.NACB..BHE',
        'TW.NACB..BHN',
        'TW.NACB..BHZ',
        'TW.NACB..HHZ',
        'TW.NACB..HHE',
        'IU.TATO.00.BH1',
        'IU.TATO.00.BH2',
        'IU.TATO.10.BHZ',
        'bad',
        'TW.YULB..EHN',
      ]),
      [
        'TW.NACB..BHZ',
        'TW.NACB..HHZ',
        'IU.TATO.00.BH1',
        'IU.TATO.10.BHZ',
        'TW.YULB..EHN',
      ],
    );
    expect(verticalChannels([]), isEmpty);
  });

  test('distances are along a great circle', () {
    expect(distanceKm(0, 0, 0, 1), closeTo(111.19, 0.05));
    expect(distanceKm(24, 121, 24, 121), 0);
    expect(
      distanceKm(_epicentre.lat, _epicentre.lon, 24.173, 121.595),
      closeTo(24.6, 0.5),
    );
  });

  test('stations go by distance, unknown ones last in their order', () {
    expect(
      sortChannels(
        [
          'TW.KMNB..BHZ',
          'TW.NOPOS..BHZ',
          'TW.YULB..BHZ',
          'TW.ZZZ..BHZ',
          'TW.NACB..BHZ',
          'TW.SSLB..BHZ',
        ],
        _stations,
        _epicentre,
      ),
      [
        'TW.NACB..BHZ',
        'TW.SSLB..BHZ',
        'TW.YULB..BHZ',
        'TW.KMNB..BHZ',
        'TW.NOPOS..BHZ',
        'TW.ZZZ..BHZ',
      ],
    );
  });

  test('without an epicentre they go by first pick', () {
    expect(
      sortChannels(
        ['TW.KMNB..BHZ', 'TW.YULB..BHZ', 'TW.NACB..BHZ'],
        _stations,
        null,
        [
          _pick('TW.YULB..BHN', 1012),
          _pick('TW.NACB..BHZ', 1005),
          _pick('TW.YULB..BHZ', 1009),
        ],
      ),
      ['TW.NACB..BHZ', 'TW.YULB..BHZ', 'TW.KMNB..BHZ'],
    );
  });

  test('the epicentre is the reference, else the origin', () {
    final origin = _origin(22, 120);
    expect(epicentreOf(EventView.empty), isNull);
    expect(epicentreOf(EventView.empty.copyWith(origin: origin)), (
      lat: 22.0,
      lon: 120.0,
    ));
    expect(
      epicentreOf(
        EventView.empty.copyWith(origin: origin, reference: _reference),
      ),
      _epicentre,
    );
  });

  test('an opened event shows its verticals, nearest first', () {
    final event = EventView.empty.copyWith(
      reference: _reference,
      scope: const EventScope(
        t0: 970,
        t1: 1150,
        channels: [
          'TW.SSLB..BHE',
          'TW.SSLB..BHZ',
          'TW.NACB..BHE',
          'TW.NACB..BHZ',
          'TW.YULB..BHZ',
        ],
      ),
    );
    expect(eventRows(event, _stations), [
      'TW.NACB..BHZ',
      'TW.SSLB..BHZ',
      'TW.YULB..BHZ',
    ]);
    expect(
      eventRows(EventView.empty.copyWith(reference: _reference), _stations),
      isEmpty,
    );
  });

  test('its window is the scope, else 30 s before to 150 s after', () {
    const scope = EventScope(t0: 100, t1: 280, channels: []);
    final event = EventView.empty.copyWith(reference: _reference);
    expect(loadWindow(event.copyWith(scope: scope)), (t0: 100.0, t1: 280.0));
    expect(loadWindow(event), (t0: 970.0, t1: 1150.0));
    expect(
      loadWindow(
        EventView.empty.copyWith(
          scope: const EventScope(t0: 5, t1: 5, channels: []),
        ),
      ),
      isNull,
    );
    expect(loadWindow(EventView.empty), isNull);
  });
}
