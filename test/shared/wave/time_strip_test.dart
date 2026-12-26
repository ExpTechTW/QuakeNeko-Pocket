import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/shared/wave/time_strip.dart';

const int _taipei = 8 * 3600;
const double _char = 6.5;

List<QnfrTick> _clocks(double span, double step, [double t0 = 0]) => [
  for (var k = 0; k * step <= span + 1e-9; k++)
    QnfrTick(
      t: t0 + k * step,
      major: true,
      label: formatClock(t0 + k * step, _taipei),
    ),
];

TimeStrip _strip(
  List<QnfrTick> ticks,
  double span,
  double width, {
  double left = 0,
  num offset = _taipei,
  double charWidth = _char,
}) => timeStrip(
  ticks,
  left: left,
  span: span,
  width: width,
  offsetSeconds: offset.toDouble(),
  charWidth: charWidth,
);

void _expectApart(TimeStrip strip, double width, [double charWidth = _char]) {
  final end = width - strip.zone.length * charWidth - tickGap;
  for (final (index, label) in strip.clocks.indexed) {
    expect(label.left, greaterThanOrEqualTo(-0.5));
    expect(
      label.left + label.text.length * charWidth,
      lessThanOrEqualTo(end + 0.5),
    );
    if (index == 0) continue;
    final before = strip.clocks[index - 1];
    expect(
      label.left - (before.left + before.text.length * charWidth),
      greaterThanOrEqualTo(tickGap - 1e-9),
    );
  }
}

void main() {
  test('labels stay apart, inside the plot and clear of the zone', () {
    for (final width in <double>[560, 700, 1340]) {
      for (final span in <double>[30, 60, 300, 600, 3600, 21600]) {
        // Far denser than the engine spaces them: made for another width.
        final strip = _strip(_clocks(span, span / 240), span, width);
        expect(strip.clocks.length, greaterThanOrEqualTo(2));
        expect(strip.lines, hasLength(241));
        _expectApart(strip, width);
      }
    }
  });

  test('larger text leaves room for fewer', () {
    final ticks = _clocks(600, 15);
    final compact = _strip(ticks, 600, 700);
    final large = _strip(ticks, 600, 700, charWidth: _char * 1.2);
    expect(large.clocks.length, lessThan(compact.clocks.length));
    _expectApart(large, 700, _char * 1.2);
  });

  test('a label is centred under its line, and every line is kept', () {
    final ticks = [
      ..._clocks(300, 60),
      const QnfrTick(t: 10, major: false, label: null),
      const QnfrTick(t: -5, major: true, label: 'early'),
      const QnfrTick(t: 400, major: true, label: 'late'),
    ];
    final strip = _strip(ticks, 300, 600);
    expect(strip.lines.map((line) => (line.x, line.major)), [
      (0.0, true),
      (20.0, false),
      (120.0, true),
      (240.0, true),
      (360.0, true),
      (480.0, true),
      (600.0, true),
    ]);
    expect(strip.clocks.map((label) => (label.text, label.left)), [
      ('08:00:00', 0.0),
      ('08:01:00', 120 - 4 * _char),
      ('08:02:00', 240 - 4 * _char),
      ('08:03:00', 360 - 4 * _char),
      ('08:04:00', 480 - 4 * _char),
      // 08:05:00 at the right edge would run into the zone.
    ]);
    expect(strip.zone, 'UTC+8');
    expect(_strip(ticks, 300, 600, offset: 0).zone, 'UTC');
    expect(_strip(ticks, 0, 600).lines, isEmpty);
    expect(_strip(ticks, 300, 0).clocks, isEmpty);
  });

  test('the date stands under the first tick and at local midnight', () {
    // 23:58 to 00:04 Taipei time.
    final t0 = DateTime.utc(2026, 11, 7, 15, 58).millisecondsSinceEpoch / 1000;
    final ticks = _clocks(360, 60, t0);
    expect(
      _strip(
        ticks,
        360,
        720,
        left: t0,
      ).dates.map((date) => (date.text, date.x)),
      [('2026-11-07', 0.0), ('2026-11-08', 240.0)],
    );
    expect(
      _strip(
        ticks,
        360,
        720,
        left: t0,
        offset: 0,
      ).dates.map((date) => date.text),
      ['2026-11-07'],
    );
    // Steps of a day carry their dates in the labels already.
    final days = [
      QnfrTick(t: t0 + 2 * 3600, major: true, label: '11-08'),
      QnfrTick(t: t0 + 26 * 3600, major: true, label: '11-09'),
    ];
    expect(_strip(days, 30 * 3600, 720, left: t0).dates, isEmpty);
  });
}
