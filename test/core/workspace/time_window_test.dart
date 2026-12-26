import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';

void main() {
  test('a span reads in seconds, minutes or hours, rounded when close', () {
    String text(double span) {
      final (figure, unit) = spanFigure(span);
      return '$figure ${unit.name}';
    }

    final cases = {
      5.0: '5 seconds',
      5.2: '5.2 seconds',
      5.02: '5 seconds',
      56.0: '56 seconds',
      57.0: '1 minutes',
      60.0: '1 minutes',
      90.0: '1.5 minutes',
      120.0: '2 minutes',
      150.0: '2.5 minutes',
      300.0: '5 minutes',
      600.0: '10 minutes',
      3000.0: '50 minutes',
      3420.0: '1 hours',
      3600.0: '1 hours',
      5400.0: '1.5 hours',
      7200.0: '2 hours',
    };
    for (final MapEntry(key: span, value: expected) in cases.entries) {
      expect(text(span), expected);
    }
    expect(text(double.nan), '0 seconds');
  });

  test('a preset is found within half a percent', () {
    expect(spanPresetIndex(120), 3);
    expect(spanPresetIndex(120.4), 3);
    expect(spanPresetIndex(121), isNull);
    expect(spanPresetIndex(21600), 9);
    expect(spanPresetIndex(0), isNull);
    expect(spanPresetIndex(double.nan), isNull);
  });

  test('a box needs half a second and four pixels', () {
    ({double t0, double t1})? box(double t0, double t1, double x0, double x1) =>
        boxZoomRange(startTime: t0, endTime: t1, startX: x0, endX: x1);
    expect(box(20, 10, 200, 100), (t0: 10, t1: 20));
    expect(box(10, 10.4, 100, 200), isNull);
    expect(box(10, 20, 100, 103), isNull);
    expect(box(10, double.nan, 100, 200), isNull);
    expect(box(10, 10.5, 100, 104), (t0: 10, t1: 10.5));
  });

  test('windows are the shape the engine reads', () {
    expect(const LiveWindow(300).toJson(), {'kind': 'live', 'span_s': 300.0});
    expect(const FixedWindow(1, 2).toJson(), {
      'kind': 'fixed',
      't0': 1.0,
      't1': 2.0,
    });
    expect(clampSpan(double.nan), defaultLiveSpanS);
    expect(clampSpan(0.1), minSpanS);
    expect(clampSpan(1e9), maxSpanS);
  });
}
