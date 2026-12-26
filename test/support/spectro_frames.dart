/// Spectrogram rows made by hand, beside the plain ones of `frames.dart`.
library;

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

import 'frames.dart';

/// A spectrogram row of [cols] by [bins] cells, or one without a payload.
QnfrRow spectroRow(
  String label, {
  double rate = 100,
  double dbMin = 0,
  double dbMax = 100,
  int cols = 0,
  int bins = 0,
  double dt = 1,
  int k0 = 0,
  double Function(int col, int bin)? cell,
  List<QnfrCoverage> coverage = const [],
}) => frameRow(
  label,
  rate: rate,
  yMin: 0,
  yMax: rate / 2,
  mode: QnfrMode.spectrogram,
  count: cols * bins,
  coverage: coverage,
  samples: [
    for (var col = 0; col < cols; col++)
      for (var bin = 0; bin < bins; bin++) cell?.call(col, bin) ?? 0,
  ],
  grid: QnfrGrid(
    k0: k0,
    dt: dt,
    cols: cols,
    bins: bins,
    fMin: 0,
    fMax: rate / 2,
    fNyq: rate / 2,
    dbMin: dbMin,
    dbMax: dbMax,
    hasPayload: cols > 0,
    freqTicks: const [],
  ),
);

/// A helicorder frame of [rows], [lineS] seconds each, from [start].
QnfrFrame heliFrame(
  List<QnfrRow> rows, {
  String viewport = 'helicorder',
  double start = 0,
  double lineS = 900,
  int? nowLine,
  double? nowOffsetS,
  double half = 1,
  double dt = 1,
  List<QnfrTick> ticks = const [],
}) => QnfrFrame(
  viewport: viewport,
  now: start + (nowLine ?? rows.length) * lineS + (nowOffsetS ?? 0),
  t0: 0,
  t1: lineS,
  dt: dt,
  k0: 0,
  rows: rows,
  ticks: ticks,
  helicorder: QnfrHelicorder(
    lineS: lineS,
    lines: [for (var i = 0; i < rows.length; i++) start + i * lineS],
    nowLine: nowLine,
    nowOffsetS: nowLine == null ? null : nowOffsetS ?? 0,
    half: half,
  ),
);
