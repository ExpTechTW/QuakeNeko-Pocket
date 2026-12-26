import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';

List<WaveRow> _rows(List<String> nslcs) => nslcs.map(WaveRow.new).toList();

const _stations = [
  Station(net: 'TW', sta: 'NACB', name: '', lat: 24.173, lon: 121.595),
  Station(net: 'TW', sta: 'KMNB', name: '', lat: 24.464, lon: 118.388),
  Station(net: 'TW', sta: 'YULB', name: '', lat: 23.392, lon: 121.298),
  Station(net: 'IU', sta: 'TATO', name: '', lat: 24.975, lon: 121.497),
  Station(net: 'TW', sta: 'NOPOS', name: ''),
];

void main() {
  group('the height of a row', () {
    test('is a share of the pane until it would be too short', () {
      expect(rowLayout(8, 520), (
        rowPx: 65.0,
        contentPx: 520.0,
        scrolls: false,
      ));
      expect(rowLayout(10, 480), (
        rowPx: 48.0,
        contentPx: 480.0,
        scrolls: false,
      ));
      expect(rowLayout(11, 480), (
        rowPx: 48.0,
        contentPx: 528.0,
        scrolls: true,
      ));
      expect(rowLayout(0, 500), (rowPx: 48.0, contentPx: 0.0, scrolls: false));
      expect(rowLayout(4, 0).contentPx, 0);
    });

    test('is the one that was set, within its limits', () {
      expect(rowLayout(4, 500, fixedPx: 160), (
        rowPx: 160.0,
        contentPx: 640.0,
        scrolls: true,
      ));
      expect(rowLayout(2, 500, fixedPx: 120), (
        rowPx: 120.0,
        contentPx: 240.0,
        scrolls: false,
      ));
      expect(rowLayout(3, 500, fixedPx: 20).rowPx, 48);
      expect(rowLayout(3, 500, fixedPx: 999).rowPx, 360);
      expect(clampRowHeightPx(double.nan), 48);
    });

    test('says which row is under a finger', () {
      expect(rowAtY(0, 48, 3), 0);
      expect(rowAtY(47.9, 48, 3), 0);
      expect(rowAtY(48, 48, 3), 1);
      expect(rowAtY(143.9, 48, 3), 2);
      expect(rowAtY(144, 48, 3), isNull);
      expect(rowAtY(-1, 48, 3), isNull);
      expect(rowAtY(10, 0, 3), isNull);
    });
  });

  test('the selected rows share a kind, or are mixed', () {
    const list = [
      WaveRow('TW.A..BHZ'),
      WaveRow('TW.B..BHZ'),
      WaveRow('TW.C..BHZ', RowKind.spectrogram),
    ];
    expect(commonKind(list, const []), (kind: null, mixed: false));
    expect(commonKind(list, const ['TW.A..BHZ', 'TW.B..BHZ']), (
      kind: RowKind.wave,
      mixed: false,
    ));
    expect(commonKind(list, const ['TW.A..BHZ', 'TW.C..BHZ']), (
      kind: null,
      mixed: true,
    ));
    expect(commonKind(list, const ['TW.GONE..BHZ']), (
      kind: null,
      mixed: false,
    ));
  });

  group('rows sort', () {
    List<String> sorted(
      List<String> nslcs,
      SortOrder order, {
      ({double lat, double lon})? epicentre,
      List<({String nslc, String phase, double time})> picks = const [],
    }) => [
      for (final row in sortRows(
        _rows(nslcs),
        order,
        stations: _stations,
        epicentre: epicentre,
        picks: picks,
      ))
        row.nslc,
    ];

    test('by station code, components Z, N, E', () {
      expect(
        sorted([
          'TW.YULB..BHE',
          'TW.KMNB..BHZ',
          'TW.YULB..BHZ',
          'IU.TATO.00.BHZ',
          'TW.YULB..BHN',
        ], SortOrder.station),
        [
          'TW.KMNB..BHZ',
          'IU.TATO.00.BHZ',
          'TW.YULB..BHZ',
          'TW.YULB..BHN',
          'TW.YULB..BHE',
        ],
      );
      expect(['BHZ', 'BH1', 'HHE', 'BHX', ''].map(componentRank), [
        0,
        1,
        2,
        3,
        3,
      ]);
    });

    test('by distance, unknown positions last', () {
      const list = [
        'TW.KMNB..BHZ',
        'TW.NOPOS..BHZ',
        'IU.TATO.00.BHZ',
        'TW.NACB..BHN',
        'TW.NACB..BHZ',
        'TW.YULB..BHZ',
      ];
      expect(
        sorted(list, SortOrder.distance, epicentre: (lat: 23.95, lon: 121.6)),
        [
          'TW.NACB..BHZ',
          'TW.NACB..BHN',
          'TW.YULB..BHZ',
          'IU.TATO.00.BHZ',
          'TW.KMNB..BHZ',
          'TW.NOPOS..BHZ',
        ],
      );
      // Without an epicentre every distance is unknown.
      expect(sorted(list, SortOrder.distance), sorted(list, SortOrder.station));
    });

    test('by the first P of the station, stations without one last', () {
      expect(
        sorted(
          ['TW.KMNB..BHZ', 'TW.YULB..BHZ', 'TW.NACB..BHZ', 'TW.NACB..BHE'],
          SortOrder.pTime,
          picks: const [
            (nslc: 'TW.YULB..BHZ', phase: 'P', time: 105),
            (nslc: 'TW.NACB..BHN', phase: 'P', time: 101),
            (nslc: 'TW.NACB..BHZ', phase: 'S', time: 99),
            (nslc: 'TW.YULB..BHZ', phase: 'P', time: 104),
          ],
        ),
        ['TW.NACB..BHZ', 'TW.NACB..BHE', 'TW.YULB..BHZ', 'TW.KMNB..BHZ'],
      );
    });
  });

  test('the epicentre is the origin, else the catalogue reference', () {
    EventView event({Object? origin}) => EventView.fromJson({
      'origin': origin,
      'reference': {'catalog_id': 'x', 'time': 0, 'lat': 23.9, 'lon': 121.6},
    });
    expect(epicentreOf(EventView.empty), isNull);
    expect(epicentreOf(event()), (lat: 23.9, lon: 121.6));
    expect(epicentreOf(event(origin: {'lat': 24.0, 'lon': 121.7})), (
      lat: 24.0,
      lon: 121.7,
    ));
    expect(epicentreOf(event(origin: {'lat': null, 'lon': null})), (
      lat: 23.9,
      lon: 121.6,
    ));
  });

  test('live data that has not come yet has no caption', () {
    expect(CoverageState.values.map(CoverageCaption.of).nonNulls, [
      CoverageCaption.loading,
      CoverageCaption.empty,
      CoverageCaption.failed,
    ]);
  });

  test('the caption that matters most goes to the label', () {
    expect(labelCaption(const []), isNull);
    expect(
      labelCaption(const [(caption: CoverageCaption.empty, fits: true)]),
      isNull,
    );
    expect(
      labelCaption(const [
        (caption: CoverageCaption.loading, fits: false),
        (caption: CoverageCaption.empty, fits: false),
        (caption: CoverageCaption.failed, fits: true),
      ]),
      CoverageCaption.empty,
    );
    expect(
      labelCaption(const [
        (caption: CoverageCaption.failed, fits: false),
        (caption: CoverageCaption.empty, fits: false),
      ]),
      CoverageCaption.failed,
    );
  });
}
