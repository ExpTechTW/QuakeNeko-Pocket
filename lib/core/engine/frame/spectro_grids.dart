/// Whole spectrogram grids, kept so that a frame may send only what changed.
///
/// A live spectrogram row sends the columns that changed since the payload
/// before, or nothing. Two things have to survive that: every reader must see
/// the whole grid, and no change may be lost when a frame is never drawn. The
/// first is [SpectroGrids.apply], the second [mergeUndrawnFrame].
library;

import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

/// One row's whole grid, as the engine last described it.
final class HeldGrid {
  HeldGrid._(this.grid, this._samples, this._revision);

  /// Its geometry.
  final QnfrGrid grid;

  Float32List _samples;
  int _revision;

  /// Whether [_samples] is this object's own. A whole payload is a view of its
  /// frame until the first patch has to write into it.
  bool _owned = false;

  /// `cols · bins` cells, patched in place: see [SpectroGrids].
  Float32List get samples => _samples;

  /// Grows with every payload.
  int get revision => _revision;

  void _patch(int at, int length, Float32List columns, int revision) {
    if (!_owned) {
      _samples = Float32List.fromList(_samples);
      _owned = true;
    }
    _samples.setRange(at, at + length, columns);
    _revision = revision;
  }
}

/// The whole grids of every viewport, by row.
///
/// Rows match by label, counted when one label is shown twice. A patch is
/// written into the grid **in place**: the desktop allocates a new grid for
/// every patch and lets a renderer compare arrays, which on a phone would be
/// megabytes of garbage a second. Here a renderer compares
/// [QnfrGrid.revision] instead, and must not keep the list to tell versions
/// apart.
final class SpectroGrids {
  final Map<String, Map<String, HeldGrid>> _viewports = {};
  int _revision = 0;

  /// The grid held for a row, null before its first whole payload. For a
  /// renderer that starts between payloads.
  HeldGrid? find(String viewport, String label, {int nth = 0}) =>
      _viewports[viewport]?[_key(label, nth)];

  /// Forgets a viewport that was removed.
  void remove(String viewport) => _viewports.remove(viewport);

  /// [frame] with every spectrogram row holding its whole grid.
  ///
  /// Call it for every wave frame as it arrives, drawn or not: then no patch
  /// is lost. A row whose frame had no payload also gets the grid, with
  /// `hasPayload` still false. The engine patches only a grid the page holds,
  /// of the same layout; a patch over anything else is dropped with the grid
  /// it missed, and the row stays empty until a whole one comes.
  QnfrFrame apply(QnfrFrame frame) {
    if (frame.helicorder != null) return frame;
    final grids = _viewports[frame.viewport] ?? {};
    final keyOf = _RowKeys();
    final keys = <String>{};
    List<QnfrRow>? rows;
    for (var i = 0; i < frame.rows.length; i++) {
      final row = frame.rows[i];
      final grid = row.grid;
      if (row.mode != QnfrMode.spectrogram) continue;
      final key = keyOf(row);
      if (grid == null) continue;
      keys.add(key);
      final next = _applyRow(grids, key, row, grid);
      if (!identical(next, row)) (rows ??= [...frame.rows])[i] = next;
    }
    grids.removeWhere((key, _) => !keys.contains(key));
    if (grids.isEmpty) {
      _viewports.remove(frame.viewport);
    } else {
      _viewports[frame.viewport] = grids;
    }
    return rows == null ? frame : frame.withRows(rows);
  }

  QnfrRow _applyRow(
    Map<String, HeldGrid> grids,
    String key,
    QnfrRow row,
    QnfrGrid grid,
  ) {
    final cells = grid.cols * grid.bins;
    final held = grids[key];
    if (!grid.hasPayload) {
      // Nothing changed. Another layout means the engine will send it whole.
      return held != null && held.grid.sameLayout(grid)
          ? row.withSamples(
              held.samples,
              grid: grid.withPayload(
                hasPayload: false,
                revision: held.revision,
              ),
            )
          : row;
    }
    if (!grid.isPatch) {
      if (cells <= 0 || row.samples.length < cells) {
        grids.remove(key);
        return row;
      }
      final revision = ++_revision;
      final whole = grid.withPayload(hasPayload: true, revision: revision);
      final samples = row.samples.length == cells
          ? row.samples
          : Float32List.sublistView(row.samples, 0, cells);
      grids[key] = HeldGrid._(whole, samples, revision);
      return row.withSamples(samples, grid: whole);
    }
    final at = (grid.patchK0! - grid.k0) * grid.bins;
    final length = grid.patchCols! * grid.bins;
    if (held == null ||
        !held.grid.sameLayout(grid) ||
        at < 0 ||
        length < 1 ||
        at + length > cells ||
        row.samples.length < length) {
      grids.remove(key);
      return row.withSamples(
        Float32List(0),
        grid: grid.withPayload(hasPayload: false, revision: 0),
      );
    }
    final base = held.revision;
    held._patch(at, length, row.samples, ++_revision);
    return row.withSamples(
      held.samples,
      grid: grid.withPayload(
        hasPayload: true,
        revision: held.revision,
        patchK0: grid.patchK0,
        patchCols: grid.patchCols,
        patchBase: base,
      ),
    );
  }
}

/// Row keys of one frame, in paint order: the label, counted when it is shown
/// twice. Only spectrogram rows may be asked for.
final class _RowKeys {
  final Map<String, int> _seen = {};

  String call(QnfrRow row) {
    final nth = _seen.update(
      row.label,
      (count) => count + 1,
      ifAbsent: () => 0,
    );
    return _key(row.label, nth);
  }
}

String _key(String label, int nth) => nth == 0 ? label : '$label\u0000$nth';

/// [next] with every payload carried forward that [undrawn] had and nothing
/// drew: the page was hidden, or two frames landed between two paints.
///
/// Wave rows match by label, on the same grid layout. A patch over the grid of
/// the frame it overwrites grows to cover both patches, over the grid before
/// them; over a whole grid nobody drew, it is uploaded whole. Helicorder rows
/// match by index, on the same line start and layout.
QnfrFrame mergeUndrawnFrame(QnfrFrame undrawn, QnfrFrame next) {
  if (undrawn.viewport != next.viewport) return next;
  if (undrawn.helicorder != null || next.helicorder != null) {
    return _mergeLines(undrawn, next);
  }
  final keyBefore = _RowKeys();
  final carried = <String, QnfrRow>{
    for (final row in undrawn.rows)
      if (row.mode == QnfrMode.spectrogram) keyBefore(row): row,
  }..removeWhere((_, row) => !_hasWholeGrid(row));
  if (carried.isEmpty) return next;
  final keyNext = _RowKeys();
  List<QnfrRow>? rows;
  for (var i = 0; i < next.rows.length; i++) {
    final row = next.rows[i];
    if (row.mode != QnfrMode.spectrogram) continue;
    final grid = row.grid;
    final carry = carried[keyNext(row)];
    final before = carry?.grid;
    if (grid == null || carry == null || before == null) continue;
    final merged = _mergeGrid(grid, before);
    if (merged == null) continue;
    (rows ??= [...next.rows])[i] = row.withSamples(
      grid.hasPayload ? row.samples : carry.samples,
      grid: merged,
    );
  }
  return rows == null ? next : next.withRows(rows);
}

/// What a row uploads after [before] was not, or null when it is [grid].
QnfrGrid? _mergeGrid(QnfrGrid grid, QnfrGrid before) {
  if (!grid.hasPayload) {
    if (!before.sameLayout(grid)) return null;
    return grid.withPayload(
      hasPayload: true,
      revision: before.revision,
      patchK0: before.patchK0,
      patchCols: before.patchCols,
      patchBase: before.patchBase,
    );
  }
  if (!grid.isPatch) return null;
  if (!before.isPatch ||
      grid.patchBase != before.revision ||
      !before.sameLayout(grid)) {
    // Written over a grid no renderer has: this payload goes whole.
    return grid.withPayload(hasPayload: true, revision: grid.revision);
  }
  final low = _min(before.patchK0!, grid.patchK0!);
  final high = _max(
    before.patchK0! + before.patchCols!,
    grid.patchK0! + grid.patchCols!,
  );
  return grid.withPayload(
    hasPayload: true,
    revision: grid.revision,
    patchK0: low,
    patchCols: high - low,
    patchBase: before.patchBase,
  );
}

QnfrFrame _mergeLines(QnfrFrame undrawn, QnfrFrame next) {
  final before = undrawn.helicorder?.lines;
  final lines = next.helicorder?.lines;
  if (before == null || lines == null) return next;
  List<QnfrRow>? rows;
  for (var i = 0; i < next.rows.length; i++) {
    final row = next.rows[i];
    final grid = row.grid;
    if (row.mode != QnfrMode.spectrogram || grid == null || grid.hasPayload) {
      continue;
    }
    if (!_sameLine(before, lines, i) || i >= undrawn.rows.length) continue;
    final old = undrawn.rows[i];
    if (!_hasWholeGrid(old) || !old.grid!.sameLayout(grid)) continue;
    (rows ??= [...next.rows])[i] = row.withSamples(
      old.samples,
      grid: grid.withPayload(hasPayload: true, revision: grid.revision),
    );
  }
  return rows == null ? next : next.withRows(rows);
}

/// [next] with each helicorder line the engine sent without samples given the
/// samples it had in [before], so every reader sees every line whole.
///
/// A wave line says so with `kept`, a spectrogram line with a grid without a
/// payload. Both keep the very list of [before], which is what lets a renderer
/// skip a line. The engine leaves a line out only when the frame before had
/// the same line in the same row; a line [before] cannot fill stays empty.
QnfrFrame fillKeptLines(QnfrFrame? before, QnfrFrame next) {
  final lines = next.helicorder?.lines;
  final held = before?.helicorder?.lines;
  if (before == null ||
      lines == null ||
      held == null ||
      before.viewport != next.viewport ||
      before.rows.length != next.rows.length) {
    return next;
  }
  List<QnfrRow>? rows;
  for (var i = 0; i < next.rows.length; i++) {
    final row = next.rows[i];
    final grid = row.grid;
    final withheld = grid != null && !grid.hasPayload;
    if (!row.kept && !withheld) continue;
    final old = before.rows[i];
    if (old.mode != row.mode || !_sameLine(held, lines, i)) continue;
    if (withheld && !(old.grid?.sameLayout(grid) ?? false)) continue;
    (rows ??= [...next.rows])[i] = row.withSamples(old.samples);
  }
  return rows == null ? next : next.withRows(rows);
}

bool _hasWholeGrid(QnfrRow row) {
  final grid = row.grid;
  return row.mode == QnfrMode.spectrogram &&
      grid != null &&
      grid.hasPayload &&
      grid.cols > 0 &&
      grid.bins > 0 &&
      row.samples.length >= grid.cols * grid.bins;
}

bool _sameLine(List<double> a, List<double> b, int index) =>
    index < a.length && index < b.length && a[index] == b[index];

int _min(int a, int b) => a < b ? a : b;

int _max(int a, int b) => a > b ? a : b;
