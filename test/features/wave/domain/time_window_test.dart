import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/domain/time_window.dart';

void main() {
  test('clamp stays inside the closed interval', () {
    expect(clampSpan(300), 300);
    expect(clampSpan(minSpanS), minSpanS);
    expect(clampSpan(maxSpanS), maxSpanS);
    expect(clampSpan(0), minSpanS);
    expect(clampSpan(-4), minSpanS);
    expect(clampSpan(minSpanS - 0.1), minSpanS);
    expect(clampSpan(maxSpanS + 1), maxSpanS);
    expect(clampSpan(double.nan), minSpanS);
    expect(clampSpan(double.infinity), maxSpanS);
    expect(clampSpan(double.negativeInfinity), minSpanS);
    expect(minSpanS, 0.5);
    expect(maxSpanS, 172800);
  });

  test('live json keeps the span it was given', () {
    const window = LiveWindow(0.1);
    expect(window.toJson(), {'kind': 'live', 'span_s': 0.1});
    expect(window, const LiveWindow(0.1));
    expect(window.hashCode, const LiveWindow(0.1).hashCode);
    expect(window == const LiveWindow(60), isFalse);
  });

  test('fixed json is the two epochs', () {
    const window = FixedWindow(1765000000, 1765000060);
    expect(window.toJson(), {
      'kind': 'fixed',
      't0': 1765000000,
      't1': 1765000060,
    });
    expect(window, const FixedWindow(1765000000, 1765000060));
    expect(window == const FixedWindow(1765000000, 1765000061), isFalse);
  });
}
