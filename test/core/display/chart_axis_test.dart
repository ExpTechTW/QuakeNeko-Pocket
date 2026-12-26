import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/chart_axis.dart';

const double taipei = 8 * 3600;
const double char = 10 * monoCharEm;

/// 2026-12-19 12:00:00 in Taipei.
final double noon = DateTime.utc(2026, 12, 19, 4).millisecondsSinceEpoch / 1000;

/// 2026-12-20 00:00:00 in Taipei.
final double midnight =
    DateTime.utc(2026, 12, 19, 16).millisecondsSinceEpoch / 1000;

List<String> labels(List<Tick> ticks) => [for (final t in ticks) t.label];

List<double> values(List<Tick> ticks) => [for (final t in ticks) t.value];

void main() {
  group('linear ticks', () {
    test('fits 2 to 7 ticks to the axis length', () {
      expect(maxTicksFor(1000, 10), 7);
      expect(maxTicksFor(100, 25), 5);
      expect(maxTicksFor(30, 25), 2);
      expect(maxTicksFor(0, 25), 2);
      expect(maxTicksFor(100, 0), 2);
    });

    test('steps by 1, 2 or 5 × 10ⁿ with one decimal count per axis', () {
      final ten = linearTicks(0, 10);
      expect(ten.step, 2);
      expect(ten.ticks, [
        for (final v in [0, 2, 4, 6, 8, 10]) (value: v.toDouble(), label: '$v'),
      ]);
      final small = linearTicks(0, 0.0123);
      expect(small.step, 0.002);
      expect(labels(small.ticks), [
        '0.000', '0.002', '0.004', '0.006', '0.008', '0.010', '0.012', //
      ]);
      // Clean values: 3 × 0.1 is 0.3.
      expect(values(linearTicks(0, 0.6).ticks), [
        0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, //
      ]);
      expect(labels(linearTicks(1.6, 7.8).ticks), [
        '2', '3', '4', '5', '6', '7', //
      ]);
      expect(labels(linearTicks(0, 250, maxTicks: 6).ticks), [
        '0', '50', '100', '150', '200', '250', //
      ]);
    });

    test('labels a symmetric strip with a true minus and no −0', () {
      expect(linearTicks(-12, 12, maxTicks: 3).ticks, [
        (value: -10.0, label: '\u221210'),
        (value: 0.0, label: '0'),
        (value: 10.0, label: '10'),
      ]);
      expect(labels(linearTicks(-0.25, 0.25, maxTicks: 3).ticks), [
        '\u22120.2', '0.0', '0.2', //
      ]);
      expect(formatTick(-0.0001, 1), '0.0');
      expect(formatTick(-2.5, 1), '\u22122.5');
      expect(formatTick(3, 0), '3');
    });

    test('keeps a whole-number axis whole with a minimum step', () {
      expect(values(linearTicks(0, 4, minStep: 1).ticks), [0, 1, 2, 3, 4]);
      expect(values(linearTicks(0, 7, maxTicks: 4, minStep: 1).ticks), [
        0, 2, 4, 6, //
      ]);
    });

    test('reads the decimals off the step', () {
      expect([1.0, 2.0, 5.0, 20.0, 0.5, 0.2, 0.05, 0.001].map(stepDecimals), [
        0,
        0,
        0,
        0,
        1,
        1,
        2,
        3,
      ]);
      expect(stepDecimals(0), 0);
    });

    test('never gives more ticks than asked, nor fewer than two in room', () {
      for (final span in [0.00037, 0.0123, 0.7, 3, 13, 99, 1234, 98765]) {
        for (final lo in [0.0, -span / 2, span * 3.0]) {
          for (final max in [3, 5, 7]) {
            final reason = '$lo $span $max';
            final (:step, :ticks) = linearTicks(lo, lo + span, maxTicks: max);
            expect(
              ticks.length,
              inInclusiveRange(max >= 5 ? 2 : 1, max),
              reason: reason,
            );
            final exponent = (math.log(step) / math.ln10 + 1e-9).floor();
            expect(
              step / math.pow(10, exponent),
              anyOf(closeTo(1, 1e-3), closeTo(2, 1e-3), closeTo(5, 1e-3)),
              reason: reason,
            );
            for (final tick in ticks) {
              expect(tick.value, inInclusiveRange(lo - 1e-9, lo + span + 1e-9));
              final k = tick.value / step;
              expect((k - k.round()).abs(), lessThan(1e-6));
            }
            // One decimal count for the whole axis.
            expect({
              for (final t in ticks)
                t.label.contains('.') ? t.label.split('.')[1].length : 0,
            }, hasLength(1));
          }
        }
      }
    });

    test('gives nothing for an empty or broken range', () {
      expect(linearTicks(5, 5).ticks, isEmpty);
      expect(linearTicks(5, 1).ticks, isEmpty);
      expect(linearTicks(double.nan, 1).ticks, isEmpty);
    });
  });

  group('log ticks', () {
    test('writes 0.01 to 1000 out and powers of ten outside', () {
      const written = [
        '0.01', '0.02', '0.05', '0.1', '0.2', '0.5', '1', '2', '5', '10', //
        '20', '50', '100', '1000',
      ];
      expect(written.map((text) => formatLogTick(double.parse(text))), written);
      expect(formatLogTick(0.001), '10\u207b\u00b3');
      expect(formatLogTick(1e-4), '10\u207b\u2074');
      expect(formatLogTick(2e-4), '2\u00d710\u207b\u2074');
      expect(formatLogTick(5000), '5\u00d710\u00b3');
      expect(formatLogTick(1e6), '10\u2076');
      expect(formatLogTick(0), '\u2014');
      expect(powerOfTen(-12), '10\u207b\u00b9\u00b2');
    });

    test('never mixes 1e-3 notation with decimals', () {
      for (var e = -9; e <= 9; e++) {
        for (final m in [1, 2, 5]) {
          expect(
            formatLogTick(m * math.pow(10.0, e).toDouble()),
            isNot(contains('e')),
          );
        }
      }
    });

    test('adds 2 and 5 when a decade has room for them', () {
      final wide = logTicks(0.1, 40, 400, 30);
      expect(labels(wide.major), [
        '0.1', '0.2', '0.5', '1', '2', '5', '10', '20', //
      ]);
      expect(wide.minor, [
        0.3, 0.4, 0.6, 0.7, 0.8, 0.9, 3, 4, 6, 7, 8, 9, 30, 40, //
      ]);
      final narrow = logTicks(0.1, 40, 100, 30);
      expect(values(narrow.major), [0.1, 1, 10]);
      expect(narrow.minor, containsAll(<double>[0.2, 40]));
    });

    test('labels many decades one by one, in powers outside the range', () {
      expect(labels(logTicks(1e-5, 10, 140, 14).major), [
        '10\u207b\u2075', '10\u207b\u2074', '10\u207b\u00b3', //
        '0.01', '0.1', '1', '10',
      ]);
    });

    test('falls back to 2 and 5, then every multiple, under a decade', () {
      expect(values(logTicks(1.6, 7.8, 40, 30).major), [2, 5]);
      expect(values(logTicks(2.1, 4.5, 300, 30).major), [3, 4]);
      expect(logTicks(2.1, 2.9, 300, 30).major, isEmpty);
    });

    test('keeps minor ticks apart from the labelled ones', () {
      final ticks = logTicks(0.05, 20, 300, 24);
      final major = values(ticks.major);
      expect(ticks.minor.any(major.contains), isFalse);
      expect([...major]..sort(), major);
      expect(logTicks(0, 10, 100, 10).major, isEmpty);
      expect(logTicks(0, 10, 100, 10).minor, isEmpty);
    });
  });

  group('time ticks', () {
    test('steps are round and divide a day', () {
      expect((timeStepsS.first, timeStepsS.last), (0.1, 43200));
      expect(timeStepsS, hasLength(20));
      for (final step in timeStepsS) {
        final perDay = 86400 / step;
        expect((perDay - perDay.round()).abs(), lessThan(1e-9));
      }
      expect(clockChars(0.5), 10);
      expect(clockChars(1), 8);
    });

    test('labels HH:MM:SS in the zone, a decimal only below 1 s', () {
      expect(clockLabel(noon, taipei, 1), '12:00:00');
      expect(clockLabel(noon, 0, 10), '04:00:00');
      expect(clockLabel(noon + 0.2, taipei, 0.2), '12:00:00.2');
      expect(clockLabel(noon + 0.2, taipei, 1), '12:00:00');
      expect(clockLabel(midnight - 0.04, taipei, 0.1), '00:00:00.0');
      expect(dateLabel(noon, taipei), '2026-12-19');
      expect(dateLabel(midnight, taipei), '2026-12-20');
      expect(dateLabel(midnight, 0), '2026-12-19');
    });

    test('picks the smallest round step whose labels fit', () {
      // 60 s over 600 px: 10 px/s, a label needs 8 × 6.5 + 8 = 60 px.
      expect(timeStep(60, 600, char), 10);
      // 2 s over 600 px: 300 px/s, a fractional label needs 73 px.
      expect(timeStep(2, 600, char), 0.5);
      expect(timeStep(86400, 800, char), 7200);
      expect(timeStep(10 * 86400, 100, char), 43200);
      expect(timeStep(0, 100, char), 43200);
    });

    test('puts the date on the first tick only and the zone at the end', () {
      final axis = timeTicks(
        noon + 3,
        noon + 63,
        length: 600,
        offsetSeconds: taipei,
        charWidth: char,
      );
      expect(axis.step, 10);
      expect(axis.zone, 'UTC+8');
      expect(axis.ticks.map((t) => t.label), [
        '12:00:10', '12:00:20', '12:00:30', //
        '12:00:40', '12:00:50', '12:01:00',
      ]);
      expect(axis.ticks.map((t) => t.date), [
        '2026-12-19', null, null, null, null, null, //
      ]);
      expect(axis.ticks.first.epoch, noon + 10);
    });

    test("follows the app's zone: it shifts the labels, not the ticks", () {
      TimeTicks at(double offset) => timeTicks(
        noon + 3,
        noon + 63,
        length: 600,
        offsetSeconds: offset,
        charWidth: char,
      );
      expect(at(0).zone, 'UTC');
      expect(
        at(0).ticks.map((t) => t.epoch),
        at(taipei).ticks.map((t) => t.epoch),
      );
      expect(at(0).ticks.first.date, '2026-12-19');
      expect(at(0).ticks.first.label, '04:00:10');
    });

    test('dates the tick where the axis crosses midnight', () {
      Iterable<TimeTick> dated(double offset) => timeTicks(
        midnight - 30,
        midnight + 40,
        length: 700,
        offsetSeconds: offset,
        charWidth: char,
      ).ticks.where((t) => t.date != null);
      expect(dated(taipei).map((t) => (t.label, t.date)), [
        ('23:59:30', '2026-12-19'),
        ('00:00:00', '2026-12-20'),
      ]);
      // In UTC the same span is mid-afternoon: one date.
      expect(dated(0), hasLength(1));
    });

    test('gives fractional labels on a sub-second step', () {
      final axis = timeTicks(
        noon,
        noon + 2,
        length: 600,
        offsetSeconds: taipei,
        charWidth: char,
      );
      expect(axis.step, 0.5);
      expect(axis.ticks.map((t) => t.label), [
        '12:00:00.0', '12:00:00.5', '12:00:01.0', '12:00:01.5', //
        '12:00:02.0',
      ]);
    });

    test('gives no ticks for an empty span', () {
      final axis = timeTicks(
        noon,
        noon,
        length: 600,
        offsetSeconds: 0,
        charWidth: char,
      );
      expect(axis.ticks, isEmpty);
    });
  });

  group('label placement', () {
    test('drops a tick label that would land on the previous one', () {
      List<({double x, String text})> clocks(double spacing) => [
        for (var i = 0; i < 3; i++) (x: i * spacing, text: '03:43:0$i'),
      ];
      expect(keptTickLabels(clocks(60)), [true, true, true]);
      expect(keptTickLabels(clocks(30)), [true, false, true]);
      expect(keptTickLabels([(x: 0, text: '')]), [false]);
    });

    test('drops a horizontal label on the one kept before it', () {
      final kept = placeHorizontal(
        [
          for (final x in [0.0, 40.0, 80.0, 120.0, 160.0])
            (x: x, text: '12:00:00'),
        ],
        left: 0,
        right: 400,
        charWidth: char,
      );
      // 52 px labels with an 8 px gap: the first starts at its tick.
      expect(kept.map((k) => (k.x, k.left)), [(0, 0), (120, 120 - 26)]);
    });

    test('ends a label at its tick on the right edge, or drops it', () {
      final kept = placeHorizontal(
        [(x: 10, text: '1'), (x: 200, text: '1000')],
        left: 0,
        right: 200,
        charWidth: 6,
      );
      expect(kept.map((k) => (k.x, k.left)), [(10, 7), (200, 176)]);
      expect(
        placeHorizontal(
          [(x: 50, text: 'a very long label')],
          left: 0,
          right: 60,
          charWidth: 6,
        ),
        isEmpty,
      );
      expect(
        placeHorizontal([(x: 50, text: '')], left: 0, right: 600, charWidth: 6),
        isEmpty,
      );
    });

    test('keeps clear of a reserved right end, where the zone stands', () {
      final kept = placeHorizontal(
        [(x: 100, text: '12:00:10'), (x: 290, text: '12:00:20')],
        left: 0,
        right: 300 - 5 * char - tickGap,
        charWidth: char,
      );
      expect(kept.map((k) => k.text), ['12:00:10']);
    });

    test('stacks vertical labels top down, inside the plot', () {
      List<PlacedY> place(List<double> ys) => placeVertical(
        [for (final y in ys) (y: y, text: y.toStringAsFixed(0))],
        top: 0,
        bottom: 100,
        height: 12,
      );
      final kept = place([100, 75, 50, 25, 0]);
      expect(kept.map((k) => k.text), ['0', '25', '50', '75', '100']);
      expect((kept.first.center, kept.last.center), (6, 94));
      expect(place([0, 5, 10, 30]).map((k) => k.text), ['0', '30']);
      expect(place([-20]), isEmpty);
    });

    test('keeps the labels that matter first on a crowded axis', () {
      List<PlacedY> place(List<double> ys) => placeVerticalRanked(
        [for (final y in ys) (y: y, text: y.toStringAsFixed(0))],
        top: 0,
        bottom: 100,
        height: 12,
      );
      final ranked = place([10, 30, 0, 5]);
      expect(ranked.map((k) => k.text), ['10', '30']);
      // Whatever is kept passes the plain filter unchanged.
      expect(
        placeVertical(
          [for (final k in ranked) (y: k.y, text: k.text)],
          top: 0,
          bottom: 100,
          height: 12,
        ),
        ranked,
      );
      expect(place([]), isEmpty);
    });
  });
}
