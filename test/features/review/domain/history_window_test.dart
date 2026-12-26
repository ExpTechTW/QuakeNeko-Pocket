import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/review/domain/history_window.dart';

/// 2026-12-18 12:55:00 UTC.
const double t = 1797598500;

void main() {
  const none = (start: null, span: null);

  test('follows the whole span of the files, rounded outward', () {
    expect(historyQueryBase((t0: t - 0.4, t1: t + 777.2), null), (
      start: t - 1,
      span: 779.0,
    ));
  });

  test('prefers the files over the last fetch', () {
    expect(
      historyQueryBase((t0: t, t1: t + 600), (t0: t - 3600, t1: t - 3300)),
      (start: t, span: 600.0),
    );
  });

  test('keeps a span of at least one second', () {
    expect(historyQueryBase((t0: t, t1: t + 0.2), null), (start: t, span: 1.0));
    expect(rangeSpan(t, t + 0.2), 1);
    expect(rangeSpan(t, t + 180.4), 180);
  });

  test('falls back to the last fetch when the files hold no window', () {
    for (final HeldWindow? files in [
      null,
      (t0: t, t1: t),
      (t0: double.nan, t1: t + 60),
      (t0: t + 60, t1: t),
    ]) {
      expect(historyQueryBase(files, (t0: t, t1: t + 1800)), (
        start: t,
        span: 1800.0,
      ));
    }
  });

  test('takes the span of a fetch only when it is a listed one', () {
    expect(historyQueryBase(null, (t0: t + 0.7, t1: t + 412)), (
      start: t,
      span: null,
    ));
    expect(historyQueryBase(null, (t0: t, t1: null)), (start: t, span: null));
  });

  test('holds nothing without files or a fetch', () {
    expect(historyQueryBase(null, null), none);
    expect(historyQueryBase(null, (t0: null, t1: null)), none);
  });

  test('a relative start falls on ten seconds', () {
    expect(tenSeconds(1234567), 1234560);
  });
}
