import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';

void main() {
  test("maps the engine's ten step labels in order", () {
    expect(intensitySteps.map(intensityStepIndex), [
      for (var i = 0; i < 10; i++) i,
    ]);
    expect(intensityStepIndex(' 5+ '), 6);
    expect(intensityStepIndex('5強'), isNull);
  });

  test('uses the TREM palette for the ten steps', () {
    String fill(String label) => intensityStepStyle(label).bgHex;
    expect((fill('0'), intensityStepStyle('0').fgHex), ('#202020', '#ffffff'));
    expect((fill('4'), intensityStepStyle('4').fgHex), ('#ffc800', '#000000'));
    expect((fill('7'), intensityStepStyle('7').fgHex), ('#9600c8', '#ffffff'));
    expect(fill('1'), '#003264');
    expect(intensityStepStyle('unknown'), intensityStepStyle('0'));
    expect(intensitySteps.map(fill).toSet(), hasLength(10));
  });

  test('clamps long-period classes and roman levels', () {
    expect(lpgmClassStyle(1).bgHex, '#0040ff');
    expect(lpgmClassStyle(4).bgHex, '#a50021');
    expect(lpgmClassStyle(9), lpgmClassStyle(4));
    expect(lpgmClassStyle(-1), intensityStepStyle('0'));
    expect(lpgmClassStyle(double.nan), intensityStepStyle('0'));
    expect(romanLevelStyle(7).bgHex, '#ffff00');
    expect(romanLevelStyle(0), romanLevelStyle(1));
    expect(romanLevelStyle(20), romanLevelStyle(12));
  });

  test('keeps the below-scale dot apart from every step', () {
    expect(
      intensitySteps.map((s) => intensityStepStyle(s).bg),
      isNot(contains(belowScaleStyle.bg)),
    );
  });

  test('colours the CWA pre-2020 classes from the ten-step palette', () {
    final styles = [for (var i = 0; i < 8; i++) cwaOldStyle(i)];
    expect(
      styles,
      ['0', '1', '2', '3', '4', '5-', '6-', '7'].map(intensityStepStyle),
    );
    expect(cwaOldSteps, hasLength(8));
    expect(cwaOldStyle(5).bgHex, '#ff9600');
    expect(cwaOldStyle(6).bgHex, '#ff0000');
    // Rounded and clamped like the other scales.
    expect(cwaOldStyle(4.6), cwaOldStyle(5));
    expect(cwaOldStyle(9), cwaOldStyle(7));
    expect(cwaOldStyle(-1), cwaOldStyle(0));
    expect(cwaOldStyle(double.nan), cwaOldStyle(0));
    expect(styles.map((s) => s.bg).toSet(), hasLength(8));
  });

  test('rings the colours that are hard to see on the panel', () {
    final dark = QnColors.dark.panel.toARGB32();
    final light = QnColors.light.panel.toARGB32();
    expect(scaleNeedsRing(intensityStepStyle('0').bg, dark), isTrue);
    expect(scaleNeedsRing(intensityStepStyle('0').bg, light), isFalse);
    expect(scaleNeedsRing(romanLevelStyle(2).bg, light), isTrue);
    expect(scaleNeedsRing(romanLevelStyle(2).bg, dark), isFalse);
    expect(scaleNeedsRing(intensityStepStyle('4').bg, dark), isFalse);
  });
}
