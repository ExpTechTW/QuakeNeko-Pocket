/// Control, row and text sizes for the three densities.
///
/// `display.density` is the engine's setting and has the desktop's names. The
/// numbers are not the desktop's: a finger needs a taller control than a
/// pointer, and a phone is held further from the eye than its pixel size
/// suggests. The compact text sizes are the desktop's spacious ones, and each
/// step adds one pixel.
library;

import 'package:material_ui/material_ui.dart';

/// The sizes of one density.
@immutable
class QnDensity extends ThemeExtension<QnDensity> {
  const QnDensity._({
    required this.name,
    required this.control,
    required this.listRow,
    required this.toolbar,
    required this.statusBar,
    required this.labelColumn,
    required this.rowMin,
    required this.fontLg,
    required this.font,
    required this.fontSm,
    required this.fontMicro,
  });

  /// The default.
  static const QnDensity compact = QnDensity._(
    name: 'compact',
    control: 32,
    listRow: 34,
    toolbar: 38,
    statusBar: 24,
    labelColumn: 112,
    rowMin: 48,
    fontLg: 16,
    font: 15,
    fontSm: 13,
    fontMicro: 12,
  );

  /// One step larger.
  static const QnDensity standard = QnDensity._(
    name: 'standard',
    control: 36,
    listRow: 38,
    toolbar: 42,
    statusBar: 26,
    labelColumn: 136,
    rowMin: 64,
    fontLg: 17,
    font: 16,
    fontSm: 14,
    fontMicro: 13,
  );

  /// The largest.
  static const QnDensity spacious = QnDensity._(
    name: 'spacious',
    control: 42,
    listRow: 44,
    toolbar: 48,
    statusBar: 28,
    labelColumn: 168,
    rowMin: 80,
    fontLg: 18,
    font: 17,
    fontSm: 15,
    fontMicro: 14,
  );

  /// Every density, smallest first.
  static const List<QnDensity> values = [compact, standard, spacious];

  /// The smallest height a finger may be asked to hit. A control that is drawn
  /// shorter takes the difference as invisible margin.
  static const double minTouch = 36;

  /// The density called [name] in the engine's settings, else [compact].
  static QnDensity byName(String? name) {
    for (final density in values) {
      if (density.name == name) return density;
    }
    return compact;
  }

  /// `display.density` in the engine's settings.
  final String name;

  /// Buttons, inputs, segmented items.
  final double control;

  /// List rows, table rows, menu items.
  final double listRow;

  /// The top bar, the wave toolbar, side panel tab bars.
  final double toolbar;

  /// The status bar.
  final double statusBar;

  /// The label column left of the waves.
  final double labelColumn;

  /// The shortest wave row when rows share the pane.
  final double rowMin;

  /// Folded side panels, section headers.
  double get sectionHeader => control + 6;

  /// Largest interface text.
  final double fontLg;

  /// Interface text.
  final double font;

  /// Secondary text.
  final double fontSm;

  /// Badges, ticks, captions.
  final double fontMicro;

  /// Icons beside [font] text.
  double get icon => font + 3;

  @override
  QnDensity copyWith() => this;

  /// Sizes switch at a point: a layout half-way between two densities would
  /// measure and move the toolbar groups on every frame.
  @override
  QnDensity lerp(QnDensity? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
