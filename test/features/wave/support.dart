/// A page of waves made by hand, for the tests of the wave pane.
library;

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

import '../../core/engine/notices.dart';
import '../../support/frames.dart';
import '../../support/window_harness.dart';

/// The rows of [waveFrame]: a trace of each kind, and two more traces of the
/// first station.
const List<String> waveRows = [
  'TW.NACB..BHZ',
  'TW.NACB..BHN',
  'TW.NACB..BHE',
  'TW.SSLB..BHZ',
  'TW.YULB..HHZ',
  'TW.TWGB..HHZ',
];

/// A trace with an onset at [at], in one column per tenth of a second.
QnfrRow traceRow(
  String label, {
  double t0 = 0,
  double t1 = 120,
  double at = 30,
  double? latencyS,
  List<QnfrCoverage>? coverage,
  List<QnfrArrival> arrivals = const [],
}) {
  final random = math.Random(label.hashCode);
  return frameRow(
    label,
    yMin: -3500,
    yMax: 3500,
    latencyS: latencyS,
    arrivals: arrivals,
    coverage:
        coverage ?? [QnfrCoverage(state: CoverageState.held, t0: t0, t1: t1)],
    samples: [
      for (var t = t0; t < t1; t += 0.1) ...[
        for (final side in const [-1, 1])
          side *
              (60 +
                  40 * random.nextDouble() +
                  (t < at
                      ? 0
                      : 3000 * math.exp(-(t - at) / 20) * random.nextDouble())),
      ],
    ],
  );
}

/// A spectrogram with ticks, brighter after [at].
QnfrRow spectroRowWithTicks(
  String label, {
  double t0 = 0,
  double t1 = 120,
  double at = 34,
}) {
  const bins = 24;
  final cols = (t1 - t0).round();
  return frameRow(
    label,
    yMin: 0,
    yMax: 50,
    mode: QnfrMode.spectrogram,
    count: cols * bins,
    coverage: [QnfrCoverage(state: CoverageState.held, t0: t0, t1: t1)],
    samples: [
      for (var col = 0; col < cols; col++)
        for (var bin = 0; bin < bins; bin++)
          (t0 + col > at ? 70.0 : 25.0) + 20 * math.sin(col * 0.7 + bin),
    ],
    grid: QnfrGrid(
      k0: t0.round(),
      dt: 1,
      cols: cols,
      bins: bins,
      fMin: 0,
      fMax: 50,
      fNyq: 50,
      dbMin: 0,
      dbMax: 100,
      hasPayload: true,
      freqTicks: const [
        QnfrFreqTick(f: 0, label: '0'),
        QnfrFreqTick(f: 25, label: '25'),
        QnfrFreqTick(f: 50, label: '50'),
      ],
      revision: 1,
    ),
  );
}

QnfrXy _xy(QnfrXyKind kind) {
  final spectra = kind == QnfrXyKind.spectra;
  return QnfrXy(
    kind: kind,
    xMin: spectra ? 0.1 : -100,
    xMax: spectra ? 10 : 100,
    yMin: spectra ? -200 : -100,
    yMax: spectra ? -80 : 100,
    xLog: spectra,
    xLabel: spectra ? 'axis.frequency_hz' : 'axis.east_counts',
    yLabel: spectra ? 'axis.psd_acceleration' : 'axis.north_counts',
    units: spectra ? QnfrXyUnits.acceleration : QnfrXyUnits.counts,
    missing: const [],
    t0: 0,
    t1: 120,
    channels: spectra
        ? const ['TW.YULB..HHZ']
        : const ['TW.TWGB..HHE', 'TW.TWGB..HHN'],
    filter: null,
    welch: spectra
        ? const QnfrWelch(segmentS: 20, overlap: 0.5, segments: 5)
        : null,
    response: spectra ? QnfrXyResponse.removed : null,
    peak: spectra ? (1, -100) : null,
    references: const [],
    event: null,
    samples: Float32List.fromList([
      for (var i = 0; i <= 60; i++) ...[
        if (spectra) ...[
          0.1 * math.pow(100, i / 60).toDouble(),
          -150 + 40 * math.sin(i / 9),
        ] else ...[
          80 * math.cos(i / 5),
          60 * math.sin(i / 4),
        ],
      ],
    ]),
  );
}

/// The page of [waveRows] over `[t0, t1]`.
QnfrFrame waveFrame({double t0 = 0, double t1 = 120, double? now}) => frameOf(
  [
    traceRow(
      waveRows[0],
      t0: t0,
      t1: t1,
      arrivals: const [
        QnfrArrival(phase: 'P', time: 31),
        QnfrArrival(phase: 'S', time: 43),
      ],
    ),
    traceRow(
      waveRows[1],
      t0: t0,
      t1: t1,
      coverage: [
        QnfrCoverage(state: CoverageState.held, t0: t0, t1: t0 + 60),
        QnfrCoverage(state: CoverageState.loading, t0: t0 + 60, t1: t1),
      ],
    ),
    traceRow(waveRows[2], t0: t0, t1: t1, latencyS: 242),
    spectroRowWithTicks(waveRows[3], t0: t0, t1: t1),
    for (final (index, kind) in [
      QnfrXyKind.spectra,
      QnfrXyKind.particle,
    ].indexed)
      frameRow(
        waveRows[4 + index],
        mode: QnfrMode.xy,
        count: 61,
        yMin: kind == QnfrXyKind.spectra ? -200 : -100,
        yMax: kind == QnfrXyKind.spectra ? -80 : 100,
        xy: _xy(kind),
        samples: _xy(kind).samples,
      ),
  ],
  t0: t0,
  t1: t1,
  now: now,
  ticks: [
    for (var t = t0; t <= t1; t += 10)
      QnfrTick(t: t, major: (t - t0) % 30 == 0, label: '$t'),
  ],
);

/// Shows [waveFrame] in [window], with the picks of `eventView`.
void showWaves(FakeWindow window, {QnfrFrame? frame, bool event = true}) {
  window.scope.workspace.applyPreset(waveRows);
  if (event) {
    window.engine.addNotice(notice('event', {'event': eventView()}));
  }
  window.scope.frames.add(frame ?? waveFrame());
}
