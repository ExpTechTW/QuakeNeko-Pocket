/// Measured values in plain decimals. Port of the desktop's `significant.ts`.
library;

import 'dart:math' as math;

/// [value] with [digits] significant digits, never in scientific notation, so
/// a column of peaks reads at a glance: `512.3`, `12.34`, `0.003400`.
///
/// A value with [digits] or more digits before the point is shown whole:
/// `12345`. Zero is `0`, and a value that is not finite is `—`.
String formatSignificant(double value, [int digits = 4]) {
  if (!value.isFinite) return '—';
  if (value == 0) return '0';
  final count = math.max(1, digits);
  if (value.abs() >= math.pow(10, count - 1)) return value.toStringAsFixed(0);
  // Rounded first, so 999.96 becomes 1000 and takes no decimals.
  final rounded = double.parse(value.toStringAsPrecision(count));
  final magnitude = int.parse(rounded.toStringAsExponential().split('e')[1]);
  // Twenty is as many as `toStringAsFixed` writes; nothing measured is so
  // small that it needs more.
  return rounded.toStringAsFixed((count - 1 - magnitude).clamp(0, 20));
}
