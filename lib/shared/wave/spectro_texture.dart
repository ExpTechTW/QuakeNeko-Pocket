/// A spectrogram as pictures the renderer keeps.
library;

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';
import 'package:quakeneko_pocket/shared/wave/plot_geometry.dart';

/// The columns of one tile.
const int spectroTileCols = 64;

/// One spectrogram row's cells, coloured and kept between frames.
///
/// The grid is cut into tiles that stay at their place in time. A live row
/// changes a column or two per frame, so one tile is coloured again and sent
/// to the renderer, and the others are the pictures they were. The whole grid
/// is coloured only for new colours.
///
/// A picture is made off this thread, a frame or so later. A tile shows the one
/// before it until then.
final class SpectroTexture {
  /// Tells [onPicture] when a picture arrived and the plot has to paint again.
  SpectroTexture({this.onPicture});

  /// Called for each new picture.
  final VoidCallback? onPicture;

  final Map<int, _Tile> _tiles = {};
  int _bins = 0;
  double _dt = 0;
  int _revision = -1;
  Float32List? _source;
  QnfrGrid? _grid;
  SpectroPalette? _palette;
  double _dbMin = 0;
  double _dbMax = 0;
  int _uploads = 0;

  /// How many tiles were sent to the renderer so far.
  @visibleForTesting
  int get debugUploads => _uploads;

  /// Takes the cells of [grid], [samples] being the whole of it: columns from
  /// the first, each with its lowest bin first.
  void update(
    QnfrGrid grid,
    Float32List samples, {
    required SpectroPalette palette,
    required double dbMin,
    required double dbMax,
  }) {
    if (grid.cols < 1 ||
        grid.bins < 1 ||
        !(grid.dt > 0) ||
        samples.length < grid.cols * grid.bins) {
      _clear();
      return;
    }
    if (grid.bins != _bins || grid.dt != _dt) _clear();
    final colours = palette != _palette || dbMin != _dbMin || dbMax != _dbMax;
    // Rows of a helicorder are never patched and count no revision there.
    final known = grid.revision == 0
        ? identical(samples, _source) && (_grid?.sameLayout(grid) ?? false)
        : grid.revision == _revision;
    final patched =
        !known &&
        grid.isPatch &&
        grid.patchBase == _revision &&
        (_grid?.sameLayout(grid) ?? false);
    _bins = grid.bins;
    _dt = grid.dt;
    _palette = palette;
    _dbMin = dbMin;
    _dbMax = dbMax;
    _grid = grid;
    _source = samples;
    _revision = grid.revision;
    if (known && !colours) return;

    final first = grid.k0;
    final end = grid.k0 + grid.cols;
    if (!known) {
      final from = patched ? grid.patchK0! : first;
      final to = patched ? from + grid.patchCols! : end;
      _tiles.removeWhere((index, tile) {
        final gone = index < _tileOf(first) || index > _tileOf(end - 1);
        if (gone) tile.dispose();
        return gone;
      });
      for (var index = _tileOf(from); index <= _tileOf(to - 1); index++) {
        _tiles
            .putIfAbsent(index, () => _Tile(index, grid.bins))
            .take(grid, samples);
      }
    }
    for (final tile in _tiles.values) {
      if (!tile.dirty && !colours) continue;
      tile.colour(palette, dbMin, dbMax, () => onPicture?.call());
      _uploads++;
    }
  }

  static int _tileOf(int column) => (column / spectroTileCols).floor();

  /// Draws the cells in [row] on a plot that shows [edges], in the frequency
  /// band of the grid. A missing cell is transparent.
  void paint(ui.Canvas canvas, ui.Rect row, PlotEdges edges, double dpr) {
    final grid = _grid;
    if (grid == null || !edges.isValid) return;
    final (:top, :height) = spectroSourceRows(grid);
    // On whole device pixels, so that no line shows between two tiles.
    double x(int column) =>
        row.left +
        (edges.xOf(column * grid.dt, row.width) * dpr).roundToDouble() / dpr;
    // The nearest cell: smoothing would blur bins into each other and fade the
    // edge of a missing cell.
    final paint = ui.Paint()..filterQuality = ui.FilterQuality.none;
    for (final tile in _tiles.values) {
      final image = tile.image;
      if (image == null) continue;
      final start = tile.index * spectroTileCols;
      final left = x(start);
      final right = x(start + spectroTileCols);
      if (right <= row.left || left >= row.right) continue;
      canvas.drawImageRect(
        image,
        ui.Rect.fromLTWH(0, top, spectroTileCols.toDouble(), height),
        ui.Rect.fromLTRB(left, row.top, right, row.bottom),
        paint,
      );
    }
  }

  void _clear() {
    for (final tile in _tiles.values) {
      tile.dispose();
    }
    _tiles.clear();
    _revision = -1;
    _grid = null;
    _source = null;
  }

  /// Frees every picture.
  void dispose() => _clear();
}

/// [spectroTileCols] columns from a fixed place in time.
final class _Tile {
  _Tile(this.index, this.bins)
    : _cells = Float32List(spectroTileCols * bins)
        ..fillRange(0, spectroTileCols * bins, double.nan);

  final int index;
  final int bins;
  final Float32List _cells;
  ui.Image? image;
  bool dirty = true;
  int _asked = 0;
  int _shown = 0;
  bool _disposed = false;

  /// Copies its part of the grid, and is [dirty] when that changed a cell.
  void take(QnfrGrid grid, Float32List samples) {
    final start = index * spectroTileCols;
    for (var column = 0; column < spectroTileCols; column++) {
      final at = (start + column - grid.k0) * bins;
      final inside = at >= 0 && at < grid.cols * bins;
      final to = column * bins;
      for (var bin = 0; bin < bins; bin++) {
        final next = inside ? samples[at + bin] : double.nan;
        final held = _cells[to + bin];
        if (next == held || (next.isNaN && held.isNaN)) continue;
        _cells[to + bin] = next;
        dirty = true;
      }
    }
  }

  /// Makes the picture anew, its first row the highest bin, and calls [ready]
  /// when it is there.
  void colour(
    SpectroPalette palette,
    double dbMin,
    double dbMax,
    VoidCallback ready,
  ) {
    final lut = spectroPaletteLut(palette).buffer.asUint32List();
    final pixels = Uint32List(_cells.length);
    final range = dbMax - dbMin;
    final scale = 255 / (range > 1e-6 ? range : 1e-6);
    for (var column = 0; column < spectroTileCols; column++) {
      for (var bin = 0; bin < bins; bin++) {
        final value = _cells[column * bins + bin];
        if (!value.isFinite) continue;
        final level = ((value - dbMin) * scale).clamp(0.0, 255.0).round();
        pixels[(bins - 1 - bin) * spectroTileCols + column] = lut[level];
      }
    }
    final turn = ++_asked;
    ui.decodeImageFromPixels(
      pixels.buffer.asUint8List(),
      spectroTileCols,
      bins,
      ui.PixelFormat.rgba8888,
      (made) {
        // An older picture that comes after a newer one is of no use.
        if (_disposed || turn < _shown) {
          made.dispose();
          return;
        }
        image?.dispose();
        image = made;
        _shown = turn;
        ready();
      },
    );
    dirty = false;
  }

  void dispose() {
    _disposed = true;
    image?.dispose();
    image = null;
  }
}
