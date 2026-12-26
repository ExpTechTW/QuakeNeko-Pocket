/// Frames made by hand, for tests of what is drawn from them.
library;

import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

/// One row. [count] is the pairs of [samples] unless given.
QnfrRow frameRow(
  String label, {
  double rate = 100,
  double yMin = -1,
  double yMax = 1,
  double? latencyS,
  QnfrMode mode = QnfrMode.columns,
  int? count,
  List<QnfrCoverage> coverage = const [],
  List<QnfrArrival> arrivals = const [],
  QnfrGrid? grid,
  QnfrXy? xy,
  List<double> samples = const [],
}) => QnfrRow(
  label: label,
  rate: rate,
  yMin: yMin,
  yMax: yMax,
  latencyS: latencyS,
  mode: mode,
  count: count ?? samples.length ~/ 2,
  coverage: coverage,
  picks: const [],
  arrivals: arrivals,
  grid: grid,
  xy: xy,
  samples: Float32List.fromList(samples),
);

/// One frame of [rows] over `[t0, t1]`.
QnfrFrame frameOf(
  List<QnfrRow> rows, {
  String viewport = 'main',
  double? now,
  double t0 = 0,
  double t1 = 60,
  double dt = 0.1,
  int? k0,
  List<QnfrTick> ticks = const [],
}) => QnfrFrame(
  viewport: viewport,
  now: now ?? t1,
  t0: t0,
  t1: t1,
  dt: dt,
  k0: k0 ?? (t0 / dt).floor(),
  rows: rows,
  ticks: ticks,
  helicorder: null,
);
