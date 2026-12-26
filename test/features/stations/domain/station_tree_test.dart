import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/station_health.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/stations/domain/station_tree.dart';

Station _station(
  String code, {
  String name = '',
  List<String> channels = const ['HHZ', 'HHN', 'HHE'],
  double? lat,
  double? lon,
}) {
  final [net, sta] = code.split('.');
  return Station(
    net: net,
    sta: sta,
    name: name,
    lat: lat,
    lon: lon,
    channels: [
      for (final cha in channels)
        cha.contains('.')
            ? StationChannel(loc: cha.split('.')[0], cha: cha.split('.')[1])
            : StationChannel(loc: '', cha: cha),
    ],
  );
}

SourceStatusView _source(
  String id,
  List<String> streams, {
  int available = 0,
}) => SourceStatusView(
  id: id,
  name: id.toUpperCase(),
  protocol: SourceProtocol.seedlink,
  endpoint: '',
  phase: LinkPhase.connected,
  detail: '',
  channels: streams.length,
  streams: streams,
  availableStations: available,
);

/// The rows as short lines: indents say what stands under what.
List<String> _lines(TreeInput input) => [
  for (final row in stationTree(input))
    switch (row) {
      DistanceHeading() => 'by distance',
      SourceHeading() => '${row.open ? 'v' : '>'} ${row.name} ${row.count}',
      NetworkHeading() =>
        '${row.nested ? '  ' : ''}'
            '${row.open ? 'v' : '>'} ${row.net} ${row.count}',
      StationRow(:final km) =>
        '${row.nested ? '    ' : '  '}'
            '${row.open ? 'v' : '>'} ${row.station.code}'
            '${km == null ? '' : ' ${km.round()}'}',
      InstrumentRow() =>
        '      ${row.instrument.label}: '
            '${row.instrument.components.map((item) => item.code).join()}',
      ServerHeading() => 'server ${row.count}',
      ServerStationRow(:final group) =>
        '  + ${group.code} ${group.streams.map(ServerStreams.labelOf).join(' ')}',
    },
];

void main() {
  final nacb = _station(
    'TW.NACB',
    name: 'Nanao',
    channels: ['BHZ', 'BHN', 'BHE', '00.HHZ', '00.HHN'],
    lat: 24.17,
    lon: 121.59,
  );
  final yhnb = _station('TW.YHNB', name: 'Yeheng', lat: 24.67, lon: 121.37);
  final tato = _station('IU.TATO', name: 'Taipei');
  final stations = [nacb, tato, yhnb];

  test('networks stand open and stations closed', () {
    expect(_lines(TreeInput(stations: stations)), [
      'v TW 2',
      '  > TW.NACB',
      '  > TW.YHNB',
      'v IU 1',
      '  > IU.TATO',
    ]);
  });

  test('an open station has one line per instrument', () {
    final folds = const TreeFolds()
        .toggleStation('TW.NACB', 'TW.NACB')
        .toggleNet('IU');
    expect(_lines(TreeInput(stations: stations, folds: folds)), [
      'v TW 2',
      '  v TW.NACB',
      '      BH: ZNE',
      '      00 HH: ZN',
      '  > TW.YHNB',
      '> IU 1',
    ]);
  });

  test('a station that starts open closes with one tap under its source', () {
    const folds = TreeFolds(openStations: {'TW.NACB'});
    expect(folds.isOpen('src/TW.NACB', 'TW.NACB'), isTrue);
    final closed = folds.toggleStation('src/TW.NACB', 'TW.NACB');
    expect(closed.openStations, isEmpty);
    expect(closed.toggleStation('src/TW.NACB', 'TW.NACB').openStations, {
      'src/TW.NACB',
    });
  });

  test('a source keeps only the channels it streams', () {
    final sources = [
      _source('a', ['TW.NACB..BHZ', 'TW.NACB..BHN', 'TW.NACB..BHE']),
      _source('b', ['TW.NACB.00.HHZ', 'TW.NACB.00.HHN', 'TW.YHNB..HHZ']),
    ];
    final folds = const TreeFolds(openStations: {'TW.NACB'}).toggleNet('b/TW');
    expect(
      _lines(TreeInput(stations: stations, sources: sources, folds: folds)),
      [
        // What no source streams stays with the first.
        'v A 3',
        '  v TW 2',
        '    v TW.NACB',
        '      BH: ZNE',
        '    > TW.YHNB',
        '  v IU 1',
        '    > IU.TATO',
        'v B 2',
        '  > TW 2',
      ],
    );
  });

  test('a search opens what it finds, and a source name keeps all of it', () {
    final sources = [
      _source('alpha', ['TW.NACB..BHZ', 'TW.NACB..BHN', 'TW.NACB..BHE']),
      _source('beta', ['TW.YHNB..HHZ', 'TW.YHNB..HHN', 'TW.YHNB..HHE']),
    ];
    final folds = const TreeFolds().toggleSource('beta').toggleNet('beta/TW');
    TreeInput search(String query) => TreeInput(
      stations: [nacb, yhnb],
      sources: sources,
      query: query,
      folds: folds,
    );
    expect(_lines(search(' yeheng ')), [
      'v BETA 1',
      '  v TW 1',
      '    v TW.YHNB',
      '      HH: ZNE',
    ]);
    expect(_lines(search('BETA')), hasLength(4));
    expect(_lines(search('nothing')), isEmpty);
  });

  test('a level keeps its stations with their groups open', () {
    final health = {
      'TW.NACB': const StationHealth(status: ChannelHealth.ready),
      'TW.YHNB': const StationHealth(status: ChannelHealth.anomaly),
      'IU.TATO': StationHealth.noData,
    };
    final folds = const TreeFolds().toggleNet('TW');
    TreeInput at(StatusLevel? level) => TreeInput(
      stations: stations,
      health: health,
      level: level,
      folds: folds,
    );
    expect(_lines(at(null)).first, '> TW 2');
    expect(_lines(at(StatusLevel.danger)), ['v TW 1', '  > TW.YHNB']);
    // Without the health of the stations a level means nothing.
    expect(
      const TreeInput(stations: [], level: StatusLevel.ok).narrowing,
      isFalse,
    );
  });

  test('an epicentre orders the stations, the unlocated last', () {
    final input = TreeInput(
      stations: stations,
      epicentre: (lat: 24.6, lon: 121.4),
    );
    expect(_lines(input), [
      'by distance',
      '  > TW.YHNB 8',
      '  > TW.NACB 52',
      '  > IU.TATO',
    ]);
  });

  test('the streams of a server follow the stations of a search', () {
    const streams = [
      'IU.TATO.00.BHZ',
      'IU.TATO.00.BH1',
      'IU.TATO.10.BHZ',
      'TW.SSLB..HHN',
      'TW.SSLB..HHE',
    ];
    expect(_lines(TreeInput(stations: [tato], query: 'a', streams: streams)), [
      'v IU 1',
      '  v IU.TATO',
      '      HH: ZNE',
      'server 5',
      '  + IU.TATO 00.BHZ 00.BH1 10.BHZ',
      '  + TW.SSLB HHN HHE',
    ]);
    expect(
      stationTree(const TreeInput(stations: [], streams: streams)),
      isEmpty,
    );
    final [taipei, sslb] = serverStreamsByStation(streams);
    expect(taipei.shown, ['IU.TATO.00.BHZ', 'IU.TATO.10.BHZ']);
    expect(sslb.shown, ['TW.SSLB..HHN']);
  });

  test('every row has a key of its own', () {
    final rows = stationTree(
      TreeInput(
        stations: stations,
        sources: [
          _source('a', ['TW.NACB..BHZ']),
          _source('b', ['TW.NACB.00.HHZ']),
        ],
        query: 'n',
        streams: const ['TW.NACB..LHZ'],
      ),
    );
    expect(rows.map((row) => row.key).toSet(), hasLength(rows.length));
  });

  test('the stations with rows start open; the largest server counts', () {
    expect(stationsWithRows(stations, {'TW.YHNB..HHZ', 'XX.GONE..HHZ'}), {
      'TW.YHNB',
    });
    expect(availableStationCount(const []), 0);
    expect(
      availableStationCount([
        _source('a', const [], available: 12),
        _source('b', const [], available: 7),
      ]),
      12,
    );
  });
}
