/// Colours and text styles for the column stack.
library;

import 'package:material_ui/material_ui.dart';

/// Trace is one colour. Dark `#cfe2f3` and light `#1b2a38` match the desktop
/// `--trace` token. Coverage colours match the desktop cover shader.
final class WaveStackStyle {
  /// All fields are required so a theme and a test build the same object.
  const WaveStackStyle({
    required this.background,
    required this.trace,
    required this.separator,
    required this.labelStyle,
    required this.labelBackground,
    required this.tick,
    required this.tickLabelStyle,
    required this.coverageEmpty,
    required this.coverageFailed,
    required this.coverageLoadingFill,
    required this.coverageLoadingHatch,
  });

  /// Light or dark trace, separators, and label styles from [theme].
  factory WaveStackStyle.fromTheme(ThemeData theme) {
    final dark = theme.brightness == Brightness.dark;
    final scheme = theme.colorScheme;
    final base = theme.textTheme.labelSmall ?? const TextStyle(fontSize: 11);
    return WaveStackStyle(
      background: scheme.surface,
      trace: dark ? const Color(0xFFCFE2F3) : const Color(0xFF1B2A38),
      separator: scheme.outlineVariant,
      labelStyle: base.copyWith(
        color: scheme.onSurface,
        fontSize: 11,
        height: 1.1,
      ),
      labelBackground: dark
          ? const Color.fromRGBO(0, 0, 0, 0.6)
          : const Color.fromRGBO(255, 255, 255, 0.75),
      tick: scheme.onSurfaceVariant,
      tickLabelStyle: base.copyWith(
        color: scheme.onSurfaceVariant,
        fontSize: 10,
        height: 1.1,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      coverageEmpty: const Color.fromRGBO(115, 115, 122, 0.16),
      coverageFailed: const Color.fromRGBO(191, 56, 46, 0.22),
      coverageLoadingFill: const Color.fromRGBO(115, 128, 158, 0.08),
      coverageLoadingHatch: const Color.fromRGBO(115, 128, 158, 0.14),
    );
  }

  /// Plot fill, also the colour behind a null frame.
  final Color background;

  /// Min/max column colour. One colour for every row.
  final Color trace;

  /// Hairline between rows and above the time axis.
  final Color separator;

  /// Station and component, top-left of each row.
  final TextStyle labelStyle;

  /// Plate behind [labelStyle]. Light is white at 0.75, dark is black at 0.6.
  final Color labelBackground;

  /// Tick-line colour.
  final Color tick;

  /// Time-axis label style.
  final TextStyle tickLabelStyle;

  /// `empty` and `unknown`.
  final Color coverageEmpty;

  /// `failed`.
  final Color coverageFailed;

  /// Flat wash under the loading hatch.
  final Color coverageLoadingFill;

  /// Diagonal stroke of the loading hatch.
  final Color coverageLoadingHatch;

  @override
  bool operator ==(Object other) {
    return other is WaveStackStyle &&
        other.background == background &&
        other.trace == trace &&
        other.separator == separator &&
        other.labelStyle == labelStyle &&
        other.labelBackground == labelBackground &&
        other.tick == tick &&
        other.tickLabelStyle == tickLabelStyle &&
        other.coverageEmpty == coverageEmpty &&
        other.coverageFailed == coverageFailed &&
        other.coverageLoadingFill == coverageLoadingFill &&
        other.coverageLoadingHatch == coverageLoadingHatch;
  }

  @override
  int get hashCode => Object.hash(
    background,
    trace,
    separator,
    labelStyle,
    labelBackground,
    tick,
    tickLabelStyle,
    coverageEmpty,
    coverageFailed,
    coverageLoadingFill,
    coverageLoadingHatch,
  );
}
