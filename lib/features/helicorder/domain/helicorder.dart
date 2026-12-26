/// What the helicorder shows and where: its channel, its span, and the maths
/// between a time and a place on its lines. Port of the desktop's
/// `helicorder.ts`.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';

/// Room between the tops of two line labels, for text [labelHeight] high.
const double _labelGap = 4;

/// Seconds a mark covers before the tapped time, and after it.
const double markBeforeS = 60;

/// See [markBeforeS].
const double markAfterS = 240;

/// Lines on one page at most, what the engine takes.
const int maxLines = 288;

/// A marked stretch of time.
typedef HeliMark = ({double t0, double t1});

/// The mark of a tapped time.
HeliMark markOf(double t) => (t0: t - markBeforeS, t1: t + markAfterS);

/// The tapped time of a mark.
double markTime(HeliMark mark) => mark.t0 + markBeforeS;

/// The smallest step whose labels do not touch. The first line always has one.
int labelStep(double lineHeight, double labelHeight) {
  if (!(lineHeight > 0)) return maxLines;
  return math.max(1, ((labelHeight + _labelGap) / lineHeight).ceil());
}

/// Which of [labels] are written when only every [step]th has room.
///
/// A label with a date starts a day (or the page), and is written wherever it
/// falls: the labels around it give way. A phone's page has room for one label
/// in three or more, and would otherwise pass midnight without a word.
List<int> writtenLabels(List<String> labels, int step) {
  final dated = <int>[];
  // From the end: where the page starts just before midnight, the day most of
  // it belongs to is the one to name.
  for (var i = labels.length - 1; i >= 0; i--) {
    if (labels[i].contains(' ') && (dated.isEmpty || dated.last - i >= step)) {
      dated.add(i);
    }
  }
  return [
    for (final (index, label) in labels.indexed)
      if (dated.contains(index) ||
          label.isNotEmpty &&
              !label.contains(' ') &&
              index % step == 0 &&
              dated.every((other) => (other - index).abs() >= step))
        index,
  ];
}

/// The time a [fraction] of the way along the line that starts at [lineStart].
double lineTime(double lineStart, double fraction, double lineS) =>
    lineStart + fraction.clamp(0.0, 1.0) * lineS;

/// The time at [fx], [fy] (0 to 1 of the plot), or null without lines.
///
/// Lines share the height evenly; above or below the plot is the first or the
/// last line.
double? pointerTime(List<double> lines, double lineS, double fx, double fy) {
  if (lines.isEmpty || !(lineS > 0) || !fx.isFinite || !fy.isFinite) {
    return null;
  }
  final line = (fy * lines.length).floor().clamp(0, lines.length - 1);
  return lineTime(lines[line], fx, lineS);
}

/// How far the now line is along its line [elapsedS] after the frame said
/// [offsetS], kept inside the line.
double nowOffset(double offsetS, double elapsedS, double lineS) =>
    lineS > 0 ? (offsetS + elapsedS).clamp(0.0, lineS) : 0;

/// Lines on a page of [spanHours], at most [maxLines].
int lineCount(num spanHours, num lineMinutes) {
  final count = spanHours * 60 / lineMinutes;
  if (!count.isFinite || count <= 0) return 1;
  return math.min(maxLines, count.round());
}

/// Seconds a page shows: its (capped) lines times their length.
double heliSpanSeconds(int spanHours, int lineSeconds) => lineSeconds > 0
    ? (lineCount(spanHours, lineSeconds / 60) * lineSeconds).toDouble()
    : 0;

/// The page's end after a scroll by a quarter of [spanS]: -1 back, 1 forward.
///
/// Null follows now. Scrolling from there starts at [now], and reaching it
/// follows again, also when the clock has moved on by less than half a step
/// meanwhile. Without a clock nothing moves.
double? scrollEnd(double? end, double now, double spanS, int direction) {
  final base = end ?? now;
  if (!base.isFinite || !(spanS > 0)) return end;
  final step = spanS / 4;
  final next = base + direction * step;
  return now.isFinite && next >= now - step / 2 ? null : next;
}

/// One line's share of a time band, as fractions of the line.
typedef BandSegment = ({int line, double x0, double x1});

/// Where `[t0, t1]` falls: one segment on every line it touches.
List<BandSegment> bandSegments(
  List<double> lines,
  double lineS,
  double t0,
  double t1,
) {
  if (!(lineS > 0) || !t0.isFinite || !t1.isFinite || !(t1 > t0)) {
    return const [];
  }
  return [
    for (final (line, start) in lines.indexed)
      if ((math.max(t0, start), math.min(t1, start + lineS))
          case (final a, final b) when b > a)
        (line: line, x0: (a - start) / lineS, x1: (b - start) / lineS),
  ];
}

/// The line that holds [t] and the place on it (0 to 1), or null off the page.
({int line, double x})? markAt(List<double> lines, double lineS, double? t) {
  if (t == null || !t.isFinite || !(lineS > 0)) return null;
  for (final (line, start) in lines.indexed) {
    if (t >= start && t < start + lineS) {
      return (line: line, x: (t - start) / lineS);
    }
  }
  return null;
}

/// `NET.STA LOC CHA`, without the location when it is empty: `TW.NACB BHZ`.
String channelText(String key) {
  final nslc = Nslc.tryParse(key);
  if (nslc == null) return key;
  return nslc.loc.isEmpty
      ? '${nslc.station} ${nslc.cha}'
      : '${nslc.station} ${nslc.loc} ${nslc.cha}';
}

/// The first vertical channel, or the first channel when there is none.
String? defaultChannel(Iterable<Station> stations) {
  String? first;
  for (final station in stations) {
    for (final nslc in station.nslcs) {
      if (nslc.cha.toUpperCase().endsWith('Z')) return nslc.key;
      first ??= nslc.key;
    }
  }
  return first;
}

/// A line of the minute axis: its offset [t] in the line and its [x].
typedef MinuteLine = ({double t, bool major, double x});

/// The minute axis on a plot [width] wide: every tick as a line, and the
/// labels that fit clear of the title, [reserve] wide, at the right end.
({List<MinuteLine> lines, List<PlacedX> labels}) minuteAxis(
  Iterable<QnfrTick> ticks, {
  required double lineS,
  required double width,
  required double charWidth,
  required double reserve,
  double gap = tickGap,
}) {
  if (!(lineS > 0) || !(width > 0)) {
    return (lines: const [], labels: const []);
  }
  final placed = [
    for (final tick in ticks)
      if (tick.t / lineS * width case final x
          when x >= -0.5 && x <= width + 0.5)
        (tick: tick, x: x),
  ]..sort((a, b) => a.x.compareTo(b.x));
  return (
    lines: [
      for (final (:tick, :x) in placed) (t: tick.t, major: tick.major, x: x),
    ],
    labels: placeHorizontal(
      [
        for (final (:tick, :x) in placed)
          if (tick.label case final label? when tick.major && label.isNotEmpty)
            (x: x, text: label),
      ],
      left: 0,
      right: width - reserve - gap,
      charWidth: charWidth,
      gap: gap,
    ),
  );
}

/// Whether every line is a confirmed gap: nothing held, nothing on its way.
bool confirmedGap(QnfrFrame frame) =>
    frame.rows.isNotEmpty &&
    frame.rows.every(
      (row) =>
          row.coverage.isNotEmpty &&
          row.coverage.every(
            (span) =>
                span.state == CoverageState.empty ||
                span.state == CoverageState.failed,
          ),
    );

/// Whole seconds since the newest sample of a page that follows now, when its
/// data has stopped; null while it is current, or shows the past on purpose.
///
/// The same grace as a wave row's, so that the two never disagree.
int? stoppedAgeS(QnfrFrame frame, double now) {
  final heli = frame.helicorder;
  if (heli == null || heli.nowLine == null || !now.isFinite) return null;
  for (
    var i = math.min(frame.rows.length, heli.lines.length) - 1;
    i >= 0;
    i--
  ) {
    double? newest;
    for (final span in frame.rows[i].coverage) {
      if (span.state != CoverageState.held) continue;
      newest = math.max(newest ?? span.t1, span.t1);
    }
    if (newest == null) continue;
    final age = now - (heli.lines[i] + newest);
    return age > liveChannelGraceS ? age.round() : null;
  }
  return null;
}
