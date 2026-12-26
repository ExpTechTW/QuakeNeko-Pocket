import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/stations/domain/server_browser.dart';

AvailableServerStation _station(
  String code, {
  String name = '',
  List<String> channels = const ['.BHZ', '.BHN', '.LHZ'],
}) {
  final [net, sta] = code.split('.');
  return AvailableServerStation(
    net: net,
    sta: sta,
    name: name,
    lat: null,
    lon: null,
    channels: [for (final cha in channels) '$code.$cha'],
    subscribed: false,
  );
}

void main() {
  final stations = [
    _station('TW.NACB', name: 'Nanao'),
    _station('IU.TATO', name: 'Taipei'),
    _station('TW.YHNB', name: 'Yeheng'),
    _station('TW.SSLB'),
  ];

  test('lists by choice and by text', () {
    List<String> list(ServerFilter filter, [String query = '']) => [
      for (final station in listServerStations(
        stations,
        chosen: {'TW.NACB', 'IU.TATO'},
        filter: filter,
        query: query,
      ))
        station.sta,
    ];
    expect(list(ServerFilter.all), hasLength(4));
    expect(list(ServerFilter.subscribed), ['NACB', 'TATO']);
    expect(list(ServerFilter.unsubscribed), ['YHNB', 'SSLB']);
    expect(list(ServerFilter.all, ' tw. '), ['NACB', 'YHNB', 'SSLB']);
    expect(list(ServerFilter.subscribed, 'TAIPEI'), ['TATO']);
    expect(networkCount(stations), 2);
  });

  test('puts the stations of an open network in columns', () {
    List<String> lines({bool openAll = false, int columns = 2}) => [
      for (final row in browserRows(
        stations,
        chosen: {'TW.YHNB'},
        openNets: {'TW'},
        openAll: openAll,
        columns: columns,
      ))
        switch (row) {
          BrowserNetwork() =>
            '${row.open ? 'v' : '>'} ${row.net} ${row.chosen}/${row.count}',
          BrowserStations() => row.stations.map((item) => item.sta).join(' '),
        },
    ];
    expect(lines(), ['v TW 1/3', 'NACB YHNB', 'SSLB', '> IU 0/1']);
    expect(lines(openAll: true, columns: 1).last, 'TATO');
  });

  test('subscribes the seismic channels and drops every channel', () {
    final change = SubscriptionChange(
      stations,
      before: {'TW.NACB', 'IU.TATO'},
      after: {'IU.TATO', 'TW.YHNB', 'XX.GONE'},
    );
    expect((change.added, change.removed), (1, 1));
    expect(change.subscribe, ['TW.YHNB..BHZ', 'TW.YHNB..BHN']);
    expect(change.draw, ['TW.YHNB..BHZ']);
    expect(change.unsubscribe, [
      'TW.NACB..BHZ',
      'TW.NACB..BHN',
      'TW.NACB..LHZ',
    ]);
    expect(
      SubscriptionChange(
        stations,
        before: {'TW.NACB'},
        after: {'TW.NACB'},
      ).isEmpty,
      isTrue,
    );
  });
}
