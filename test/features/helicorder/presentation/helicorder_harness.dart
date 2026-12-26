/// A helicorder page over a fake engine, and pages of lines to put into it.
library;

import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

import '../../../support/frames.dart';
import '../../../support/spectro_frames.dart';
import '../../../support/window_harness.dart';
import '../heli_frames.dart';

const nacb = 'TW.NACB..BHZ';
const yulb = 'TW.YULB..BHZ';

/// 2026-07-01 20:00 UTC, 04:00 the next day in Taiwan.
const double pageEnd = 1782936000;

/// The last `HelicorderSpec` the page sent.
Map<String, Object?> sentSpec(FakeWindow window) =>
    window.engine.lastArgs('set_helicorder')!['spec']! as Map<String, Object?>;

/// Lets the page send what it wants to see.
Future<void> settleSpec(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 100));
}

String _label(double t, {required bool first}) {
  final at = DateTime.fromMillisecondsSinceEpoch(
    ((t + 28800) * 1000).round(),
    isUtc: true,
  );
  String two(int n) => '$n'.padLeft(2, '0');
  final clock = '${two(at.hour)}:${two(at.minute)}';
  return first || (at.hour == 0 && at.minute == 0)
      ? '${two(at.month)}-${two(at.day)} $clock'
      : clock;
}

List<QnfrTick> _minutes(double lineS) => [
  for (var t = 0.0; t < lineS; t += 60)
    QnfrTick(t: t, major: true, label: '${t ~/ 60}'),
];

/// A page as the engine answers the last spec: [lines] lines that end at
/// [pageEnd], as traces or as a spectrogram.
QnfrFrame answerSpec(
  FakeWindow window, {
  int? lines,
  CoverageState coverage = CoverageState.held,
  bool followsNow = true,
}) {
  final spec = sentSpec(window);
  final lineS = spec['line_s']! as double;
  final count = lines ?? spec['lines']! as int;
  final start = pageEnd - (count - 1) * lineS;
  const cols = 200;
  final random = math.Random(1);
  return heliFrame(
    [
      for (var i = 0; i < count; i++)
        switch (spec['kind']) {
          'spectrogram' => spectroRow(
            _label(start + i * lineS, first: i == 0),
            cols: cols,
            bins: 16,
            dt: lineS / cols,
            k0: ((start + i * lineS) / (lineS / cols)).round(),
            dbMin: -20,
            dbMax: 80,
            cell: (col, bin) => 60 - bin * 5 + 20 * random.nextDouble(),
            coverage: [QnfrCoverage(state: coverage, t0: 0, t1: lineS)],
          ),
          _ => frameRow(
            _label(start + i * lineS, first: i == 0),
            yMin: -100,
            yMax: 100,
            coverage: [QnfrCoverage(state: coverage, t0: 0, t1: lineS)],
            samples: [
              for (var c = 0; c < (i == count - 1 ? cols ~/ 2 : cols); c++) ...[
                -40 * random.nextDouble(),
                40 * random.nextDouble() +
                    (i == count ~/ 2 && c > 60 && c < 90 ? 200.0 : 0),
              ],
            ],
          ),
        },
    ],
    viewport: spec['id']! as String,
    start: start,
    lineS: lineS,
    dt: lineS / cols,
    nowLine: followsNow ? count - 1 : null,
    nowOffsetS: followsNow ? lineS / 2 : null,
    half: 100,
    ticks: _minutes(lineS),
  );
}

/// Gives the window two stations.
void giveStations(FakeWindow window) => window.engine.addNotice(
  const EngineNotice(
    type: 'stations',
    data: {
      'stations': [
        {
          'id': {'net': 'TW', 'sta': 'NACB'},
          'name': '和平',
          'channels': [
            {'loc': '', 'cha': 'BHN'},
            {'loc': '', 'cha': 'BHZ'},
          ],
        },
        {
          'id': {'net': 'TW', 'sta': 'YULB'},
          'name': 'YULB',
          'channels': [
            {'loc': '', 'cha': 'BHZ'},
          ],
        },
      ],
    },
  ),
);
