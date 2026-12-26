/// The labels under a plot against time.
library;

import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

/// One tick line, [x] from the left edge of the plot. A major one is a grid
/// line through the rows.
typedef StripLine = ({double t, bool major, double x});

/// What a time axis draws: its [lines], the [clocks] that fit, the [dates] on
/// the row under them, and the [zone] at the end of the clock row.
typedef TimeStrip = ({
  List<StripLine> lines,
  List<PlacedX> clocks,
  List<PlacedX> dates,
  String zone,
});

/// `HH:MM:SS` or `HH:MM`; a label that is a date already (`11-08`) is not one.
final RegExp _clock = RegExp(r'^\d{2}:\d{2}');

/// The ticks of a frame on a plot [width] wide that shows [span] seconds from
/// [left], in the display zone [offsetSeconds] east of UTC.
///
/// The engine spaces its ticks for the width the page sent. A frame can still
/// carry more labels than fit, made for another width or on its way after the
/// span changed: those are dropped, and their lines stay. The date stands under
/// the first tick and under each one where the axis crosses local midnight.
TimeStrip timeStrip(
  Iterable<QnfrTick> ticks, {
  required double left,
  required double span,
  required double width,
  required double offsetSeconds,
  required double charWidth,
  double gap = tickGap,
}) {
  final zone = zoneLabel(offsetSeconds);
  if (!(span > 0) || !(width > 0)) {
    return (lines: const [], clocks: const [], dates: const [], zone: zone);
  }
  final placed = [
    for (final tick in ticks)
      if ((tick.t - left) / span * width case final x
          when x >= -0.5 && x <= width + 0.5)
        (tick: tick, x: x),
  ]..sort((a, b) => a.x.compareTo(b.x));
  final majors = [
    for (final item in placed)
      if (item.tick.major)
        (t: item.tick.t, x: item.x, label: item.tick.label ?? ''),
  ];
  final dates = <({double x, String text})>[];
  String? previous;
  for (final tick in majors) {
    if (!_clock.hasMatch(tick.label)) continue;
    final date = dateLabel(tick.t, offsetSeconds);
    if (date != previous) dates.add((x: tick.x, text: date));
    previous = date;
  }
  return (
    lines: [
      for (final (:tick, :x) in placed) (t: tick.t, major: tick.major, x: x),
    ],
    clocks: placeHorizontal(
      [for (final tick in majors) (x: tick.x, text: tick.label)],
      left: 0,
      // The zone keeps the end of the clock row to itself.
      right: width - zone.length * charWidth - gap,
      charWidth: charWidth,
      gap: gap,
    ),
    dates: placeHorizontal(
      dates,
      left: 0,
      right: width,
      charWidth: charWidth,
      gap: gap,
    ),
    zone: zone,
  );
}
