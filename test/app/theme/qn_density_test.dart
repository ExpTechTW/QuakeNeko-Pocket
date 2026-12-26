import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/theme/qn_density.dart';

void main() {
  test('the three densities have the agreed sizes', () {
    final sizes = Density.values.map(QnDensity.of).toList();
    expect(sizes, [QnDensity.compact, QnDensity.standard, QnDensity.spacious]);
    expect(sizes.map((d) => d.control), [32, 36, 42]);
    expect(sizes.map((d) => d.listRow), [34, 38, 44]);
    expect(sizes.map((d) => d.toolbar), [38, 42, 48]);
    expect(
      [
        for (final d in sizes) [d.fontLg, d.font, d.fontSm, d.fontMicro],
      ],
      [
        [16, 15, 13, 12],
        [17, 16, 14, 13],
        [18, 17, 15, 14],
      ],
    );
  });
}
