import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';

void main() {
  test('none is only the kind', () {
    expect(const NoFilter().toJson(), {'kind': 'none'});
    expect(const NoFilter(), const NoFilter());
    expect(const NoFilter().hashCode, const NoFilter().hashCode);
  });

  test('default order and zero phase are omitted', () {
    expect(const HighpassFilter(1).toJson(), {'kind': 'highpass', 'low_hz': 1});
    expect(const LowpassFilter(5).toJson(), {'kind': 'lowpass', 'high_hz': 5});
    expect(const BandpassFilter(1, 10).toJson(), {
      'kind': 'bandpass',
      'low_hz': 1,
      'high_hz': 10,
    });
    expect(defaultFilterOrder, 4);
  });

  test('a non-default order and zero phase are written', () {
    expect(const HighpassFilter(1, zeroPhase: true).toJson(), {
      'kind': 'highpass',
      'low_hz': 1,
      'zero_phase': true,
    });
    expect(const LowpassFilter(5, order: 2).toJson(), {
      'kind': 'lowpass',
      'high_hz': 5,
      'order': 2,
    });
    expect(const BandpassFilter(0.5, 8, order: 8, zeroPhase: true).toJson(), {
      'kind': 'bandpass',
      'low_hz': 0.5,
      'high_hz': 8,
      'order': 8,
      'zero_phase': true,
    });
  });

  test('equality follows the corners and the flags', () {
    expect(const HighpassFilter(1), const HighpassFilter(1));
    expect(const HighpassFilter(1).hashCode, const HighpassFilter(1).hashCode);
    expect(const HighpassFilter(1) == const HighpassFilter(2), isFalse);
    expect(
      const BandpassFilter(1, 10) == const BandpassFilter(1, 10, order: 2),
      isFalse,
    );
    expect(const LowpassFilter(5) == const NoFilter(), isFalse);
  });
}
