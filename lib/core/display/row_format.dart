/// How a wave row's figures and codes are written, for the wave pane, the
/// event panel, the channel details and the helicorder alike.
library;

import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The station and the channel of [label], `NET.STA.LOC.CHA`.
({String station, String channel}) rowParts(String label) {
  final parts = label.split('.');
  if (parts.length < 2) return (station: label, channel: '');
  return (station: parts[1].isEmpty ? label : parts[1], channel: parts.last);
}

/// `TW.NACB..BHZ` as `NACB BHZ`.
String rowLabel(String label) {
  final (:station, :channel) = rowParts(label);
  return channel.isEmpty ? station : '$station $channel';
}

/// A value of a trace: two decimals, or an exponent where that says nothing.
String formatValue(double value) {
  if (!value.isFinite) return '—';
  final size = value.abs();
  return size >= 1000 || (size > 0 && size < 0.01)
      ? value.toStringAsExponential(2)
      : value.toStringAsFixed(2);
}

const List<(double, String)> _scaleUnits = [(1e9, 'G'), (1e6, 'M'), (1e3, 'k')];

/// A row's scale in at most five characters for the label column: two
/// significant digits with a k / M / G suffix, so 3520 reads `3.5k`.
String formatScale(double value) {
  if (!value.isFinite) return '—';
  final size = value.abs();
  if (size == 0) return '0';
  for (final (unit, suffix) in _scaleUnits) {
    if (size >= unit * 0.9995) return '${_short(value / unit)}$suffix';
  }
  return size < 0.01 ? value.toStringAsExponential(1) : _short(value);
}

String _short(double value) {
  if (value.abs() >= 99.5) return value.toStringAsFixed(0);
  final text = value.toStringAsPrecision(2);
  // `12` and `1.0` both have two digits; the zero after the point says nothing.
  if (!text.contains('.')) return text;
  return text.replaceFirst(RegExp(r'\.?0+$'), '');
}

/// `HH:MM:SS` of [epoch] in a zone [offsetSeconds] east of UTC.
String formatClock(double epoch, int offsetSeconds) {
  if (!epoch.isFinite) return '—';
  final second = (epoch + offsetSeconds).floor() % 86400;
  String two(int n) => '$n'.padLeft(2, '0');
  return '${two(second ~/ 3600)}:${two(second % 3600 ~/ 60)}'
      ':${two(second % 60)}';
}

/// The length [seconds] of a window: hours from about one hour up, then
/// minutes, then seconds. A length close to a whole unit is shown as it.
String formatSpan(double seconds, AppLocalizations l10n) {
  final (figure, unit) = spanFigure(seconds);
  return switch (unit) {
    SpanUnit.hours => l10n.heliHours(n: figure),
    SpanUnit.minutes => l10n.heliMinutes(n: figure),
    SpanUnit.seconds => l10n.waveSeconds(n: figure),
  };
}

/// `0.87`, or a dash for a pick without a probability.
String probabilityText(double? probability) =>
    probability != null && probability.isFinite
    ? probability.toStringAsFixed(2)
    : '—';

/// The value of [row] at [time], null where it has none.
///
/// Columns give the midpoint of the pair, a polyline its nearest point.
double? sampleValue(QnfrFrame frame, QnfrRow row, double time) =>
    switch (row.mode) {
      QnfrMode.columns => _columnValue(frame, row, time),
      QnfrMode.polyline => _nearestValue(
        row.samples,
        row.count,
        time - frame.t0,
      ),
      QnfrMode.spectrogram || QnfrMode.xy => null,
    };

double? _columnValue(QnfrFrame frame, QnfrRow row, double time) {
  if (!frame.dt.isFinite || frame.dt == 0 || !time.isFinite) return null;
  final index = (time / frame.dt).floor() - frame.k0;
  if (index < 0 || index >= row.count) return null;
  final low = row.samples[index * 2];
  final high = row.samples[index * 2 + 1];
  return low.isFinite && high.isFinite ? (low + high) / 2 : null;
}

double? _nearestValue(Float32List points, int count, double t) {
  double? best;
  var nearest = double.infinity;
  for (var i = 0; i < count; i++) {
    final distance = (points[i * 2] - t).abs();
    if (distance < nearest && points[i * 2 + 1].isFinite) {
      nearest = distance;
      best = points[i * 2 + 1];
    }
  }
  return best;
}
