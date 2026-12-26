/// The geometry of a focal-mechanism ball: the lower hemisphere on a Schmidt
/// equal-area disk of radius 1.
///
/// A moment tensor is `[nn, ee, dd, ne, nd, ed]` in north, east, down. A point
/// on the disk is `x` to the east and `y` to the south, as a screen has it.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/engine/model/moment_tensor.dart';

/// A point on the disk.
typedef DiskPoint = ({double x, double y});

/// A run of cells of the disk's grid where the first motion is up.
typedef DiskRun = ({double x, double y, double width, double height});

const int _grid = 48;
const int _curveSteps = 48;

/// The radiated P amplitude `gᵀ M g` in the direction of the disk point [east],
/// [north]; 0 outside the disk.
double radiationAt(List<double> mt, double east, double north) {
  final r2 = east * east + north * north;
  if (r2 > 1) return 0;
  // r = √2 · sin(i / 2), so sin i = r · √(2 − r²) and cos i = 1 − r², down.
  final down = 1 - r2;
  final scale = math.sqrt(math.max(0, 2 - r2));
  final e = east * scale;
  final n = north * scale;
  final [nn, ee, dd, ne, nd, ed] = mt;
  return nn * n * n +
      ee * e * e +
      dd * down * down +
      2 * (ne * n * e + nd * n * down + ed * e * down);
}

/// The curve of a nodal plane, from rim to rim.
List<DiskPoint> nodalPlane(FocalPlaneView plane) {
  final strike = plane.strike * math.pi / 180;
  final dip = plane.dip * math.pi / 180;
  // Along the strike (horizontal), and down the dip.
  final (uEast, uNorth) = (math.sin(strike), math.cos(strike));
  final vEast = uNorth * math.cos(dip);
  final vNorth = -uEast * math.cos(dip);
  final vDown = math.sin(dip);
  return [
    for (var i = 0; i <= _curveSteps; i++)
      _project(
        east:
            math.cos(i / _curveSteps * math.pi) * uEast +
            math.sin(i / _curveSteps * math.pi) * vEast,
        north:
            math.cos(i / _curveSteps * math.pi) * uNorth +
            math.sin(i / _curveSteps * math.pi) * vNorth,
        down: math.sin(i / _curveSteps * math.pi) * vDown,
      ),
  ];
}

DiskPoint _project({
  required double east,
  required double north,
  required double down,
}) {
  final scale = math.sqrt(1 + math.max(0, down));
  return (x: east / scale, y: -north / scale);
}

/// Where the first motion is up, as runs of cells of a 48 × 48 grid. They reach
/// over the rim: clip them to the disk.
List<DiskRun> compression(List<double> mt) {
  const step = 2 / _grid;
  final runs = <DiskRun>[];
  for (var row = 0; row < _grid; row++) {
    final north = 1 - (row + 0.5) * step;
    var start = -1;
    for (var col = 0; col <= _grid; col++) {
      final east = -1 + (col + 0.5) * step;
      final up =
          col < _grid &&
          east * east + north * north <= 1.04 &&
          radiationAt(mt, east, north) > 0;
      if (up && start < 0) {
        start = col;
      } else if (!up && start >= 0) {
        runs.add((
          x: -1 + start * step,
          y: -1 + row * step,
          width: (col - start) * step,
          // Over the row below, so that no seam shows between them.
          height: step + 0.004,
        ));
        start = -1;
      }
    }
  }
  return runs;
}

/// A principal axis of a moment tensor, pointing into the lower hemisphere.
final class PrincipalAxis {
  /// The axis along the unit vector [north], [east], [down].
  const PrincipalAxis(this.north, this.east, this.down);

  /// Its components.
  final double north;

  /// See [north].
  final double east;

  /// See [north].
  final double down;

  /// Clockwise from north, degrees.
  double get trend {
    final degrees = math.atan2(east, north) * 180 / math.pi;
    return degrees < 0 ? degrees + 360 : degrees;
  }

  /// Below the horizontal, degrees.
  double get plunge => math.asin(down.clamp(-1, 1)) * 180 / math.pi;

  /// Where it leaves the ball.
  DiskPoint get onDisk => _project(east: east, north: north, down: down);
}

/// The P axis (pressure, the least eigenvalue) and the T axis (tension, the
/// greatest) of [mt]; null when it is zero, broken, or the same in every
/// direction.
({PrincipalAxis p, PrincipalAxis t})? principalAxes(List<double> mt) {
  if (mt.length < 6 || mt.any((value) => !value.isFinite)) return null;
  if (mt.every((value) => value == 0)) return null;
  final (:values, :vectors) = _eigen(mt);
  var low = 0;
  var high = 0;
  for (var i = 1; i < 3; i++) {
    if (values[i] < values[low]) low = i;
    if (values[i] > values[high]) high = i;
  }
  return low == high ? null : (p: _axis(vectors, low), t: _axis(vectors, high));
}

PrincipalAxis _axis(List<List<double>> vectors, int column) {
  var [n, e, d] = [for (final row in vectors) row[column]];
  final length = math.sqrt(n * n + e * e + d * d);
  if (length > 0) {
    n /= length;
    e /= length;
    d /= length;
  }
  final horizontal = d.abs() < 1e-9;
  if (horizontal) d = 0;
  // Down; a horizontal axis takes the trend in [0, 180).
  final azimuth = math.atan2(e, n);
  final turn = horizontal
      ? azimuth < -1e-12 || azimuth >= math.pi - 1e-12
      : d < 0;
  return turn ? PrincipalAxis(-n, -e, -d) : PrincipalAxis(n, e, d);
}

/// The eigenvalues of the symmetric tensor [mt] and their unit vectors as
/// columns, by Jacobi rotations, as the engine finds them.
({List<double> values, List<List<double>> vectors}) _eigen(List<double> mt) {
  final [nn, ee, dd, ne, nd, ed, ...] = mt;
  final a = [
    [nn, ne, nd],
    [ne, ee, ed],
    [nd, ed, dd],
  ];
  final v = [
    [1.0, 0.0, 0.0],
    [0.0, 1.0, 0.0],
    [0.0, 0.0, 1.0],
  ];
  // The rounding floor belongs to the tensor's own size: one in N·m has
  // elements of 1e17 and never gets below an absolute one.
  final size = mt.take(6).fold<double>(0, (sum, value) => sum + value * value);
  for (var sweep = 0; sweep < 50; sweep++) {
    final off = a[0][1] * a[0][1] + a[0][2] * a[0][2] + a[1][2] * a[1][2];
    if (off <= size * 1e-30) break;
    for (final (p, q) in const [(0, 1), (0, 2), (1, 2)]) {
      final apq = a[p][q];
      if (apq == 0) continue;
      final theta = (a[q][q] - a[p][p]) / (2 * apq);
      final t =
          (theta < 0 ? -1 : 1) / (theta.abs() + math.sqrt(theta * theta + 1));
      final c = 1 / math.sqrt(t * t + 1);
      final s = t * c;
      for (final row in [...a, ...v]) {
        final (rp, rq) = (row[p], row[q]);
        row[p] = c * rp - s * rq;
        row[q] = s * rp + c * rq;
      }
      for (var k = 0; k < 3; k++) {
        final (pk, qk) = (a[p][k], a[q][k]);
        a[p][k] = c * pk - s * qk;
        a[q][k] = s * pk + c * qk;
      }
    }
  }
  return (values: [a[0][0], a[1][1], a[2][2]], vectors: v);
}
