/// Text styles: four interface sizes, and the same four for figures.
///
/// Numbers, times and channel codes are monospaced with tabular figures, so a
/// value that changes ten times a second does not make its neighbours move.
library;

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/app/theme/qn_density.dart';

/// The fixed-width font: Menlo on Apple platforms; Android has no Menlo and
/// takes the next family it knows.
const String monoFontFamily = 'Menlo';

/// Fallbacks of [monoFontFamily], in order.
const List<String> monoFontFallback = [
  'SF Mono',
  'Roboto Mono',
  'monospace',
  'Courier New',
];

/// Line height of all interface text.
const double textLineHeight = 1.35;

/// The styles of one density in one theme.
///
/// Interface text has the platform's own font (San Francisco, Roboto), and with
/// it the CJK face that belongs to the locale: naming PingFang TC here would
/// draw Japanese with Chinese glyph shapes.
@immutable
class QnText {
  /// Styles for [colors] at [density], in the platform font [family].
  ///
  /// `context.qnText` fills [family] in. A style without one is right under a
  /// `DefaultTextStyle` that has it, but a painter has none above it, and the
  /// engine's own default on Apple platforms is Helvetica.
  const QnText(this.colors, this.density, {this.family});

  /// Where the text colour comes from.
  final QnColors colors;

  /// Where the sizes come from.
  final QnDensity density;

  /// The platform's interface font.
  final String? family;

  TextStyle _ui(double size) => TextStyle(
    fontFamily: family,
    fontSize: size,
    height: textLineHeight,
    leadingDistribution: TextLeadingDistribution.even,
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
    color: colors.foreground,
  );

  TextStyle _mono(double size) => TextStyle(
    fontFamily: monoFontFamily,
    fontFamilyFallback: monoFontFallback,
    fontFeatures: const [FontFeature.tabularFigures()],
    fontSize: size,
    height: textLineHeight,
    leadingDistribution: TextLeadingDistribution.even,
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
    color: colors.foreground,
  );

  /// Titles.
  TextStyle get lg => _ui(density.fontLg);

  /// Interface text.
  TextStyle get ui => _ui(density.font);

  /// Interface text that names something: buttons, tabs, section titles.
  TextStyle get uiStrong => ui.copyWith(fontWeight: FontWeight.w500);

  /// Secondary text.
  TextStyle get sm => _ui(density.fontSm);

  /// Secondary text in the label colour.
  TextStyle get smMuted => sm.copyWith(color: colors.mutedForeground);

  /// Badges and captions.
  TextStyle get micro => _ui(density.fontMicro);

  /// Captions in the label colour.
  TextStyle get microMuted => micro.copyWith(color: colors.mutedForeground);

  /// A headline figure, such as a magnitude.
  TextStyle get monoFigure =>
      _mono(density.fontLg + 4).copyWith(fontWeight: FontWeight.w600);

  /// Figures at the title size.
  TextStyle get monoLg => _mono(density.fontLg);

  /// Figures at the interface size.
  TextStyle get mono => _mono(density.font);

  /// Figures at the secondary size.
  TextStyle get monoSm => _mono(density.fontSm);

  /// Secondary figures in the label colour.
  TextStyle get monoSmMuted => monoSm.copyWith(color: colors.mutedForeground);

  /// Axis ticks and badges.
  TextStyle get monoMicro => _mono(density.fontMicro);

  /// Axis ticks in the label colour.
  TextStyle get monoMicroMuted =>
      monoMicro.copyWith(color: colors.mutedForeground);
}
