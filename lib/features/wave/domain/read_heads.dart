/// Read heads: while a job runs, each wave row shows what the engine reports
/// for its station, and nothing else.
///
/// Positions change only when a new notice arrives. This file only maps that
/// notice onto the plot.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

/// A part of the plot as fractions of its width.
typedef PlotPart = ({double from, double to});

const List<PlotPart> _whole = [(from: 0, to: 1)];

/// The overlay of one wave row while a job holds the event.
final class ReadRow {
  const ReadRow._({
    this.state,
    this.dims = _whole,
    this.head,
    this.spinner = false,
    this.error,
  });

  /// What the job says of the station; null when it has no row for it.
  final RowState? state;

  /// The parts drawn dimmed: everything the engine has not read.
  final List<PlotPart> dims;

  /// Where the line at the reported time is, as a fraction of the width.
  final double? head;

  /// The station is running without a position the row can show.
  final bool spinner;

  /// The failure text of a failed station.
  final String? error;
}

/// The overlay of the row [label].
///
/// - A station the job does not have, one that waits and one that failed: the
///   whole row is dimmed.
/// - One that runs, with a position, on a row against time: bright from the
///   left edge or the start of [scope], whichever is later, to the position,
///   the rest dimmed, and the head at it when it is in the window.
/// - One that runs without a position, or on a row without a time axis
///   (spectra, particle motion): bright, with a spinner on the label.
/// - One that is done: bright, without a head.
ReadRow readRow(
  String label, {
  required bool timeAxis,
  required ProgressView? progress,
  required PlotEdges edges,
  required EventScope? scope,
}) {
  final station = stationOf(label);
  final row = progress?.rows
      .where((item) => item.station == station)
      .firstOrNull;
  if (row == null) return const ReadRow._();
  switch (row.state) {
    case RowState.waiting:
      return const ReadRow._(state: RowState.waiting);
    case RowState.failed:
      return ReadRow._(state: RowState.failed, error: row.error);
    case RowState.done:
      return const ReadRow._(state: RowState.done, dims: []);
    case RowState.running:
      final t = row.t;
      if (t == null || !t.isFinite || !timeAxis || !edges.isValid) {
        return const ReadRow._(
          state: RowState.running,
          dims: [],
          spinner: true,
        );
      }
      final at = edges.xOf(t, 1);
      final from = scope != null && scope.t0.isFinite
          ? math.max(0, edges.xOf(scope.t0, 1)).toDouble()
          : 0.0;
      return ReadRow._(
        state: RowState.running,
        dims: _around(from, at),
        head: at >= 0 && at <= 1 ? at : null,
      );
  }
}

/// The dimmed parts around the bright one.
List<PlotPart> _around(double from, double to) {
  final a = from.clamp(0.0, 1.0);
  final b = to.clamp(0.0, 1.0);
  if (!(b > a)) return _whole;
  return [if (a > 0) (from: 0, to: a), if (b < 1) (from: b, to: 1)];
}
