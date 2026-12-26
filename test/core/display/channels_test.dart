import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// A station whose channels are `LOC.CHA`.
Station station(
  String net,
  String sta,
  List<String> channels, {
  String? name,
  double? lat,
  double? lon,
}) => Station(
  net: net,
  sta: sta,
  name: name ?? sta,
  lat: lat,
  lon: lon,
  channels: [
    for (final [loc, cha] in channels.map((code) => code.split('.')))
      StationChannel(loc: loc, cha: cha),
  ],
);

SourceStatusView source(String id, String name, List<String> streams) =>
    SourceStatusView(
      id: id,
      name: name,
      protocol: SourceProtocol.seedlink,
      endpoint: 'example.test:18000',
      phase: LinkPhase.connected,
      detail: '',
      channels: streams.length,
      streams: streams,
    );

final nacb = station('TW', 'NACB', name: 'Nanao', [
  '.BHE',
  '.BHN',
  '.BHZ',
  '.HHZ',
  '.HH1',
]);
final tato = station('IU', 'TATO', name: 'Taipei, Taiwan', [
  '10.LH2',
  '00.BHZ',
]);
final kmnb = station('TW', 'KMNB', name: 'Kinmen', []);

void main() {
  test('groups channels into instruments, Z N E first', () {
    expect(instrumentsOf(nacb), const [
      Instrument(
        loc: '',
        band: 'BH',
        components: [
          Component(code: 'Z', nslc: 'TW.NACB..BHZ'),
          Component(code: 'N', nslc: 'TW.NACB..BHN'),
          Component(code: 'E', nslc: 'TW.NACB..BHE'),
        ],
      ),
      Instrument(
        loc: '',
        band: 'HH',
        components: [
          Component(code: 'Z', nslc: 'TW.NACB..HHZ'),
          Component(code: '1', nslc: 'TW.NACB..HH1'),
        ],
      ),
    ]);
    expect(instrumentsOf(nacb).first.label, 'BH');
    expect(instrumentsOf(tato).map((item) => item.label), ['10 LH', '00 BH']);
  });

  test('lists a repeated channel once, and a short code with a mark', () {
    final odd = station('TW', 'ODD', ['.BHZ', '.BHZ', '.BH', '.B']);
    expect(instrumentsOf(odd), const [
      Instrument(
        loc: '',
        band: 'BH',
        components: [
          Component(code: 'Z', nslc: 'TW.ODD..BHZ'),
          Component(code: '?', nslc: 'TW.ODD..BH'),
        ],
      ),
      Instrument(
        loc: '',
        band: 'B',
        components: [Component(code: '?', nslc: 'TW.ODD..B')],
      ),
    ]);
  });

  test('picks verticals and three components from the first instrument', () {
    expect(verticalsOf(nacb), ['TW.NACB..BHZ']);
    expect(verticalsOf(tato), ['IU.TATO.00.BHZ']);
    expect(verticalsOf(kmnb), isEmpty);
    expect(threeComponentsOf(nacb), [
      'TW.NACB..BHZ',
      'TW.NACB..BHN',
      'TW.NACB..BHE',
    ]);
    expect(threeComponentsOf(kmnb), isEmpty);
    expect(channelsOf(nacb), hasLength(5));
  });

  test('a tap takes the vertical, else the first channel', () {
    expect(stationClickChannels(nacb), ['TW.NACB..BHZ']);
    expect(stationClickChannels(station('TW', 'HOR', ['.BHE', '.BHN'])), [
      'TW.HOR..BHN',
    ]);
    expect(stationClickChannels(kmnb), isEmpty);
  });

  test('groups networks in first-seen order', () {
    expect(
      [
        for (final group in networksOf([nacb, tato, kmnb]))
          (group.net, group.stations.length),
      ],
      [('TW', 2), ('IU', 1)],
    );
  });

  test('searches code, name and channel', () {
    final all = [nacb, tato, kmnb];
    expect(filterStations(all, ''), same(all));
    expect(filterStations(all, '  '), same(all));
    expect(filterStations(all, 'tw.na'), [nacb]);
    expect(filterStations(all, 'kinmen'), [kmnb]);
    expect(filterStations(all, 'lh2'), [tato]);
    expect(filterStations(all, '00 bhz'), [tato]);
  });

  test('collects channels and detects a full display', () {
    final stations = [nacb, tato, kmnb];
    final all = allChannelsOf(stations);
    expect(all, [
      'TW.NACB..BHZ',
      'TW.NACB..BHN',
      'TW.NACB..BHE',
      'TW.NACB..HHZ',
      'TW.NACB..HH1',
      'IU.TATO.10.LH2',
      'IU.TATO.00.BHZ',
    ]);
    expect(allVerticalsOf(stations), ['TW.NACB..BHZ', 'IU.TATO.00.BHZ']);
    expect(allPrimaryThreeOf(stations), [
      'TW.NACB..BHZ',
      'TW.NACB..BHN',
      'TW.NACB..BHE',
      'IU.TATO.10.LH2',
    ]);
    expect(allHorizontalsOf(stations), [
      'TW.NACB..BHN',
      'TW.NACB..BHE',
      'TW.NACB..HH1',
      'IU.TATO.10.LH2',
    ]);
    expect(allVelocityOf(stations), all);
    expect(
      allAccelOf([
        station('ET', 'KHH1', ['.SHZ', '.ENZ', '.ENN']),
      ]),
      ['ET.KHH1..ENZ', 'ET.KHH1..ENN'],
    );

    const row = WaveRow('TW.NACB..BHZ');
    expect(shownStationsOf(const [row], stations), [nacb]);
    expect(shownStationsOf(const [], stations), isEmpty);
    expect(sameChannelSet(const [], const []), isTrue);
    expect(sameChannelSet(const [row], const ['TW.NACB..BHZ']), isTrue);
    expect(sameChannelSet(const [row], const ['TW.NACB..BHN']), isFalse);
    expect(
      allChannelsShown(allVerticalsOf(stations).map(WaveRow.new), stations),
      isFalse,
    );
    expect(
      allChannelsShown(
        all.map((nslc) => WaveRow(nslc, RowKind.spectrogram)),
        stations,
      ),
      isTrue,
    );
    expect(allChannelsShown(const [], const []), isFalse);
  });

  test('composes component, sensor, band and primary-only filters', () {
    final khh1 = station('ET', 'KHH1', [
      '.SHZ',
      '.SHN',
      '.SHE',
      '.ENZ',
      '.ENN',
      '.ENE',
    ]);
    final mixed = [nacb, khh1];
    expect(availableSensorsOf(mixed), ChannelSensor.values);
    expect(availableBandsOf(mixed), ChannelBand.values);
    expect(availableSensorsOf([kmnb]), isEmpty);
    expect(availableBandsOf([tato]), [ChannelBand.broadband]);

    List<String> select({
      ChannelComponent component = ChannelComponent.all,
      ChannelSensor? sensor,
      ChannelBand? band,
      bool primaryOnly = false,
    }) => selectChannels(
      mixed,
      ChannelFilterSpec(
        component: component,
        sensor: sensor,
        band: band,
        primaryOnly: primaryOnly,
      ),
    );

    expect(select(), allChannelsOf(mixed));
    expect(
      select(component: ChannelComponent.z, sensor: ChannelSensor.velocity),
      ['TW.NACB..BHZ', 'TW.NACB..HHZ', 'ET.KHH1..SHZ'],
    );
    expect(
      select(
        component: ChannelComponent.z,
        sensor: ChannelSensor.velocity,
        primaryOnly: true,
      ),
      ['TW.NACB..BHZ', 'ET.KHH1..SHZ'],
    );
    expect(select(component: ChannelComponent.z, sensor: ChannelSensor.accel), [
      'ET.KHH1..ENZ',
    ]);
    expect(
      select(
        component: ChannelComponent.horizontal,
        sensor: ChannelSensor.accel,
      ),
      ['ET.KHH1..ENN', 'ET.KHH1..ENE'],
    );
    expect(select(component: ChannelComponent.z, band: ChannelBand.broadband), [
      'TW.NACB..BHZ',
    ]);
  });

  test('groups stations by source and scopes each to its streams', () {
    final scoped = station('TW', 'NACB', ['.BHZ', '.BHN']);
    final tao1 = station('XX', 'TAO1', ['00.EHZ'], lat: 24.9293, lon: 121.3168);
    List<Object> shape(SourceStationGroup group) => [
      for (final item in group.stations)
        (item.sta, item.channels.map((channel) => channel.cha).join(' ')),
    ];
    final grouped = sourcesOf(
      [scoped, tato, tao1],
      [
        source('earthscope-tw', 'EarthScope', [
          'TW.NACB..BHZ',
          'IU.TATO.00.BHZ',
        ]),
        source('silent', 'Silent', []),
        source('exptech-studio', 'ExpTech Studio', [
          'TW.NACB..BHN',
          'IU.TATO.10.LH2',
          'XX.TAO1.00.EHZ',
        ]),
      ],
    );
    expect(grouped.map((group) => group.name), [
      'EarthScope',
      'ExpTech Studio',
    ]);
    expect(shape(grouped[0]), [('NACB', 'BHZ'), ('TATO', 'BHZ')]);
    expect(shape(grouped[1]), [
      ('NACB', 'BHN'),
      ('TATO', 'LH2'),
      ('TAO1', 'EHZ'),
    ]);
    expect(grouped[1].stations.last.lat, 24.9293);
    expect(sourcesOf([nacb, tato], const []), isEmpty);
    expect(
      sourcesOf(const [], [
        source('a', 'A', ['TW.NACB..BHZ']),
      ]),
      isEmpty,
    );
  });

  test('gives a channel that no source claims to the first group', () {
    final grouped = sourcesOf(
      [
        station('TW', 'NACB', ['.BHZ', '.BHN']),
        kmnb,
        station('TW', 'YULB', ['.BHZ']),
      ],
      [
        source('one', 'One', ['TW.NACB..BHZ']),
      ],
    );
    expect(
      [
        for (final item in grouped.single.stations)
          (item.code, item.channels.length),
      ],
      [('TW.NACB', 2), ('TW.YULB', 1)],
    );
  });

  test('prefers seismic channels when subscribing a whole station', () {
    expect(
      preferredChannelsForStation(const [
        'TW.NACB..BHZ',
        'TW.NACB..LDO',
        'TW.NACB.00.hnz',
        'TW.NACB..EHZ',
        'TW.NACB..SLN',
        'TW.NACB..BHZX',
        'TW.NACB..VMZ',
      ]),
      ['TW.NACB..BHZ', 'TW.NACB.00.hnz', 'TW.NACB..EHZ', 'TW.NACB..SLN'],
    );
    const other = ['TW.NACB..LDO', 'TW.NACB..VMZ'];
    final kept = preferredChannelsForStation(other);
    expect(kept, other);
    expect(kept, isNot(same(other)));
    expect(preferredChannelsForStation(const []), isEmpty);
  });

  test('keeps every channel ending in Z, else the first channel', () {
    expect(
      verticalChannelsOf(const [
        'TW.NACB..BHE',
        'TW.NACB..BHZ',
        'TW.NACB.00.hhz',
      ]),
      ['TW.NACB..BHZ', 'TW.NACB.00.hhz'],
    );
    expect(verticalChannelsOf(const ['TW.YHNB..BH1', 'TW.YHNB..BH2']), [
      'TW.YHNB..BH1',
    ]);
    expect(verticalChannelsOf(const []), isEmpty);
  });

  group('stationsByDistance', () {
    Station at(String sta, [double? lat, double? lon]) =>
        station('TW', sta, ['.BHZ'], lat: lat, lon: lon);
    // An epicentre off Hualien; 0.1 degrees of latitude is about 11.1 km.
    const epicentre = (lat: 24.0, lon: 121.6);

    test('puts the nearest station first, with its distance', () {
      final list = stationsByDistance([
        at('TATO', 24.975, 121.497),
        at('NACB', 24.08, 121.6),
        at('HWAB', 23.9, 121.55),
      ], epicentre);
      expect(list.map((item) => item.station.sta), ['NACB', 'HWAB', 'TATO']);
      expect(list.first.km, closeTo(8.9, 0.05));
      expect(distanceText(list.first.km!), '9 km');
      expect(distanceText(list.last.km!), '109 km');
    });

    test('lists stations without coordinates last, in the order given', () {
      final list = stationsByDistance([
        at('ZZZZ'),
        at('NACB', 24.08, 121.6),
        at('AAAA', double.nan, 121.6),
      ], epicentre);
      expect(
        [for (final item in list) (item.station.sta, item.km == null)],
        [('NACB', false), ('ZZZZ', true), ('AAAA', true)],
      );
    });

    test('orders equal distances by code and leaves the input alone', () {
      final input = [at('SSLB', 24.1, 121.6), at('NACB', 24.1, 121.6)];
      final list = stationsByDistance(input, epicentre);
      expect(list.map((item) => item.station.sta), ['NACB', 'SSLB']);
      expect(input.map((item) => item.sta), ['SSLB', 'NACB']);
    });
  });
}
