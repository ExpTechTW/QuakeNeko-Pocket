import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/review/domain/history_targets.dart';

Station station(String net, String sta, [List<String> chas = const []]) =>
    Station(
      net: net,
      sta: sta,
      name: '',
      channels: [for (final cha in chas) StationChannel(loc: '', cha: cha)],
    );

HistorySourceOption source(
  String id, [
  SourceProtocol protocol = SourceProtocol.fdsn,
]) => HistorySourceOption(
  id: id,
  name: id,
  protocol: protocol,
  endpoint: '',
  filter: '',
);

Map<String, HistorySourceCatalog> catalogs(Map<String, List<Station>> all) => {
  for (final MapEntry(:key, :value) in all.entries)
    key: HistorySourceCatalog(id: key, stations: value, error: null),
};

HistoryFetchTarget target(String id, List<String> channels) =>
    HistoryFetchTarget(sourceId: id, channels: channels);

void main() {
  test('a key is the source id and NET.STA, up to the first bar', () {
    expect(historyStationKey('cwa', 'TW.NACB'), 'cwa|TW.NACB');
    expect(historyKeySource('cwa|TW.NACB'), 'cwa');
    expect(historyKeySource('a|b|c'), 'a');
    expect(historyKeySource('|TW.NACB'), '');
    expect(historyKeySource('TW.NACB'), '');
    expect(historyKeySource(''), '');
    expect(historyKeyStation('cwa|TW.NACB'), 'TW.NACB');
  });

  test('keeps only the selected keys of listed sources', () {
    const selected = {'a|TW.A', 'gone|TW.B', 'b|TW.C', 'TW.D', '|TW.E'};
    expect(listedHistoryKeys([source('a'), source('b')], selected), [
      'a|TW.A',
      'b|TW.C',
    ]);
    expect(listedHistoryKeys([], selected), isEmpty);
    expect(listedHistoryKeys([source('a')], const {}), isEmpty);
  });

  test('fetches the channels of selected stations, per source in order', () {
    final nacb = station('TW', 'NACB', ['HHZ', 'HHN', 'HHE']);
    final yulb = station('TW', 'YULB', ['HHZ']);
    expect(
      buildHistoryTargets(
        [source('b', SourceProtocol.winston), source('a')],
        catalogs({
          'a': [nacb, yulb],
          'b': [yulb],
        }),
        {'a|TW.NACB', 'b|TW.YULB'},
      ),
      [
        target('b', ['TW.YULB..HHZ']),
        target('a', ['TW.NACB..HHZ', 'TW.NACB..HHN', 'TW.NACB..HHE']),
      ],
    );
  });

  test('a channel goes to the first source, an emptied one is dropped', () {
    final nacb = station('TW', 'NACB', ['HHZ', 'HHZ', 'HHN']);
    expect(
      buildHistoryTargets(
        [
          source('a', SourceProtocol.winston),
          source('b', SourceProtocol.winston),
        ],
        catalogs({
          'a': [nacb],
          'b': [nacb],
        }),
        {'a|TW.NACB', 'b|TW.NACB'},
      ),
      [
        target('a', ['TW.NACB..HHZ', 'TW.NACB..HHN']),
      ],
    );
  });

  test('asks an FDSN source for a station its catalogue does not list', () {
    // `JP.ABC` goes to `f` only; `g` has no catalogue, so `TW.NACB` is a
    // wildcard there; a station without a dot and a source that is not FDSN
    // get none.
    expect(
      buildHistoryTargets(
        [source('f'), source('g'), source('w', SourceProtocol.winston)],
        catalogs({
          'f': [
            station('TW', 'NACB', ['HHZ']),
          ],
        }),
        {
          'f|TW.NACB',
          'f|JP.ABC',
          'f|NODOT',
          'g|JP.ABC',
          'g|TW.NACB',
          'w|JP.XYZ',
        },
      ),
      [
        target('f', ['TW.NACB..HHZ', 'JP.ABC.*.*']),
        target('g', ['TW.NACB.*.*']),
      ],
    );
  });

  test('fetches nothing for stations unselected or without channels', () {
    final listed = catalogs({
      'f': [
        station('TW', 'EMPT'),
        station('TW', 'NACB', ['HHZ']),
      ],
    });
    expect(buildHistoryTargets([source('f')], listed, {'f|TW.EMPT'}), isEmpty);
    expect(buildHistoryTargets([source('f')], listed, const {}), isEmpty);
    expect(buildHistoryTargets([], listed, {'f|TW.NACB'}), isEmpty);
  });

  test('a hand-off asks the first FDSN archive', () {
    expect(
      firstArchive([source('w', SourceProtocol.winston), source('f')]),
      'f',
    );
    expect(firstArchive([source('w', SourceProtocol.winston)]), isNull);
  });

  group('what the archives answered', () {
    test('joins what is held, in the order of the codes', () {
      final held = catalogs({
        'a': [station('TW', 'YULB')],
      });
      final merged = mergeCatalogs(held, [
        HistorySourceCatalog(
          id: 'a',
          stations: [
            station('TW', 'NACB'),
            station('TW', 'YULB', ['HHZ']),
          ],
          error: null,
        ),
        const HistorySourceCatalog(id: 'b', stations: [], error: 'timeout'),
      ]);
      expect(merged.keys, ['a']);
      expect(merged['a']!.stations.map((s) => s.code), ['TW.NACB', 'TW.YULB']);
      expect(merged['a']!.stations.last.channels, hasLength(1));
      expect(held['a']!.stations, hasLength(1));
    });

    test('changes nothing when it is empty', () {
      final held = catalogs({
        'a': [station('TW', 'YULB')],
      });
      expect(
        mergeCatalogs(held, const [
          HistorySourceCatalog(id: 'a', stations: [], error: null),
        ]),
        same(held),
      );
    });
  });

  test('a search reads the source, the codes, the name and the channels', () {
    final nacb = station('TW', 'NACB', ['HHZ']).copyWith(name: 'Ninganchiao');
    for (final query in ['', 'cwa', 'tw.nacb', 'ningan', 'hhz']) {
      expect(stationMatches(query, 'CWA', nacb), isTrue, reason: query);
    }
    expect(stationMatches('yulb', 'CWA', nacb), isFalse);
  });
}
