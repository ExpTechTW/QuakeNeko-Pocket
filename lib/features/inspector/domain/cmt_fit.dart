/// The traces of a moment-tensor fit: observed and synthetic displacement of
/// each station, three components on one amplitude scale.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/status_level.dart';
import 'package:quakeneko_pocket/core/engine/model/moment_tensor.dart';

/// The largest sample of a station's six traces, or 0 when there is none.
double fitPeak(CmtFitView fit) {
  var peak = 0.0;
  for (final trace in [...fit.obs, ...fit.syn]) {
    for (final value in trace ?? const <double>[]) {
      if (value.isFinite) peak = math.max(peak, value.abs());
    }
  }
  return peak;
}

/// The share of half the plot's height that the station's peak reaches.
const double _peakShare = 0.84;

/// [samples] across [width] × [height], zero at mid height and [peak] at
/// 0.84 of half the height. A sample that is not finite is drawn at zero.
/// Empty for fewer than two samples or without a peak.
List<({double x, double y})> fitPoints(
  List<double> samples, {
  required double peak,
  required double width,
  required double height,
}) {
  if (samples.length < 2 || !(peak > 0)) return const [];
  final mid = height / 2;
  final scale = mid * _peakShare / peak;
  return [
    for (final (index, value) in samples.indexed)
      (
        x: index / (samples.length - 1) * width,
        y: mid - (value.isFinite ? value : 0) * scale,
      ),
  ];
}

/// The seconds the time scale bar stands for in a window of [windowS]: the
/// longest round step within a third of it, so that the bar and its label stay
/// inside one trace. Null without a window.
double? scaleBarSeconds(double windowS) {
  if (!(windowS > 0) || !windowS.isFinite) return null;
  return timeStepsS.lastWhere(
    (step) => step <= windowS / 3,
    orElse: () => timeStepsS.first,
  );
}

/// The window every fit shares, within 1 %, so that one scale bar serves them
/// all. Null when they differ, or there is none.
double? sharedWindowS(List<CmtFitView> fits) {
  final first = fits.isEmpty ? 0.0 : fits.first.windowLenS;
  if (!(first > 0)) return null;
  return fits.every((fit) => (fit.windowLenS - first).abs() <= first * 0.01)
      ? first
      : null;
}

/// A distance in km: one decimal under 100, whole above.
String distanceText(double km) => fixed(km, km < 100 ? 1 : 0);

/// A time shift with its sign, `+1.2`; `0.0` for none.
String shiftText(double shiftS) =>
    !shiftS.isFinite || shiftS.abs() < 0.05 ? '0.0' : signed(shiftS, 1);

/// How well a component fits: good from 0.6, fair from 0.3, poor below.
StatusLevel ccLevel(double? cc) {
  if (cc == null || !cc.isFinite) return StatusLevel.none;
  return cc >= 0.6
      ? StatusLevel.ok
      : cc >= 0.3
      ? StatusLevel.warn
      : StatusLevel.danger;
}
