import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';

void main() {
  test('a stats notice keeps the counters and the delays', () {
    final stats = EngineStats.fromNotice(
      _notice('''
{
  "type": "stats",
  "packets_per_s": 1.5,
  "median_latency_s": 0.25,
  "now": 10,
  "ntp": {"synced": true, "offset_s": 0.01, "server": "time.exptech.com.tw"},
  "latency": [
    {
      "nslc": {"net": "TW", "sta": "KMNB", "loc": "", "cha": "BHZ"},
      "latency_s": 1.2
    },
    {"nslc": "IU.TATO.00.BHZ", "latency_s": null}
  ]
}
'''),
    );
    expect(stats.now, 10);
    expect(stats.packetsPerS, 1.5);
    expect(stats.medianLatencyS, 0.25);
    expect(stats.ntpSynced, isTrue);
    expect(stats.ntpOffsetS, 0.01);
    expect(stats.ntpServer, 'time.exptech.com.tw');
    expect(stats.latencies['TW.KMNB..BHZ'], 1.2);
    expect(stats.latencies['IU.TATO.00.BHZ'], isNull);
    expect(stats.latencies.length, 2);
    expect(() => stats.latencies['TW.KMNB..BHZ'] = 0, throwsUnsupportedError);
  });

  test('missing fields are the quiet defaults', () {
    final stats = EngineStats.fromNotice(const {});
    expect(stats.now, 0);
    expect(stats.packetsPerS, 0);
    expect(stats.medianLatencyS, isNull);
    expect(stats.ntpSynced, isFalse);
    expect(stats.ntpOffsetS, 0);
    expect(stats.ntpServer, '');
    expect(stats.latencies, isEmpty);
    expect(
      stats,
      EngineStats(
        now: 0,
        packetsPerS: 0,
        medianLatencyS: null,
        ntpSynced: false,
        ntpOffsetS: 0,
        ntpServer: '',
        latencies: const {},
      ),
    );
    expect(stats.hashCode, EngineStats.fromNotice(const {}).hashCode);
  });

  test('a wrong json type does not throw', () {
    late EngineStats stats;
    expect(() {
      stats = EngineStats.fromNotice({
        'now': 'soon',
        'packets_per_s': true,
        'median_latency_s': 'slow',
        'ntp': 'nope',
        'latency': [
          1,
          'x',
          {'nslc': 5, 'latency_s': 1},
          {
            'nslc': {'net': 'TW', 'sta': 'KMNB', 'cha': 'BHZ'},
            'latency_s': 'slow',
          },
          {
            'nslc': {'net': 'TW', 'sta': '', 'cha': 'BHZ'},
            'latency_s': 1,
          },
        ],
      });
    }, returnsNormally);
    expect(stats.now, 0);
    expect(stats.packetsPerS, 0);
    expect(stats.medianLatencyS, isNull);
    expect(stats.ntpSynced, isFalse);
    expect(stats.ntpServer, '');
    expect(stats.latencies, {'TW.KMNB..BHZ': null});
  });

  test('latency that is not a list is ignored', () {
    final stats = EngineStats.fromNotice(const {
      'latency': {'nslc': 'TW.KMNB..BHZ', 'latency_s': 1},
      'median_latency_s': null,
    });
    expect(stats.latencies, isEmpty);
    expect(stats.medianLatencyS, isNull);
  });
}

Map<String, Object?> _notice(String raw) {
  final decoded = jsonDecode(raw);
  if (decoded is! Map) fail('notice is not an object');
  final notice = <String, Object?>{};
  for (final entry in decoded.entries) {
    final key = entry.key;
    if (key is! String) continue;
    notice[key] = entry.value as Object?;
  }
  return notice;
}
