/// The colour tokens of the desktop app, dark and light.
///
/// The values are the desktop stylesheet's, one for one, so a screenshot of
/// one app reads like the other. Widgets and painters take every colour from
/// here: a hex value copied into a widget is right in one theme only, and
/// nothing fails when it is wrong in the other.
library;

import 'package:material_ui/material_ui.dart';

/// Every colour the app draws with, for one brightness.
@immutable
class QnColors extends ThemeExtension<QnColors> {
  /// A full set. Use [dark] or [light]; the constructor is for tests.
  const QnColors({
    required this.brightness,
    required this.background,
    required this.panel,
    required this.raised,
    required this.border,
    required this.input,
    required this.foreground,
    required this.mutedForeground,
    required this.dim,
    required this.accent,
    required this.accentForeground,
    required this.live,
    required this.warn,
    required this.danger,
    required this.phaseP,
    required this.phaseS,
    required this.phasePPred,
    required this.phaseSPred,
    required this.trace,
    required this.traceAlt,
    required this.chartGrid,
    required this.chartModel,
    required this.compNs,
    required this.compEw,
    required this.compUd,
    required this.arrivalOpacity,
  });

  /// The tokens of [brightness].
  static QnColors of(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  /// The default theme, as on the desktop.
  static const QnColors dark = QnColors(
    brightness: Brightness.dark,
    background: Color(0xFF0A0C0E),
    panel: Color(0xFF0F1215),
    raised: Color(0xFF171B20),
    border: Color(0xFF252B31),
    input: Color(0xFF5A646E),
    foreground: Color(0xFFD6DDE4),
    mutedForeground: Color(0xFF7C8792),
    dim: Color(0xFF525C66),
    accent: Color(0xFFE5A23A),
    accentForeground: Color(0xFF0A0C0E),
    live: Color(0xFF3ECF7E),
    warn: Color(0xFFE3C64A),
    danger: Color(0xFFF0564A),
    phaseP: Color(0xFF38BDF8),
    phaseS: Color(0xFFC084FC),
    phasePPred: Color(0xFF2DD4BF),
    phaseSPred: Color(0xFFF472B6),
    trace: Color(0xFFCFE2F3),
    traceAlt: Color(0xFF8FB3D4),
    chartGrid: Color(0xFF1A1F24),
    chartModel: Color(0xFFE879F9),
    compNs: Color(0xFFCF8D00),
    compEw: Color(0xFF009E73),
    compUd: Color(0xFF3A9AD6),
    arrivalOpacity: 0.6,
  );

  /// The light theme.
  static const QnColors light = QnColors(
    brightness: Brightness.light,
    background: Color(0xFFF6F7F8),
    panel: Color(0xFFEDEFF1),
    raised: Color(0xFFE2E5E8),
    border: Color(0xFFC9CED3),
    input: Color(0xFF7F8891),
    foreground: Color(0xFF1B2025),
    mutedForeground: Color(0xFF56606A),
    dim: Color(0xFF8A939C),
    accent: Color(0xFF8A5806),
    accentForeground: Color(0xFFFFFFFF),
    live: Color(0xFF157A45),
    warn: Color(0xFF7A6000),
    danger: Color(0xFFB42318),
    phaseP: Color(0xFF0369A1),
    phaseS: Color(0xFF7C3AED),
    phasePPred: Color(0xFF0E716A),
    phaseSPred: Color(0xFFBE185D),
    trace: Color(0xFF1B2A38),
    traceAlt: Color(0xFF3D5F7D),
    chartGrid: Color(0xFFDDE1E5),
    chartModel: Color(0xFFA21CAF),
    compNs: Color(0xFFA36200),
    compEw: Color(0xFF00805C),
    compUd: Color(0xFF0072B2),
    arrivalOpacity: 0.7,
  );

  /// A theoretical arrival worked out from an origin that has changed since.
  static const double staleArrivalOpacity = 0.3;

  /// Which theme this is.
  final Brightness brightness;

  /// Plot and app background.
  final Color background;

  /// Bars, panels, dialogs.
  final Color panel;

  /// Pressed and selected rows, menus.
  final Color raised;

  /// Every line, 1 px. Decorative, so it has no contrast floor.
  final Color border;

  /// The border of an input, at least 3:1: it is what says "type here".
  final Color input;

  /// Primary text.
  final Color foreground;

  /// Labels and secondary text; the neutral status level.
  final Color mutedForeground;

  /// Ticks and disabled marks. Under 3:1, so never readable text.
  final Color dim;

  /// Selection, and the window's one primary action. Nothing else.
  final Color accent;

  /// Text on [accent].
  final Color accentForeground;

  /// Connected, live, synced.
  final Color live;

  /// Status ok, always with its check mark. The same colour as [live].
  Color get ok => live;

  /// Status degraded, always with its warning mark.
  final Color warn;

  /// Status failed. Red means this and nothing else.
  final Color danger;

  /// A picked P.
  final Color phaseP;

  /// A picked S.
  final Color phaseS;

  /// A theoretical P: dashed, at [arrivalOpacity].
  final Color phasePPred;

  /// A theoretical S: dashed, at [arrivalOpacity].
  final Color phaseSPred;

  /// Waveform ink.
  final Color trace;

  /// A second waveform or spectrum in the same chart.
  final Color traceAlt;

  /// Grid lines of a chart, quieter than its axis.
  final Color chartGrid;

  /// The axis of a chart.
  Color get chartAxis => border;

  /// A fitted model drawn over measured data.
  final Color chartModel;

  /// North–south component.
  final Color compNs;

  /// East–west component.
  final Color compEw;

  /// Vertical component.
  final Color compUd;

  /// Opacity of a theoretical arrival on the plot.
  final double arrivalOpacity;

  /// The focus ring.
  Color get ring => accent;

  @override
  QnColors copyWith() => this;

  /// Themes switch at a point, they do not blend: half-way colours are colours
  /// no contrast test has seen, and the painters cache per colour.
  @override
  QnColors lerp(QnColors? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
