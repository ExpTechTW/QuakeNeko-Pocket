import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';

const Station _noCoords = Station(
  net: 'ET',
  sta: 'X01',
  name: 'X01',
  channels: [StationChannel(loc: '', cha: 'SHZ')],
);

const Station _noResponse = Station(
  net: 'ET',
  sta: 'NAN1',
  name: 'NAN1',
  lat: 23.9,
  lon: 120.9,
  channels: [
    StationChannel(loc: '', cha: 'SHZ'),
    StationChannel(loc: '', cha: 'SHN'),
    StationChannel(loc: '', cha: 'SHE'),
  ],
);

const Station _tato = Station(
  net: 'IU',
  sta: 'TATO',
  name: 'Taipei',
  lat: 24.97,
  lon: 121.5,
  channels: [
    StationChannel(loc: '00', cha: 'BHZ', sensitivity: 6e8),
    StationChannel(loc: '00', cha: 'BH1', sensitivity: 6e8),
    StationChannel(loc: '00', cha: 'BH2', sensitivity: 6e8),
  ],
);

const Station _verticals = Station(
  net: 'IU',
  sta: 'TATO',
  name: 'Taipei',
  lat: 24.97,
  lon: 121.5,
  channels: [
    StationChannel(loc: '00', cha: 'BHZ', sensitivity: 6e8),
    StationChannel(loc: '10', cha: 'BHZ', sensitivity: 6e8),
  ],
);

const Set<String> _live = {
  'ET.NAN1..SHZ',
  'ET.NAN1..SHN',
  'ET.NAN1..SHE',
  'IU.TATO.00.BHZ',
  'IU.TATO.00.BH1',
  'IU.TATO.00.BH2',
};

ChannelStatus _judge(
  Station? station,
  String nslc, {
  Set<String>? live,
  String? qc,
  double rate = 100,
  bool noData = false,
  bool hasGaps = false,
  List<String> siblings = const [],
}) => evaluateChannelStatus(
  station: station,
  nslc: nslc,
  liveChannels: live,
  qcReason: qc,
  rate: rate,
  noData: noData,
  hasGaps: hasGaps,
  siblingChannels: siblings,
);

const _z = 'IU.TATO.00.BHZ';

({bool noData, bool hasGaps}) _flags(
  List<(CoverageState, double, double)> spans, {
  required int count,
  required double rate,
  bool readFailed = false,
}) => rowCoverageFlags(
  coverage: [
    for (final (state, t0, t1) in spans)
      QnfrCoverage(state: state, t0: t0, t1: t1),
  ],
  count: count,
  rate: rate,
  readFailed: readFailed,
);

void main() {
  test('one state, live and in review', () {
    expect(
      _judge(_tato, _z, live: _live, qc: 'baseline_drift').primary,
      ChannelHealth.anomaly,
    );
    for (final live in [_live, null]) {
      expect(
        _judge(_noCoords, 'ET.X01..SHZ', live: live).primary,
        ChannelHealth.noLocation,
      );
      expect(
        _judge(_noResponse, 'ET.NAN1..SHZ', live: live).primary,
        ChannelHealth.missingResponse,
      );
      expect(_judge(_tato, _z, live: live).issues, isEmpty);
      expect(_judge(_tato, _z, live: live).primary, ChannelHealth.ready);
    }
    expect(_judge(_tato, _z, noData: true).primary, ChannelHealth.noData);
    expect(
      _judge(_tato, _z, hasGaps: true).primary,
      ChannelHealth.incompleteData,
    );
    expect(
      _judge(_tato, _z, live: const {_z}).primary,
      ChannelHealth.missingChannels,
    );
    expect(_judge(_tato, _z, rate: 1).primary, ChannelHealth.lowSampleRate);
    expect(_judge(_tato, _z, rate: 1).lowSampleRateHz, 1);
  });

  test('an instrument listed as a vertical alone misses nothing', () {
    for (final nslc in ['IU.TATO.00.BHZ', 'IU.TATO.10.BHZ']) {
      for (final live in [
        {nslc},
        null,
      ]) {
        final status = _judge(_verticals, nslc, live: live);
        expect(status.issues, [ChannelHealth.verticalOnly]);
        expect(status.primary.level, StatusLevel.none);
      }
    }
    expect(_judge(_verticals, _z, rate: 1).issues, [
      ChannelHealth.lowSampleRate,
      ChannelHealth.verticalOnly,
    ]);
    expect(metadataListsVerticalOnly(_verticals, _z), isTrue);
    expect(metadataListsVerticalOnly(_tato, _z), isFalse);
    expect(metadataListsVerticalOnly(null, _z), isFalse);
    // Without metadata the sibling channels cannot tell.
    expect(
      _judge(
        _verticals.copyWith(channels: const []),
        _z,
        siblings: const ['00.BHZ'],
      ).primary,
      ChannelHealth.missingChannels,
    );
  });

  test('sibling channels stand in for missing metadata', () {
    final bare = _tato.copyWith(channels: const []);
    const siblings = ['00.BHZ', '00.BH1', '00.BH2', '10.BHZ'];
    expect(channelHasComplete3c(bare, _z, null), isFalse);
    expect(
      channelHasComplete3c(bare, _z, null, siblingChannels: siblings),
      isTrue,
    );
    expect(
      channelHasComplete3c(
        bare,
        'IU.TATO.10.BHZ',
        null,
        siblingChannels: siblings,
      ),
      isFalse,
    );
  });

  test('every issue is listed, the most serious first', () {
    expect(
      _judge(
        _noResponse,
        'ET.NAN1..SHZ',
        live: const {'ET.NAN1..SHZ'},
        hasGaps: true,
        rate: 10,
      ).issues,
      [
        ChannelHealth.incompleteData,
        ChannelHealth.missingChannels,
        ChannelHealth.missingResponse,
        ChannelHealth.lowSampleRate,
      ],
    );
  });

  test('a distant earthquake is a warning, not a fault', () {
    final status = _judge(_tato, _z, live: _live, qc: 'teleseismic');
    expect(status.issues, [ChannelHealth.teleseismic]);
    expect(status.qcReason, 'teleseismic');
    expect(status.primary.level, StatusLevel.warn);
    expect(
      _judge(
        _tato.copyWith(lat: double.nan),
        _z,
        live: _live,
        qc: 'teleseismic',
        hasGaps: true,
      ).issues,
      [
        ChannelHealth.teleseismic,
        ChannelHealth.noLocation,
        ChannelHealth.incompleteData,
      ],
    );
    for (final reason in ['dead_channel', 'clipped', 'not_known_here']) {
      expect(_judge(_tato, _z, qc: reason).issues, [ChannelHealth.anomaly]);
    }
    expect(_judge(_tato, _z, qc: '').primary, ChannelHealth.ready);
  });

  test('a known response lookup replaces the metadata', () {
    ChannelStatus judge(ResponseMatch response) => evaluateChannelStatus(
      station: _tato,
      nslc: _z,
      liveChannels: null,
      qcReason: null,
      rate: 100,
      noData: false,
      hasGaps: false,
      response: response,
    );
    expect(judge(ResponseMatch.matchedDb).primary, ChannelHealth.ready);
    final late = judge(ResponseMatch.outOfRange);
    expect(late.primary, ChannelHealth.missingResponse);
    expect(late.responseOutOfRange, isTrue);
    expect(judge(ResponseMatch.missing).responseOutOfRange, isFalse);
  });

  test('a gap lies between held spans', () {
    const held = CoverageState.held;
    const empty = CoverageState.empty;
    const complete = (noData: false, hasGaps: false);
    const gappy = (noData: false, hasGaps: true);
    expect(
      _flags(
        [(held, 0, 590), (CoverageState.awaiting, 590, 600)],
        count: 500,
        rate: 20,
      ),
      complete,
    );
    expect(
      _flags(
        [(held, 0, 200), (empty, 200, 260), (held, 260, 600)],
        count: 500,
        rate: 20,
      ),
      gappy,
    );
    // Before the first sample and after the last lies outside the record.
    expect(
      _flags(
        [(empty, 0, 40), (held, 40, 400), (CoverageState.unknown, 400, 510)],
        count: 36000,
        rate: 100,
      ),
      complete,
    );
    expect(
      _flags(
        [
          (empty, 0, 40),
          (held, 40, 200),
          (CoverageState.loading, 200, 260),
          (held, 260, 400),
        ],
        count: 30000,
        rate: 100,
      ),
      gappy,
    );
    expect(_flags([(CoverageState.awaiting, 0, 600)], count: 0, rate: 0), (
      noData: true,
      hasGaps: false,
    ));
    expect(_flags([(held, 0, 600)], count: 10, rate: 20, readFailed: true), (
      noData: true,
      hasGaps: false,
    ));
  });

  test('live data has stopped only past the grace time', () {
    expect(liveChannelGraceS, 180);
    expect(stoppedForS(1.5), isNull);
    expect(stoppedForS(180), isNull);
    expect(stoppedForS(180.4), 180);
    expect(stoppedForS(241.6), 242);
    expect(stoppedForS(null), isNull);
    expect(stoppedForS(double.nan), isNull);
    expect(stoppedForS(double.infinity), isNull);
  });
}
