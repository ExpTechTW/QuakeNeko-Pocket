/// Helicorder frames made by hand.
library;

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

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
