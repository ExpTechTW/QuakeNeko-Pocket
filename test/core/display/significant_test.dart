import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/significant.dart';

void main() {
  test('keeps four significant digits in plain notation', () {
    expect(formatSignificant(512.3456), '512.3');
    expect(formatSignificant(12.3456), '12.35');
    expect(formatSignificant(1.23456), '1.235');
    expect(formatSignificant(0.123456), '0.1235');
    expect(formatSignificant(0.0034), '0.003400');
    expect(formatSignificant(9.62e-4), '0.0009620');
    expect(formatSignificant(9.39e-6), '0.000009390');
    expect(formatSignificant(-2.71e-5), '-0.00002710');
  });

  test('shows values of four or more integer digits whole', () {
    expect(formatSignificant(1000), '1000');
    expect(formatSignificant(1234.56), '1235');
    expect(formatSignificant(12345.6), '12346');
  });

  test('carries a rounding into the next digit', () {
    expect(formatSignificant(999.96), '1000');
    expect(formatSignificant(9.99996), '10.00');
    expect(formatSignificant(0.00099996), '0.001000');
  });

  test('never uses scientific notation', () {
    for (final v in [1e-9, 3.3e-7, 4.5e-12, 7.77e-3, 1e-30, 1e18]) {
      expect(formatSignificant(v), isNot(contains('e')));
    }
  });

  test('prints zero and non-finite values plainly', () {
    expect(formatSignificant(0), '0');
    expect(formatSignificant(-0.0), '0');
    expect(formatSignificant(double.nan), '—');
    expect(formatSignificant(double.infinity), '—');
  });

  test('takes another digit count', () {
    expect(formatSignificant(0.0034567, 2), '0.0035');
    expect(formatSignificant(123.456, 3), '123');
  });
}
