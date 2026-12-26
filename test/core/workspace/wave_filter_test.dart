import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';

void main() {
  WaveFilter? parse(
    String low,
    String high, {
    FilterKind? kind,
    String? order,
    bool zeroPhase = false,
  }) => customFilter(
    low,
    high,
    kind: kind,
    orderText: order,
    zeroPhase: zeroPhase,
  ).filter;
  CustomFilterError? refuse(
    String low,
    String high, {
    FilterKind? kind,
    String? order,
  }) => customFilter(low, high, kind: kind, orderText: order).error;

  test('the filled corners decide the kind', () {
    expect(parse('1', ''), const WaveFilter.highpass(lowHz: 1));
    expect(parse('', ' 5 '), const WaveFilter.lowpass(highHz: 5));
    expect(
      parse('0.5', '12.5'),
      const WaveFilter.bandpass(lowHz: 0.5, highHz: 12.5),
    );
    expect(parse('0,5', ''), const WaveFilter.highpass(lowHz: 0.5));
  });

  test('an explicit kind, order and direction', () {
    expect(
      parse(
        '0.5',
        '10',
        kind: FilterKind.highpass,
        order: '2',
        zeroPhase: true,
      ),
      const WaveFilter.highpass(lowHz: 0.5, order: 2, zeroPhase: true),
    );
    expect(
      parse('1', '8', kind: FilterKind.lowpass, order: '6'),
      const WaveFilter.lowpass(highHz: 8, order: 6),
    );
    expect(
      parse('1', '10', kind: FilterKind.bandpass, order: '20'),
      const WaveFilter.bandpass(lowHz: 1, highHz: 10, order: 20),
    );
    for (final order in ['0', '21', '2.5', 'x']) {
      expect(
        refuse('1', '10', kind: FilterKind.bandpass, order: order),
        CustomFilterError.filterOrder,
        reason: order,
      );
    }
  });

  test('empty, non-positive and reversed corners are refused', () {
    expect(refuse('', ''), CustomFilterError.empty);
    expect(refuse('abc', ''), CustomFilterError.number);
    expect(refuse('0', '5'), CustomFilterError.number);
    expect(refuse('-1', ''), CustomFilterError.number);
    expect(refuse('8', '2'), CustomFilterError.order);
    expect(refuse('2', '2'), CustomFilterError.order);
    expect(refuse('2', '', kind: FilterKind.bandpass), CustomFilterError.empty);
    // The corner the kind does not use is not looked at.
    expect(
      parse('2', 'abc', kind: FilterKind.highpass),
      const WaveFilter.highpass(lowHz: 2),
    );
  });

  test('presets are known by what they do', () {
    expect(filterPresets.every((filter) => filter.isPreset), isTrue);
    expect(const WaveFilter.bandpass(lowHz: 0.2, highHz: 3).isPreset, isFalse);
    expect(
      const WaveFilter.bandpass(lowHz: 1, highHz: 10, order: 2).isPreset,
      isFalse,
    );
    expect(
      const WaveFilter.bandpass(lowHz: 1, highHz: 10, zeroPhase: true).isPreset,
      isFalse,
    );
  });

  test('a filter goes to the engine and back', () {
    const filter = WaveFilter.bandpass(
      lowHz: 0.5,
      highHz: 8,
      order: 6,
      zeroPhase: true,
    );
    expect(filter.toJson(), {
      'kind': 'bandpass',
      'low_hz': 0.5,
      'high_hz': 8.0,
      'order': 6,
      'zero_phase': true,
    });
    expect(readStoredFilter(filter.toJson()), filter);
    expect(const WaveFilter.none().toJson(), {'kind': 'none'});
    expect(const WaveFilter.highpass(lowHz: 1).toJson(), {
      'kind': 'highpass',
      'low_hz': 1.0,
    });
    expect(
      readStoredFilter({
        'kind': 'highpass',
        'low_hz': 1,
        'order': 4,
        'zero_phase': false,
      }),
      const WaveFilter.highpass(lowHz: 1),
    );
    expect(
      readStoredFilter({'kind': 'bandpass', 'low_hz': 5, 'high_hz': 1}),
      isNull,
    );
    expect(readStoredFilter({'kind': 'highpass', 'low_hz': 0}), isNull);
    expect(readStoredFilter('none'), isNull);
  });

  test('the form starts from the filter in force', () {
    expect(
      filterFormState(
        const WaveFilter.highpass(lowHz: 2, order: 6, zeroPhase: true),
      ),
      (
        kind: FilterKind.highpass,
        low: '2',
        high: '10',
        order: '6',
        zeroPhase: true,
      ),
    );
    expect(filterFormState(const WaveFilter.none()).kind, FilterKind.bandpass);
    expect(
      filterFormState(const WaveFilter.bandpass(lowHz: 0.2, highHz: 3)).low,
      '0.2',
    );
  });

  test('corners are written without trailing zeros', () {
    expect(filterHz(10), '10');
    expect(filterHz(0.5), '0.5');
    expect(filterHz(0.25), '0.25');
    expect(filterHz(12.346), '12.35');
    expect(filterHz(100), '100');
  });
}
