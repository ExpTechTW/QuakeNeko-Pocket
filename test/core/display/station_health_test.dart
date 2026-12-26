import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/station_health.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

/// A station at Nanao; [channels] are `LOC.CHA`, all with a response unless
/// [bare].
Station station(
  String sta,
  List<String> channels, {
  bool bare = false,
  bool located = true,
}) => Station(
  net: 'TW',
  sta: sta,
  name: sta,
  lat: located ? 24.43 : null,
  lon: located ? 121.75 : null,
  channels: [
    for (final [loc, cha] in channels.map((code) => code.split('.')))
      StationChannel(loc: loc, cha: cha, sensitivity: bare ? null : 6.3e8),
  ],
);

const bh = ['.BHZ', '.BHN', '.BHE'];
const nacbLive = {'TW.NACB..BHZ', 'TW.NACB..BHN', 'TW.NACB..BHE'};

(StatusLevel, ChannelHealth) judge(
  Station station, [
  HealthContext context = const HealthContext(),
]) {
  final health = stationHealth(station, context);
  return (health.level, health.status);
}

void main() {
  test('folds the ten channel states to three levels and neutral', () {
    expect(
      {for (final state in ChannelHealth.values) state: healthLevel(state)},
      {
        ChannelHealth.anomaly: StatusLevel.danger,
        ChannelHealth.teleseismic: StatusLevel.warn,
        ChannelHealth.noLocation: StatusLevel.warn,
        ChannelHealth.noData: StatusLevel.none,
        ChannelHealth.incompleteData: StatusLevel.warn,
        ChannelHealth.missingChannels: StatusLevel.warn,
        ChannelHealth.missingResponse: StatusLevel.warn,
        ChannelHealth.lowSampleRate: StatusLevel.warn,
        ChannelHealth.verticalOnly: StatusLevel.ok,
        ChannelHealth.ready: StatusLevel.ok,
      },
    );
  });

  test('coordinates, a response and three live components are ok', () {
    final nacb = station('NACB', bh);
    expect(
      stationHealth(nacb, const HealthContext()),
      const StationHealth(status: ChannelHealth.ready),
    );
    expect(judge(nacb, const HealthContext(liveChannels: nacbLive)), (
      StatusLevel.ok,
      ChannelHealth.ready,
    ));
  });

  test('judges what the station list knows, as a wave row would', () {
    expect(judge(station('BARE', bh, bare: true)), (
      StatusLevel.warn,
      ChannelHealth.missingResponse,
    ));
    // No coordinates comes before a missing response.
    expect(judge(station('LOST', bh, bare: true, located: false)), (
      StatusLevel.warn,
      ChannelHealth.noLocation,
    ));
    // A station listed as a vertical alone misses nothing.
    expect(judge(station('ONEZ', ['.BHZ'])), (
      StatusLevel.ok,
      ChannelHealth.verticalOnly,
    ));
    // Live, but one component stopped.
    expect(
      judge(
        station('NACB', bh),
        const HealthContext(liveChannels: {'TW.NACB..BHZ', 'TW.NACB..BHN'}),
      ),
      (StatusLevel.warn, ChannelHealth.missingChannels),
    );
  });

  test('no live channel is no data; before any stats nothing is known', () {
    final nacb = station('NACB', bh);
    for (final live in [
      {'TW.SSLB..BHZ'},
      <String>{},
    ]) {
      expect(judge(nacb, HealthContext(liveChannels: live)), (
        StatusLevel.none,
        ChannelHealth.noData,
      ));
    }
    expect(judge(nacb).$1, StatusLevel.ok);
    // A station without channels has no data.
    expect(
      stationHealth(station('NONE', []), const HealthContext()),
      StationHealth.noData,
    );
    // Live keys are normalised: case and a `--` location do not matter.
    expect(
      judge(
        station('NACB', ['--.bhz', '--.bhn', '--.bhe']),
        const HealthContext(liveChannels: nacbLive),
      ).$1,
      StatusLevel.ok,
    );
  });

  test('teleseismic waves are warn; a fault beside them is danger', () {
    final nacb = station('NACB', bh);
    for (final context in const [
      HealthContext(stationQc: {'TW.NACB': 'teleseismic'}),
      HealthContext(channelQc: {'TW.NACB..BHZ': 'teleseismic'}),
    ]) {
      expect(judge(nacb, context), (
        StatusLevel.warn,
        ChannelHealth.teleseismic,
      ));
    }
    for (final context in const [
      HealthContext(
        channelQc: {'TW.NACB..BHZ': 'teleseismic', 'TW.NACB..BHN': 'clipped'},
      ),
      HealthContext(
        channelQc: {'TW.NACB..BHZ': 'teleseismic'},
        stationQc: {'TW.NACB': 'dead_channel'},
      ),
    ]) {
      expect(judge(nacb, context), (StatusLevel.danger, ChannelHealth.anomaly));
    }
  });

  test('a fault is danger; the station takes its best instrument', () {
    final nacb = station('NACB', [...bh, '00.HNZ', '00.HNN', '00.HNE']);
    expect(
      judge(nacb, const HealthContext(stationQc: {'TW.NACB': 'flatline'})),
      (StatusLevel.danger, ChannelHealth.anomaly),
    );
    // One instrument flagged, the other fine: the station still works.
    expect(
      judge(
        nacb,
        const HealthContext(channelQc: {'TW.NACB.00.HNZ': 'clipped'}),
      ).$1,
      StatusLevel.ok,
    );
    expect(
      judge(
        nacb,
        const HealthContext(
          channelQc: {'TW.NACB..BHN': 'clipped', 'TW.NACB.00.HNE': 'drift'},
        ),
      ).$1,
      StatusLevel.danger,
    );
    // The best instrument's issues are the ones given.
    expect(
      stationHealth(
        station('MIX', ['.BHZ', '00.HHZ', '00.HHN', '00.HHE']),
        const HealthContext(),
      ),
      const StationHealth(status: ChannelHealth.ready),
    );
  });

  test('counts each level and filters by one; a second tap clears', () {
    final stations = [
      for (final sta in ['OKAY', 'ONEZ', 'FLAG', 'DEAD', 'FINE'])
        station(sta, bh),
    ];
    final health = healthByStation(
      stations,
      HealthContext(
        // ONEZ streams its vertical alone.
        liveChannels: {
          for (final sta in ['OKAY', 'FLAG', 'FINE'])
            for (final code in bh) 'TW.$sta.$code',
          'TW.ONEZ..BHZ',
        },
        stationQc: const {'TW.FLAG': 'flatline'},
      ),
    );
    expect(health.map((id, item) => MapEntry(id, item.level)), {
      'TW.OKAY': StatusLevel.ok,
      'TW.ONEZ': StatusLevel.warn,
      'TW.FLAG': StatusLevel.danger,
      'TW.DEAD': StatusLevel.none,
      'TW.FINE': StatusLevel.ok,
    });
    expect(healthCounts(health), {
      StatusLevel.ok: 2,
      StatusLevel.warn: 1,
      StatusLevel.danger: 1,
      StatusLevel.none: 1,
    });
    expect(healthCounts(const {}).values, everyElement(0));

    List<String> at(StatusLevel? filter) => [
      for (final item in filterByHealth(stations, health, filter)) item.sta,
    ];
    expect(at(StatusLevel.ok), ['OKAY', 'FINE']);
    expect(at(StatusLevel.danger), ['FLAG']);
    expect(at(StatusLevel.none), ['DEAD']);
    expect(at(null), hasLength(5));
    // A station that was not judged matches no filter.
    expect(
      filterByHealth([station('NEW', bh)], health, StatusLevel.ok),
      isEmpty,
    );

    const warn = StatusLevel.warn;
    expect(toggleHealthFilter(null, warn), warn);
    expect(toggleHealthFilter(warn, warn), isNull);
    expect(toggleHealthFilter(warn, StatusLevel.danger), StatusLevel.danger);
  });
}
