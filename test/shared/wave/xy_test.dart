import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/wave/xy.dart';

/// The small type size of the desktop's compact density, which its own tests
/// use.
const double _micro = 10;

const XyScale _log = (xMin: 1, xMax: 100, yMin: -40, yMax: 0, xLog: true);
const XyScale _linear = (xMin: -10, xMax: 10, yMin: 0, yMax: 100, xLog: false);
const XyScale _square = (
  xMin: -7423,
  xMax: 7423,
  yMin: -7423,
  yMax: 7423,
  xLog: false,
);

XyLayout _spectra(double width, double height, [double micro = _micro]) =>
    XyLayout.of(XyPlotKind.spectra, Size(width, height), micro);

XyLayout _particle(double width, double height) =>
    XyLayout.of(XyPlotKind.particle, Size(width, height), _micro);

Rect _box(TickLabel label, XyLayout layout, {required bool vertical}) {
  final m = layout.metrics;
  final width = label.text.length * m.charWidth;
  final left = switch (label.anchor) {
    TickAnchor.start => label.at.dx,
    TickAnchor.middle => label.at.dx - width / 2,
    TickAnchor.end => label.at.dx - width,
  };
  final top = vertical ? label.at.dy - m.labelHeight / 2 : label.at.dy;
  return Rect.fromLTWH(left, top, width, m.labelHeight);
}

void main() {
  test('values map to fractions of the plot, frequency in decades', () {
    expect(xFraction(-10, _linear), closeTo(0, 1e-9));
    expect(xFraction(0, _linear), closeTo(0.5, 1e-9));
    expect(yFraction(50, _linear), closeTo(0.5, 1e-9));
    expect(xFraction(1, _log), closeTo(0, 1e-9));
    expect(xFraction(10, _log), closeTo(0.5, 1e-9));
    expect(xFraction(100, _log), closeTo(1, 1e-9));
    expect(xFraction(0, _log), isNull);
    expect(xFraction(-3, _log), isNull);
    expect(yFraction(-40, _log), closeTo(0, 1e-9));
  });

  test('a finger reads the same mapping back', () {
    final rect = _spectra(400, 120).rect;
    final middle = xyAt(rect.center, rect, _log)!;
    expect(middle.x, closeTo(10, 1e-6));
    expect(middle.y, closeTo(-20, 1e-6));
    expect(xyAt(rect.topLeft - const Offset(2, 0), rect, _log), isNull);
    final corner = xyAt(rect.bottomLeft, rect, _linear)!;
    expect(corner.x, closeTo(-10, 1e-6));
    expect(corner.y, closeTo(0, 1e-6));
    expect(
      (xyToPixel(10, -20, rect, _log)! - rect.center).distance,
      lessThan(1e-6),
    );
    expect(xyToPixel(0, -20, rect, _log), isNull);
  });

  group('the layout', () {
    test('is built from the small type size', () {
      expect(xyMetrics(10), (line: 14.0, charWidth: 6.5, labelHeight: 12.0));
      expect(xyMetrics(12).line, 17);
      expect(xyMetrics(12).charWidth, closeTo(7.8, 1e-9));
      expect(xyMetrics(0).line, 14);
    });

    test('of a spectrum spans the row inside a gutter', () {
      final layout = _spectra(800, 200);
      expect(layout.rect, const Rect.fromLTWH(44, 20, 744, 148));
      expect(layout.endsOnly, isFalse);
      expect(layout.compact, isFalse);
      expect(layout.metaBeside, isFalse);
      final large = _spectra(800, 200, 12).rect;
      expect(large.left, greaterThan(44));
      expect(large.top, greaterThan(20));
      expect(large.height, lessThan(148));
    });

    test('of a short spectrum has only the end labels', () {
      final short = _spectra(800, 60);
      expect(short.compact, isTrue);
      expect(short.endsOnly, isTrue);
      expect(short.rect.top, 18);
      expect(short.rect.height, 60 - 18 - 16);
      const least = 14.0 + 6 + 2 * 14 + 4 + spectraPlotMinPx;
      expect(_spectra(800, least).compact, isFalse);
      expect(_spectra(800, least - 1).compact, isTrue);
      expect(_spectra(800, 48).rect.height, greaterThan(10));
    });

    test('of a particle motion is a square, its metadata beside it', () {
      final wide = _particle(1200, 300);
      expect(wide.rect, const Rect.fromLTWH(476, 20, 248, 248));
      expect(wide.metaBeside, isTrue);
      expect(wide.endsOnly, isFalse);
      final narrow = _particle(400, 300);
      expect(narrow.metaBeside, isFalse);
      expect(narrow.rect.top, 34);
      expect(narrow.rect.width, narrow.rect.height);
      expect(narrow.rect.center.dx, closeTo(200, 1e-9));
    });

    test('of a small square keeps the end ticks', () {
      final small = _particle(1200, 130);
      expect(small.rect.width, lessThan(particleTickMinPx));
      expect(small.rect.width, greaterThanOrEqualTo(particleMinSidePx));
      expect(small.endsOnly, isTrue);
      expect(small.compact, isFalse);
      final tiny = _particle(1200, 60);
      expect(tiny.compact, isTrue);
      expect(tiny.rect.width, greaterThan(0));
    });

    test('of nothing is empty', () {
      expect(_particle(0, 100).rect.width, 0);
      expect(_spectra(300, 0).rect.height, 0);
      expect(xyTicks(_log, _spectra(0, 0)).x, isEmpty);
    });
  });

  group('the tick labels', () {
    test('of a spectrum are decades with 2 and 5', () {
      final ticks = xyTicks((
        xMin: 0.1,
        xMax: 50,
        yMin: -40,
        yMax: 0,
        xLog: true,
      ), _spectra(1000, 200));
      expect(ticks.x.map((tick) => tick.label), [
        '0.1', '0.2', '0.5', '1', '2', '5', '10', '20', '50', //
      ]);
      expect(ticks.xMinor, contains(0.3));
      expect(ticks.xMinor, isNot(contains(0.5)));
      expect(ticks.y.length, inInclusiveRange(4, 7));
    });

    test('of a particle motion are the same on both axes', () {
      final ticks = xyTicks(_square, _particle(1200, 300));
      expect(ticks.x, ticks.y);
      expect(ticks.x.map((tick) => tick.value), contains(0));
      expect(
        ticks.x.firstWhere((tick) => tick.value < 0).label,
        startsWith('\u2212'),
      );
    });

    test('never cover each other, at any size', () {
      for (final kind in XyPlotKind.values) {
        final scale = kind == XyPlotKind.spectra
            ? (xMin: 1.0, xMax: 50.0, yMin: -40.0, yMax: 0.0, xLog: true)
            : _square;
        for (final width in <double>[220, 400, 640, 1280, 1920]) {
          for (final height in <double>[48, 60, 90, 130, 200, 400]) {
            final layout = XyLayout.of(kind, Size(width, height), _micro);
            final ticks = xyTicks(scale, layout);
            final boxes = [
              for (final label in xTickLabels(ticks, layout, scale, width))
                _box(label, layout, vertical: false),
              for (final label in yTickLabels(ticks, layout, scale))
                _box(label, layout, vertical: true),
            ];
            final reason = '$kind $width × $height';
            for (final (index, a) in boxes.indexed) {
              expect(a.left, greaterThanOrEqualTo(-0.5), reason: reason);
              expect(a.right, lessThanOrEqualTo(width + 0.5), reason: reason);
              expect(a.top, greaterThanOrEqualTo(-0.5), reason: reason);
              expect(a.bottom, lessThanOrEqualTo(height + 0.5), reason: reason);
              for (final b in boxes.skip(index + 1)) {
                final both = a.intersect(b);
                expect(
                  both.width > 0.5 && both.height > 0.5,
                  isFalse,
                  reason: reason,
                );
              }
            }
          }
        }
      }
    });

    test('shrink to the two outermost on a short axis', () {
      final small = _particle(1280, 130);
      final ticks = xyTicks(_square, small);
      expect(
        xTickLabels(ticks, small, _square, 1280).map((label) => label.text),
        [ticks.x.first.label, ticks.x.last.label],
      );
      expect(yTickLabels(ticks, small, _square), hasLength(2));
      final flat = _spectra(1280, 48);
      final ends = xyTicks(_log, flat);
      expect(xTickLabels(ends, flat, _log, 1280).map((label) => label.text), [
        '1',
        '100',
      ]);
      expect(yTickLabels(ends, flat, _log), hasLength(2));
    });

    test('start or end at the ends of the plot', () {
      final layout = _spectra(640, 200);
      final labels = xTickLabels(xyTicks(_log, layout), layout, _log, 640);
      expect(labels.first.anchor, TickAnchor.start);
      expect(labels.first.at.dx, closeTo(layout.rect.left, 1e-9));
      expect(labels.last.anchor, TickAnchor.end);
      expect(labels.last.at.dx, closeTo(layout.rect.right, 1e-9));
    });
  });

  test('the titles go where the layout has room', () {
    final spectra = xyTitlePlaces(_spectra(800, 200), const Size(800, 200));
    expect(spectra.header, 2);
    expect(spectra.y, const Offset(4, 2));
    expect(spectra.side, isNull);
    expect(spectra.x, const Offset(44 + 744 / 2, 20 + 148 + 3 + 14));
    final wide = _particle(1200, 300);
    final beside = xyTitlePlaces(wide, const Size(1200, 300));
    expect(beside.header, isNull);
    expect(beside.side!.width, greaterThanOrEqualTo(metaSidePx));
    expect(beside.side!.right, lessThan(wide.rect.left - 40));
    final tiny = _particle(1200, 56);
    final places = xyTitlePlaces(tiny, const Size(1200, 56));
    expect(places.xBeside, isTrue);
    expect(places.x.dx, greaterThan(tiny.rect.right));
  });

  test('a line is read between its points, in log x when asked', () {
    const points = <double>[1, -10, 10, -20, 100, -40];
    expect(polylineAt(points, 1, xLog: true), closeTo(-10, 1e-9));
    expect(polylineAt(points, math.sqrt(10), xLog: true), closeTo(-15, 1e-9));
    expect(polylineAt(points, 5.5, xLog: false), closeTo(-15, 1e-9));
    expect(polylineAt(points, 100, xLog: true), closeTo(-40, 1e-9));
    expect(polylineAt(points, 0.5, xLog: true), isNull);
    expect(polylineAt(points, 200, xLog: true), isNull);
    expect(polylineAt(const [], 1, xLog: true), isNull);
    expect(polylineAt(const [2, 7], 2, xLog: false), 7);
  });

  test('the grid has the ticks, and a motion its zero lines', () {
    final spectra = xyGridLines((
      xMin: 0.1,
      xMax: 50,
      yMin: -40,
      yMax: 0,
      xLog: true,
    ), _spectra(1000, 200));
    expect(spectra.axisX, [0, 1]);
    expect(spectra.majorX, hasLength(7));
    expect(spectra.minorX.length, greaterThan(10));
    final motion = xyGridLines(_square, _particle(1200, 300));
    expect(motion.axisX, [0, 1, 0.5]);
    expect(motion.axisY, [0, 1, 0.5]);
    expect(motion.minorX, isEmpty);
  });

  test('the first box that is inside and covers no other', () {
    const rect = Rect.fromLTWH(0, 0, 100, 50);
    const taken = [Rect.fromLTWH(10, 10, 20, 10)];
    const a = Rect.fromLTWH(15, 12, 10, 10);
    const b = Rect.fromLTWH(95, 10, 10, 10);
    const c = Rect.fromLTWH(50, 10, 10, 10);
    expect(freeBox([a, b, c], taken, rect), c);
    expect(freeBox([a, b], taken, rect), isNull);
  });

  group('the marks of a spectrum', () {
    const XyScale scale = (
      xMin: 0.1,
      xMax: 50,
      yMin: -200,
      yMax: -80,
      xLog: true,
    );
    const high = (
      name: 'NHNM',
      points: [(0.1, -130.0), (1.0, -125.0), (10.0, -92.0)],
    );
    const low = (
      name: 'NLNM',
      points: [(0.1, -185.0), (1.0, -167.0), (10.0, -168.0)],
    );
    final layout = _spectra(1000, 260);

    test('name each curve at its end, the upper above and the lower below', () {
      final marks = spectraMarks(scale, layout, references: const [low, high]);
      expect(marks.peak, isNull);
      final [lower, upper] = marks.references;
      final lowEnd = xyToPixel(10, -168, layout.rect, scale)!;
      final highEnd = xyToPixel(10, -92, layout.rect, scale)!;
      expect(lower.path, hasLength(3));
      expect(lower.label!.box.top, closeTo(lowEnd.dy + 2, 1e-9));
      expect(lower.label!.box.left, closeTo(lowEnd.dx + 4, 1e-9));
      expect(upper.label!.box.top, closeTo(highEnd.dy - 2 - 14, 1e-9));
      expect(upper.label!.text, 'NHNM');
    });

    test('end a name before the edge the curve runs to', () {
      final marks = spectraMarks(
        (xMin: 0.1, xMax: 10, yMin: -200, yMax: -80, xLog: true),
        layout,
        references: const [high],
      );
      expect(
        marks.references.single.label!.box.right,
        lessThanOrEqualTo(layout.rect.right),
      );
    });

    test('keep the peak inside and clear of the names', () {
      const text = 'Peak 9.5 Hz · −95.0 dB';
      final marks = spectraMarks(
        scale,
        layout,
        references: const [low, high],
        peak: (9.5, -95),
        peakText: text,
      );
      final label = marks.peak!.label!;
      expect(marks.peak!.at, xyToPixel(9.5, -95, layout.rect, scale));
      expect(label.text, text);
      expect(layout.rect.contains(label.box.topLeft), isTrue);
      expect(layout.rect.contains(label.box.bottomRight), isTrue);
      for (final mark in marks.references) {
        final other = mark.label?.box;
        if (other == null) continue;
        final both = other.intersect(label.box);
        expect(both.width > 0 && both.height > 0, isFalse);
      }
    });

    test('are none in an empty plot', () {
      final none = spectraMarks(
        scale,
        _spectra(0, 0),
        peak: (1, -100),
        peakText: 'Peak',
      );
      expect(none.references, isEmpty);
      expect(none.peak, isNull);
    });
  });

  group('the marks of a particle motion', () {
    final layout = _particle(1200, 300);
    final rect = layout.rect;
    const samples = <double>[-100, -200, 50, 60, 7000, -3000];

    test('are its first and last point', () {
      final marks = particleMarks(_square, layout, samples, 3);
      expect(marks.start, xyToPixel(-100, -200, rect, _square));
      expect(marks.end, xyToPixel(7000, -3000, rect, _square));
      expect(marks.backAzimuth, isNull);
      expect(particleMarks(_square, layout, samples, 1).end, isNull);
    });

    test('draw the back azimuth clockwise from north', () {
      ({Offset from, Offset to, XyLabel? label}) line(double degrees) =>
          particleMarks(
            _square,
            layout,
            samples,
            3,
            bazDeg: degrees,
            bazText: 'BAZ $degrees°',
          ).backAzimuth!;
      final north = line(0);
      expect((north.from - rect.bottomCenter).distance, lessThan(1e-6));
      expect((north.to - rect.topCenter).distance, lessThan(1e-6));
      expect(north.label!.box.top, lessThan(rect.center.dy));
      final east = line(90);
      expect((east.to - rect.centerRight).distance, lessThan(1e-6));
      expect(east.label!.box.left, greaterThan(rect.center.dx));
      final southWest = line(225);
      expect((southWest.to - rect.bottomLeft).distance, lessThan(1e-6));
      expect(rect.contains(southWest.label!.box.topLeft), isTrue);
      expect(rect.contains(southWest.label!.box.bottomRight), isTrue);
    });

    test('drop a label the square has no room for', () {
      final marks = particleMarks(
        _square,
        _particle(1200, 56),
        samples,
        3,
        bazDeg: 123,
        bazText: 'BAZ 123°',
      );
      expect(marks.backAzimuth, isNotNull);
      expect(marks.backAzimuth!.label, isNull);
    });
  });
}
