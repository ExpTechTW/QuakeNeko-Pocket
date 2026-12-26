/// Ported from `event/Beachball.test.ts` and `event/cmtFit.test.ts`.
library;

import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/status_level.dart';
import 'package:quakeneko_pocket/core/engine/model/moment_tensor.dart';
import 'package:quakeneko_pocket/features/inspector/domain/beachball.dart';
import 'package:quakeneko_pocket/features/inspector/domain/cmt_fit.dart';

Matcher _near(double value) => closeTo(value, 1e-6);

CmtFitView _fit({
  double window = 150,
  List<List<double>?> obs = const [null, null, null],
  List<List<double>?> syn = const [null, null, null],
}) => CmtFitView(
  station: 'TW.NACB',
  loc: '',
  distKm: 45,
  azDeg: 10,
  shiftS: 0,
  windowFromS: 0,
  windowLenS: window,
  cc: const [null, null, null],
  obs: obs,
  syn: syn,
);

void main() {
  group('the principal axes', () {
    test('of a vertical strike-slip fault are horizontal', () {
      final axes = principalAxes([0, 0, 0, 1, 0, 0])!;
      expect([axes.t.trend, axes.t.plunge], [_near(45), _near(0)]);
      expect([axes.p.trend, axes.p.plunge], [_near(135), _near(0)]);
    });

    test('of a north–south thrust are up and east–west', () {
      final axes = principalAxes([0, -1, 1, 0, 0, 0])!;
      expect(axes.t.plunge, _near(90));
      expect([axes.p.trend, axes.p.plunge], [_near(90), _near(0)]);
      expect([axes.t.onDisk.x, axes.t.onDisk.y], [_near(0), _near(0)]);
      expect([axes.p.onDisk.x, axes.p.onDisk.y], [_near(1), _near(0)]);
    });

    test('point into the lower hemisphere', () {
      // T plunges 45° east and P 45° west: ttᵀ − ppᵀ has only an ED part.
      final axes = principalAxes([0, 0, 0, 0, 0, 1])!;
      expect([axes.t.trend, axes.t.plunge], [_near(90), _near(45)]);
      expect([axes.p.trend, axes.p.plunge], [_near(270), _near(45)]);
      final at = axes.p.onDisk;
      expect(at.x, isNegative);
      expect(
        math.sqrt(at.x * at.x + at.y * at.y),
        _near(math.sqrt(1 - math.sqrt1_2)),
      );
    });

    test('do not depend on the unit of the tensor', () {
      const mt = [0.2, -0.9, 0.7, 0.3, -0.4, 0.5];
      final small = principalAxes(mt)!;
      final large = principalAxes([for (final value in mt) value * 3e18])!;
      expect(large.p.trend, _near(small.p.trend));
      expect(large.t.plunge, _near(small.t.plunge));
    });

    test('are none for a zero, broken or isotropic tensor', () {
      expect(principalAxes([0, 0, 0, 0, 0, 0]), isNull);
      expect(principalAxes([1, double.nan, 0, 0, 0, 0]), isNull);
      expect(principalAxes([1, 1, 1, 0, 0, 0]), isNull);
    });
  });

  test('the ball is filled where the first motion is up', () {
    const mt = [0.0, 0.0, 0.0, 1.0, 0.0, 0.0];
    // North-east and south-west push out, the other two pull in.
    expect(radiationAt(mt, 0.5, 0.5), isPositive);
    expect(radiationAt(mt, -0.5, 0.5), isNegative);
    expect(radiationAt(mt, 1, 1), 0);
    final runs = compression(mt);
    expect(runs, isNotEmpty);
    for (final run in runs) {
      final middle = run.x + run.width / 2;
      expect(middle.sign, run.y + run.height / 2 < 0 ? 1 : -1);
    }
  });

  test('a nodal plane runs from rim to rim along its strike', () {
    final vertical = nodalPlane(const FocalPlaneView(strike: 0, dip: 90));
    expect([vertical.first.x, vertical.first.y], [_near(0), _near(-1)]);
    expect([vertical.last.x, vertical.last.y], [_near(0), _near(1)]);
    expect(vertical[vertical.length ~/ 2].x, _near(0));
    // Dipping 45° east it bows to the east.
    final dipping = nodalPlane(const FocalPlaneView(strike: 0, dip: 45));
    expect(dipping[dipping.length ~/ 2].x, isPositive);
  });

  group('a waveform fit', () {
    test('is scaled by its largest observed or synthetic sample', () {
      expect(
        fitPeak(
          _fit(
            obs: const [
              [1, -3],
              null,
              [2],
            ],
            syn: const [
              [0.5],
              [double.nan, -4],
              null,
            ],
          ),
        ),
        4,
      );
      expect(fitPeak(_fit()), 0);
    });

    test('is drawn about mid height, its peak at 0.84 of the half', () {
      List<List<double>> points(List<double> samples, double peak) => [
        for (final (:x, :y) in fitPoints(
          samples,
          peak: peak,
          width: 100,
          height: 40,
        ))
          [x, y],
      ];
      expect(points([0, 1, -1], 1), [
        [0, 20],
        [50, _near(3.2)],
        [100, _near(36.8)],
      ]);
      expect(points([double.nan, 0], 1), [
        [0, 20],
        [100, 20],
      ]);
      expect(points([1], 1), isEmpty);
      expect(points([1, 2], 0), isEmpty);
    });

    test('has a time scale bar of a round step within a third', () {
      expect([150, 60, 200, 0.2].map((s) => scaleBarSeconds(s.toDouble())), [
        30,
        15,
        60,
        0.1,
      ]);
      expect(scaleBarSeconds(0), isNull);
      expect(scaleBarSeconds(double.nan), isNull);
    });

    test('shares one window when all are within 1 %', () {
      expect(sharedWindowS([_fit(), _fit(window: 150.9)]), 150);
      expect(sharedWindowS([_fit(), _fit(window: 120)]), isNull);
      expect(sharedWindowS(const []), isNull);
    });

    test('has its distance, shift and correlation in words', () {
      expect([distanceText(45.26), distanceText(123.6)], ['45.3', '124']);
      expect([1.24, -0.86, 0.02].map(shiftText), ['+1.2', '\u22120.9', '0.0']);
      expect([0.6, 0.45, 0.1, null].map(ccLevel), [
        StatusLevel.ok,
        StatusLevel.warn,
        StatusLevel.danger,
        StatusLevel.none,
      ]);
    });
  });
}
