import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/display/status_level.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';

import '../map_fixtures.dart';

void main() {
  group('stations', () {
    test('are filled with a wave row; without a place not drawn', () {
      final shown = shownStations(const [
        WaveRow('TW.NACB..BHN'),
        WaveRow('IU.TATO.00.BHZ'),
      ]);
      expect(shown, {'TW.NACB', 'IU.TATO'});
      expect(stationMarks([nacb, sslb, yhnb], shown: shown), [
        (
          code: 'TW.YHNB',
          at: (lat: 24.67, lon: 121.76),
          shown: false,
          health: StatusLevel.none,
          use: StationUse.unused,
          located: false,
        ),
        (
          code: 'TW.NACB',
          at: (lat: 24.17, lon: 121.6),
          shown: true,
          health: StatusLevel.none,
          use: StationUse.used,
          located: false,
        ),
      ]);
    });

    test('take what the event made of them, the excluded on top', () {
      final marks = stationMarks(
        [kmnb, yhnb, nacb],
        shown: const {'TW.NACB', 'TW.YHNB', 'TW.KMNB'},
        forMagnitude: const {'TW.YHNB'},
        forLocation: const {'TW.NACB', 'TW.YHNB'},
        qc: const {'TW.KMNB': 'baseline_drift'},
        health: const {
          'TW.NACB': StatusLevel.ok,
          'TW.YHNB': StatusLevel.warn,
          'TW.KMNB': StatusLevel.danger,
        },
      );
      expect(
        [
          for (final mark in marks)
            (mark.code, mark.health, mark.use, mark.located),
        ],
        [
          ('TW.NACB', StatusLevel.ok, StationUse.used, true),
          ('TW.YHNB', StatusLevel.warn, StationUse.magnitude, false),
          ('TW.KMNB', StatusLevel.danger, StationUse.excluded, false),
        ],
      );
      // A wave row alone is no use once an event is on the map.
      expect(
        stationMarks(
          [nacb, yhnb],
          shown: const {'TW.NACB', 'TW.YHNB'},
          forMagnitude: const {'TW.YHNB'},
        ).map((mark) => mark.use),
        [StationUse.unused, StationUse.magnitude],
      );
    });

    test('that record teleseismic waves are not excluded', () {
      expect(
        stationMarks(
          [nacb, yhnb],
          forMagnitude: const {'TW.YHNB'},
          forLocation: const {'TW.NACB', 'TW.YHNB'},
          qc: const {'TW.NACB': 'teleseismic', 'TW.YHNB': 'teleseismic'},
        ).map((mark) => mark.use),
        [StationUse.used, StationUse.magnitude],
      );
    });

    test('of the event are its used arrivals, else its picks', () {
      final event = eventOf({
        'origin': originJson(
          arrivals: [
            arrivalJson('TW.NACB..BHZ', 'P'),
            arrivalJson('TW.KMNB..BHZ', 'P', used: false),
          ],
        ),
      });
      expect(locateStations(event, null), {'TW.NACB'});
      final picked = eventOf({
        'origin': originJson(),
        'picks': [
          {'id': '1', 'nslc': 'TW.YULB..BHZ', 'phase': 'P', 'time': 1},
        ],
      });
      expect(locateStations(picked, null), {'TW.YULB'});
    });

    test('of the magnitude are the headline, else all', () {
      Map<String, Object?> magnitude(
        String type,
        List<String> stations, {
        double? value = 2.6,
        bool? preferred,
      }) => {
        'mag_type': type,
        'value': value,
        'n_used': 2,
        'stations': stations,
        'preferred': ?preferred,
      };
      Set<String> of(List<Map<String, Object?>> magnitudes) =>
          magnitudeStations(
            eventOf({'origin': originJson(), 'magnitudes': magnitudes}),
            null,
          );
      expect(
        of([
          magnitude('ML', ['TW.NACB', 'TW.YULB']),
        ]),
        {'TW.NACB', 'TW.YULB'},
      );
      // The headline the engine marks: here an Mwp read on distant stations.
      expect(
        of([
          magnitude('ML', ['TW.NACB'], preferred: false),
          magnitude('Mwp', ['IU.ANMO', 'IU.MAJO'], preferred: true),
        ]),
        {'IU.ANMO', 'IU.MAJO'},
      );
      expect(
        of([
          magnitude('ML', const []),
          magnitude('Mw', ['TW.NACB']),
          magnitude('Mb', ['TW.YHNB'], value: null),
        ]),
        {'TW.NACB'},
      );
    });

    test('are the monitor event while no event is located', () {
      const monitor = MonitorCirclesView(
        eventId: 'auto-1',
        lat: 23.7,
        lon: 121.8,
        depthKm: 20,
        erhKm: 5,
        circles: [
          ArrivalCircleItem(
            station: 'TW.NACB',
            lat: 24.17,
            lon: 121.6,
            phase: 'P',
            distanceKm: 52,
            residual: 0.1,
            radiusKm: 52.6,
          ),
        ],
        magnitudeStations: ['TW.SSLB'],
      );
      expect(magnitudeStations(null, monitor), {'TW.SSLB'});
      expect(locateStations(eventOf(), monitor), {'TW.NACB'});
      final located = eventOf({'origin': originJson()});
      expect(magnitudeStations(located, monitor), isEmpty);
      expect(locateStations(located, monitor), isEmpty);
    });
  });

  test('sizes a circle from its magnitude and clamps it', () {
    for (final (magnitude, radius) in const [
      (null, 4.0),
      (double.nan, 4.0),
      (0.0, 4.0),
      (3.0, 4.0),
      (5.0, 10.0),
      (8.0, 18.0),
      (10.0, 18.0),
    ]) {
      expect(magnitudeRadius(magnitude), radius, reason: 'M$magnitude');
    }
    expect(magnitudeRadius(4.2), closeTo(7.6, 1e-9));
  });

  test('skips an earthquake without a place and marks the loaded one', () {
    expect(
      catalogMarks([
        quake('bad', lat: double.nan),
        quake('far', lon: double.infinity),
        quake('none', magnitude: null),
        quake('ok'),
      ], loadedId: 'ok'),
      [
        (id: 'none', at: (lat: 24, lon: 121.5), radius: 4, loaded: false),
        (id: 'ok', at: (lat: 24, lon: 121.5), radius: 10, loaded: true),
      ],
    );
  });

  group('automatic events', () {
    test('of the last 24 hours, without withdrawn ones, newest last', () {
      final marks = autoMarks(
        [
          auto('new', 60),
          auto('gone', 30, status: 'withdrawn'),
          auto('final', 3600, status: 'final'),
          auto('edge', autoWindowS, status: 'final'),
          auto('old', autoWindowS + 1, status: 'final'),
          auto('nowhere', 30, lat: null),
        ],
        now: nowS,
        openedId: 'final',
      );
      expect(
        [
          for (final mark in marks)
            (mark.id, mark.finished, mark.newest, mark.opened),
        ],
        [
          ('edge', true, false, false),
          ('final', true, false, true),
          ('new', false, true, false),
        ],
      );
      expect(marks.last.at, (lat: 23.85, lon: 121.6));
    });

    test('are sized like the catalogue', () {
      expect(
        [
          for (final mark in autoMarks([
            auto('none', 20, magnitude: null),
            auto('big', 10, magnitude: 5),
          ], now: nowS))
            (mark.id, mark.radius),
        ],
        [('none', 4.0), ('big', 10.0)],
      );
    });

    test('need a clock, and follow a replay', () {
      expect(autoMarks([auto('a', 10)], now: null), isEmpty);
      expect(autoMarks([auto('a', 10)], now: double.nan), isEmpty);
      final old = auto('replayed', 400 * 86400 + 60);
      expect(autoMarks([old], now: nowS), isEmpty);
      expect(autoMarks([old], now: nowS - 400 * 86400).map((mark) => mark.id), [
        'replayed',
      ]);
    });
  });

  test('workspace events: the located ones, the current one last', () {
    final events = [
      workspaceEvent('a', 1, magnitude: 5),
      workspaceEvent('b', 2, lat: null, lon: null),
      workspaceEvent('c', 12, magnitude: null),
    ];
    expect(
      [
        for (final mark in workspaceMarks(events, currentId: 'a'))
          (mark.id, mark.number, mark.current, mark.radius),
      ],
      [('c', 12, false, 4.0), ('a', 1, true, 10.0)],
    );
    // An unknown current event leaves the list's order.
    expect(workspaceMarks(events, currentId: 'gone').map((mark) => mark.id), [
      'a',
      'c',
    ]);
  });

  group('circles', () {
    final byCode = {
      for (final station in [nacb, kmnb, yhnb, sslb]) station.code: station,
    };

    test('of the used arrivals, S under P', () {
      final event = eventOf({
        'origin': originJson(
          arrivals: [
            arrivalJson('TW.NACB..BHZ', 'P', distance: 30, radius: 31.2),
            arrivalJson('TW.NACB..BHN', 'S', distance: 30, radius: 29.6),
            // The same station and phase once.
            arrivalJson('TW.NACB..HHZ', 'P', distance: 30, radius: 99),
            arrivalJson('TW.KMNB..BHZ', 'P', distance: 120),
            arrivalJson('TW.YHNB..BHZ', 'P', radius: 59, used: false),
            // No place, and no circle for another phase.
            arrivalJson('TW.SSLB..BHZ', 'P', distance: 40),
            arrivalJson('TW.YHNB..BHZ', 'Pn', distance: 40),
          ],
        ),
      });
      final (:circles, :erh) = arrivalCircles(event, byCode, null);
      expect(
        [
          for (final circle in circles)
            (circle.isP, circle.station, circle.radiusKm, circle.dense),
        ],
        [
          (false, 'TW.NACB', 29.6, false),
          (true, 'TW.KMNB', 120.0, false),
          (true, 'TW.NACB', 31.2, false),
        ],
      );
      expect(erh, isNull);
    });

    test('of the monitor event with its error circle, else', () {
      ArrivalCircleItem circle(String station, String phase, double radius) =>
          ArrivalCircleItem(
            station: station,
            lat: 24.17,
            lon: 121.6,
            phase: phase,
            distanceKm: 52,
            residual: 0.1,
            radiusKm: radius,
          );
      final (:circles, :erh) = arrivalCircles(
        eventOf(),
        byCode,
        MonitorCirclesView(
          eventId: '20261213055907',
          lat: 23.74,
          lon: 121.81,
          depthKm: 16.9,
          erhKm: 0.7,
          circles: [
            circle('TW.NACB', 'P', 52.6),
            circle('TW.NACB', 'S', 51.6),
            circle('TW.NACB', 'P', 0),
          ],
        ),
      );
      expect(circles.map((circle) => circle.isP), [false, true]);
      expect(erh, (at: (lat: 23.74, lon: 121.81), radiusKm: 0.7));
    });

    test('are fainter when there are many', () {
      final many = [
        for (var i = 0; i <= denseCircles; i++)
          stationWith('S$i', 24 + i / 100),
      ];
      final event = eventOf({
        'origin': originJson(
          arrivals: [
            for (final station in many)
              arrivalJson('${station.code}..BHZ', 'P', distance: 10),
          ],
        ),
      });
      final (:circles, erh: _) = arrivalCircles(event, {
        for (final station in many) station.code: station,
      }, null);
      expect(circles, hasLength(denseCircles + 1));
      expect(circles.every((circle) => circle.dense), isTrue);
    });
  });

  test('a ring is closed, starts in the north and keeps its radius', () {
    const centre = (lat: 23.95, lon: 121.6);
    final ring = circleRing(centre, 10, steps: 32);
    expect(ring, hasLength(33));
    expect(ring.first, ring.last);
    for (final point in ring) {
      expect(distanceKm(centre, point), closeTo(10, 1e-6));
    }
    expect(ring.first.lon, closeTo(121.6, 1e-9));
    expect(ring.first.lat, greaterThan(23.95));
  });

  test('a star has five tips, the first one up', () {
    final points = starPoints(10, 10, outer: 8, inner: 3);
    expect(points, hasLength(10));
    expect(points.first.x, closeTo(10, 1e-9));
    expect(points.first.y, closeTo(2, 1e-9));
  });
}
