import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/review/domain/picker_stations.dart';

HistorySourceOption _source(String id) => HistorySourceOption(
  id: id,
  name: 'Archive $id',
  protocol: SourceProtocol.fdsn,
  endpoint: '',
  filter: '',
);

Station _station(String sta, {double? lat = 24, String name = ''}) =>
    Station(net: 'TW', sta: sta, name: name, lat: lat, lon: 121);

void main() {
  final sources = [_source('a'), _source('b')];
  final catalogs = {
    'a': HistorySourceCatalog(
      id: 'a',
      stations: [
        _station('NACB', name: 'Taroko'),
        _station('NOWHERE', lat: null),
        _station('LOST', lat: double.nan),
      ],
      error: null,
    ),
    'b': HistorySourceCatalog(
      id: 'b',
      stations: [_station('NACB'), _station('YULB')],
      error: null,
    ),
    // Switched off since: not in the sources any more.
    'c': HistorySourceCatalog(
      id: 'c',
      stations: [_station('TPUB')],
      error: null,
    ),
  };

  List<(String, bool)> marks(Set<String> keys, [String search = '']) => [
    for (final mark in pickerStations(
      sources: sources,
      catalogs: catalogs,
      keys: keys,
      search: search,
    ))
      (mark.key, mark.selected),
  ];

  test('a station has one mark, of the first archive that has it', () {
    expect(marks(const {}), [('a|TW.NACB', false), ('b|TW.YULB', false)]);
  });

  test('the archive it is selected from wins', () {
    expect(marks(const {'b|TW.NACB'}), [
      ('b|TW.NACB', true),
      ('b|TW.YULB', false),
    ]);
    expect(marks(const {'a|TW.NACB', 'b|TW.NACB'}).first, ('a|TW.NACB', true));
  });

  test('a search keeps what is selected', () {
    expect(marks(const {}, ' taroko '), [('a|TW.NACB', false)]);
    expect(marks(const {'b|TW.YULB'}, 'archive a'), [
      ('a|TW.NACB', false),
      ('b|TW.YULB', true),
    ]);
    expect(marks(const {}, 'zzz'), isEmpty);
  });
}
