import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/theme/qn_density.dart';

void main() {
  test('the three densities have the agreed sizes', () {
    expect(QnDensity.values.map((d) => d.control), [32, 36, 42]);
    expect(QnDensity.values.map((d) => d.listRow), [34, 38, 44]);
    expect(QnDensity.values.map((d) => d.toolbar), [38, 42, 48]);
    expect(
      [
        for (final d in QnDensity.values)
          [d.fontLg, d.font, d.fontSm, d.fontMicro],
      ],
      [
        [16, 15, 13, 12],
        [17, 16, 14, 13],
        [18, 17, 15, 14],
      ],
    );
  });

  test('a density is looked up by the name the engine stores', () {
    expect(QnDensity.byName('standard'), same(QnDensity.standard));
    expect(QnDensity.byName('spacious'), same(QnDensity.spacious));
    expect(QnDensity.byName('unknown'), same(QnDensity.compact));
    expect(QnDensity.byName(null), same(QnDensity.compact));
  });
}
