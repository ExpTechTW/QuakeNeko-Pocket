/// The tick rules every chart shares: round linear steps, log decades, round
/// clock steps, and which of the labels fit. Port of the desktop's
/// `chartAxis.ts`, and of `keptTickLabels` that it places labels with.
///
/// Nothing here draws. A chart passes its axis length and the width of one
/// label character in logical pixels, so a painter and a test read the same
/// ticks.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/shared/ui/time_parse.dart';

/// The advance of one monospaced digit in em, rounded up: Menlo advances 0.60
/// and SF Mono 0.62, and a label measured narrower than its glyphs touches the
/// next one.
const double monoCharEm = 0.65;

/// Clear space between two tick labels.
const double tickGap = 8;

/// A tick of a value axis.
typedef Tick = ({double value, String label});

/// The minus sign of a tick label, as wide as a digit in a monospaced font.
const String _minus = '\u2212';

/// [value] to 12 significant digits, so that 3 × 0.1 is 0.3.
double _clean(double value) => double.parse(value.toStringAsPrecision(12));

double _log10(double value) => math.log(value) / math.ln10;

/// How many ticks fit along [length] with [spacing] between them: 2 to 7.
int maxTicksFor(double length, double spacing) =>
    length > 0 && spacing > 0 ? (length ~/ spacing + 1).clamp(2, 7) : 2;

/// The decimals a step of 1, 2 or 5 × 10ⁿ needs: one count for the whole axis.
int stepDecimals(double step) =>
    step > 0 && step.isFinite ? math.max(0, -(_log10(step) + 1e-9).floor()) : 0;

/// [value] with [decimals] decimals, a true minus sign, and never `−0`.
String formatTick(double value, int decimals) {
  final text = value.toStringAsFixed(decimals.clamp(0, 20));
  if (!text.startsWith('-')) return text;
  final digits = text.substring(1);
  return double.parse(digits) == 0 ? digits : '$_minus$digits';
}

/// Ticks over [lo]–[hi]: the smallest step of 1, 2 or 5 × 10ⁿ, at least
/// [minStep], that gives no more than [maxTicks] of them.
({double step, List<Tick> ticks}) linearTicks(
  double lo,
  double hi, {
  int maxTicks = 7,
  double minStep = 0,
}) {
  if (!lo.isFinite || !hi.isFinite || !(hi > lo)) {
    return (step: 0, ticks: const []);
  }
  final most = math.max(2, maxTicks);
  final start = _log10((hi - lo) / most).floor() - 1;
  for (var exponent = start; exponent < start + 40; exponent++) {
    for (final mantissa in const [1, 2, 5]) {
      final step = _clean(mantissa * math.pow(10.0, exponent).toDouble());
      if (step < minStep) continue;
      final first = (lo / step - 1e-9).ceil();
      final last = (hi / step + 1e-9).floor();
      if (last - first + 1 > most) continue;
      final decimals = stepDecimals(step);
      return (
        step: step,
        ticks: [
          for (var k = first; k <= last; k++)
            (
              value: _clean(k * step),
              label: formatTick(_clean(k * step), decimals),
            ),
        ],
      );
    }
  }
  return (step: 0, ticks: const []);
}

const Map<String, String> _superscript = {
  '-': '\u207b',
  '0': '\u2070',
  '1': '\u00b9',
  '2': '\u00b2',
  '3': '\u00b3',
  '4': '\u2074',
  '5': '\u2075',
  '6': '\u2076',
  '7': '\u2077',
  '8': '\u2078',
  '9': '\u2079',
};

/// `10⁻⁴`, `10³`.
String powerOfTen(int exponent) =>
    '10${[for (final c in '$exponent'.split('')) _superscript[c]].join()}';

/// A label of a log axis: written out from 0.01 to 1000 (`0.05`, `2`), a
/// power of ten outside that (`10⁻⁴`, `2×10⁻⁴`).
String formatLogTick(double value) {
  if (!(value > 0) || !value.isFinite) return '\u2014';
  if (value >= 0.01 * (1 - 1e-9) && value <= 1000 * (1 + 1e-9)) {
    return _plain(double.parse(value.toStringAsPrecision(3)));
  }
  var exponent = (_log10(value) + 1e-9).floor();
  var mantissa = double.parse(
    (value / math.pow(10.0, exponent)).toStringAsPrecision(2),
  );
  if (mantissa >= 10) {
    mantissa /= 10;
    exponent += 1;
  }
  final power = powerOfTen(exponent);
  return mantissa == 1 ? power : '${_plain(mantissa)}\u00d7$power';
}

/// `2` and `0.05`, where Dart writes `2.0`.
String _plain(double value) =>
    value == value.roundToDouble() ? value.toStringAsFixed(0) : '$value';

/// The ticks of a log axis: [major] have labels, [minor] only grid lines.
typedef LogTicks = ({List<Tick> major, List<double> minor});

/// Ticks over [lo]–[hi] along [length].
///
/// One per decade, with 2 and 5 where even the tightest gap between them holds
/// a label of [labelExtent] (its width on an x axis, its height on a y axis,
/// gap included). An axis that spans less than two of those gets 2 and 5, and
/// failing that every multiple. The rest are minor. [placeHorizontal] and
/// [placeVertical] drop the labels that still overlap.
LogTicks logTicks(double lo, double hi, double length, double labelExtent) {
  if (!(lo > 0) || !(hi > lo) || !hi.isFinite) {
    return (major: const [], minor: const []);
  }
  final low = (_log10(lo) + 1e-9).floor();
  final high = (_log10(hi) - 1e-9).ceil();
  List<double> multiples(List<int> mantissas) {
    final out = <double>[];
    for (var e = low; e <= high && out.length < 2000; e++) {
      for (final m in mantissas) {
        final v = _clean(m * math.pow(10.0, e).toDouble());
        if (v >= lo * (1 - 1e-9) && v <= hi * (1 + 1e-9)) out.add(v);
      }
    }
    return out;
  }

  final all = multiples(const [1, 2, 3, 4, 5, 6, 7, 8, 9]);
  final perDecade = length / (_log10(hi) - _log10(lo));
  var values = multiples(
    perDecade * _log10(2) >= labelExtent ? const [1, 2, 5] : const [1],
  );
  if (values.length < 2) values = multiples(const [1, 2, 5]);
  if (values.length < 2) values = all;
  final major = values.toSet();
  return (
    major: [for (final v in values) (value: v, label: formatLogTick(v))],
    minor: [
      for (final v in all)
        if (!major.contains(v)) v,
    ],
  );
}

/// The clock steps in seconds, 0.1 s to 12 h. Each divides a day, so ticks
/// fall on the same times every day in any zone.
const List<double> timeStepsS = [
  0.1, 0.2, 0.5, 1, 2, 5, 10, 15, 30, 60, 120, 300, 600, 900, 1800, 3600, //
  7200, 10800, 21600, 43200,
];

/// A tick of a time axis.
///
/// `date` is `YYYY-MM-DD` on the first tick and where the axis crosses
/// midnight, else null. A chart writes it on a row of its own under the clock
/// labels, so a dated tick is no wider than the others.
typedef TimeTick = ({double epoch, String label, String? date});

/// The ticks of a time axis, and the `zone` (`UTC+8`) written once at its end.
typedef TimeTicks = ({double step, List<TimeTick> ticks, String zone});

/// Characters of a clock label at [step]: `HH:MM:SS`, and `.s` below 1 s.
int clockChars(double step) => step < 1 ? 10 : 8;

/// `HH:MM:SS` of [epoch] in the zone [offsetSeconds] east of UTC, with a
/// decimal when [step] is below a second.
String clockLabel(double epoch, double offsetSeconds, double step) {
  final tenths = step < 1;
  final scale = tenths ? 10 : 1;
  final ticks = ((epoch + offsetSeconds) * scale).round() % (86400 * scale);
  final seconds = ticks ~/ scale;
  final clock =
      '${_pad(seconds ~/ 3600)}:${_pad(seconds ~/ 60 % 60)}:'
      '${_pad(seconds % 60)}';
  return tenths ? '$clock.${ticks % scale}' : clock;
}

String _pad(int value) => '$value'.padLeft(2, '0');

/// Days since 1970-01-01 in the zone.
int _localDay(double epoch, double offsetSeconds) =>
    ((epoch + offsetSeconds + 1e-6) / 86400).floor();

/// `YYYY-MM-DD` of [epoch] in the zone [offsetSeconds] east of UTC.
String dateLabel(double epoch, double offsetSeconds) =>
    epochToDateTimeParts(_localDay(epoch, offsetSeconds) * 86400.0, 0)?.date ??
    '';

/// The smallest clock step whose labels fit between two ticks along [length]
/// showing [spanS] seconds; the largest one when none does.
double timeStep(
  double spanS,
  double length,
  double charWidth, [
  double gap = tickGap,
]) {
  if (!(spanS > 0) || !(length > 0)) return timeStepsS.last;
  final perSecond = length / spanS;
  return timeStepsS.firstWhere(
    (step) => step * perSecond >= clockChars(step) * charWidth + gap,
    orElse: () => timeStepsS.last,
  );
}

/// Clock ticks over [t0]–[t1] (epoch seconds) along [length], on round steps
/// of the display zone [offsetSeconds] east of UTC.
TimeTicks timeTicks(
  double t0,
  double t1, {
  required double length,
  required double offsetSeconds,
  required double charWidth,
  double gap = tickGap,
}) {
  final zone = zoneLabel(offsetSeconds);
  if (!t0.isFinite || !t1.isFinite || !(t1 > t0)) {
    return (step: 0, ticks: const [], zone: zone);
  }
  final step = timeStep(t1 - t0, length, charWidth, gap);
  final first = ((t0 + offsetSeconds) / step - 1e-6).ceil();
  final last = ((t1 + offsetSeconds) / step + 1e-6).floor();
  final ticks = <TimeTick>[];
  int? previousDay;
  for (var k = first; k <= last && ticks.length < 1000; k++) {
    final epoch = _clean(k * step - offsetSeconds);
    final day = _localDay(epoch, offsetSeconds);
    ticks.add((
      epoch: epoch,
      label: clockLabel(epoch, offsetSeconds, step),
      date: day == previousDay ? null : dateLabel(epoch, offsetSeconds),
    ));
    previousDay = day;
  }
  return (step: step, ticks: ticks, zone: zone);
}

/// Which of [ticks], from left to right, are drawn: one that would land on the
/// label kept before it, or that has no text, is dropped. `x` is a label's left
/// edge.
List<bool> keptTickLabels(
  Iterable<({double x, String text})> ticks, {
  double charWidth = 5.8,
  double gap = 2,
}) {
  var right = double.negativeInfinity;
  final keep = <bool>[];
  for (final (:x, :text) in ticks) {
    final fits = text.isNotEmpty && x >= right + gap;
    if (fits) right = x + text.length * charWidth;
    keep.add(fits);
  }
  return keep;
}

/// A label kept on a horizontal axis: its tick's `x` and its own left edge.
typedef PlacedX = ({String text, double x, double left});

/// The labels of a horizontal axis that are drawn, and where.
///
/// Each is centred on its tick, or starts or ends at it where centring would
/// cross [left] or [right]. One that fits neither way, or lands on the label
/// before it, is dropped. [items] run from left to right.
List<PlacedX> placeHorizontal(
  Iterable<({double x, String text})> items, {
  required double left,
  required double right,
  required double charWidth,
  double gap = tickGap,
}) {
  final placed = <PlacedX>[];
  final edges = <({double x, String text})>[];
  for (final (:x, :text) in items) {
    final width = text.length * charWidth;
    var edge = x - width / 2;
    if (edge < left) edge = x;
    if (edge + width > right) edge = x - width;
    final fits =
        x.isFinite && edge >= left - 0.5 && edge + width <= right + 0.5;
    placed.add((text: text, x: x, left: edge));
    edges.add((x: edge, text: fits ? text : ''));
  }
  return _kept(placed, keptTickLabels(edges, charWidth: charWidth, gap: gap));
}

/// A label kept on a vertical axis: its tick's `y` and its own centre.
typedef PlacedY = ({String text, double y, double center});

/// The labels of a vertical axis that are drawn, and where, from the top down.
///
/// Each is centred on its tick, moved by up to half its [height] to stay
/// between [top] and [bottom]. One further out, or that lands on the label
/// above it, is dropped.
List<PlacedY> placeVertical(
  Iterable<({double y, String text})> items, {
  required double top,
  required double bottom,
  required double height,
  double gap = 2,
}) {
  final placed = <PlacedY>[
    for (final (:y, :text) in items)
      (
        text: text,
        y: y,
        center: math.min(bottom - height / 2, math.max(top + height / 2, y)),
      ),
  ]..sort((a, b) => a.center.compareTo(b.center));
  final keep = keptTickLabels(
    [
      for (final (:text, :y, :center) in placed)
        (
          x: center - height / 2,
          // One cell as high as a label: the filter runs down the axis here.
          text:
              text.isNotEmpty &&
                  y.isFinite &&
                  (center - y).abs() <= height / 2 + 0.5
              ? '|'
              : '',
        ),
    ],
    charWidth: height,
    gap: gap,
  );
  return _kept(placed, keep);
}

/// [placeVertical] for labels of unequal worth, the most important first.
///
/// Each is kept when it and every one kept before it still all fit, so a
/// crowded axis keeps the labels that matter and not the topmost ones.
List<PlacedY> placeVerticalRanked(
  Iterable<({double y, String text})> items, {
  required double top,
  required double bottom,
  required double height,
  double gap = 2,
}) {
  List<PlacedY> place(List<({double y, String text})> labels) =>
      placeVertical(labels, top: top, bottom: bottom, height: height, gap: gap);
  var kept = <({double y, String text})>[];
  for (final item in items) {
    final trial = [...kept, item];
    if (place(trial).length == trial.length) kept = trial;
  }
  return place(kept);
}

List<T> _kept<T>(List<T> items, List<bool> keep) => [
  for (final (index, item) in items.indexed)
    if (keep[index]) item,
];
