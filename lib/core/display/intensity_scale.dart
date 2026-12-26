/// The colours of the seismic intensity scales, in one place: the map's
/// intensity mode, the analysis page and its share image draw from here, so a
/// level looks the same everywhere. Port of the desktop's `intensityScale.ts`.
///
/// They are not theme tokens. A level has its colour in both themes, as the
/// agencies publish it.
library;

import 'dart:math' as math;

/// How one level is drawn, as opaque `0xAARRGGBB` values.
final class ScaleStyle {
  /// [bg] is the fill, [fg] the text on it.
  const ScaleStyle(this.bg, this.fg);

  /// The fill.
  final int bg;

  /// Text on [bg].
  final int fg;

  /// [bg] as a map style writes it: `#rrggbb`.
  String get bgHex => hexColor(bg);

  /// [fg] as a map style writes it.
  String get fgHex => hexColor(fg);

  @override
  bool operator ==(Object other) =>
      other is ScaleStyle && other.bg == bg && other.fg == fg;

  @override
  int get hashCode => Object.hash(bg, fg);

  @override
  String toString() => 'ScaleStyle($bgHex, $fgHex)';
}

/// `#rrggbb` of an `0xAARRGGBB` value. The opacity is dropped.
String hexColor(int argb) =>
    '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

/// The labels of the 10-step scale, as the engine sends them. CWA (2020) and
/// JMA share them.
const List<String> intensitySteps = [
  '0', '1', '2', '3', '4', '5-', '5+', '6-', '6+', '7', //
];

const int _white = 0xFFFFFFFF;
const int _black = 0xFF000000;

/// TREM's palette, by step.
const List<ScaleStyle> _stepStyles = [
  ScaleStyle(0xFF202020, _white),
  ScaleStyle(0xFF003264, _white),
  ScaleStyle(0xFF0064C8, _white),
  ScaleStyle(0xFF1E9632, _white),
  ScaleStyle(0xFFFFC800, _black),
  ScaleStyle(0xFFFF9600, _black),
  ScaleStyle(0xFFFF6400, _black),
  ScaleStyle(0xFFFF0000, _white),
  ScaleStyle(0xFFC00000, _white),
  ScaleStyle(0xFF9600C8, _white),
];

/// JMA's long-period classes 1–4, also TREM's. Class 0 is step 0's colour.
const List<ScaleStyle> _lpgmStyles = [
  ScaleStyle(0xFF202020, _white),
  ScaleStyle(0xFF0040FF, _white),
  ScaleStyle(0xFFFFE600, _black),
  ScaleStyle(0xFFFF2800, _white),
  ScaleStyle(0xFFA50021, _white),
];

/// USGS ShakeMap's MMI colours, by level; 0 is unused.
const List<ScaleStyle> _romanStyles = [
  ScaleStyle(0xFFFFFFFF, _black),
  ScaleStyle(0xFFFFFFFF, _black),
  ScaleStyle(0xFFBFCCFF, _black),
  ScaleStyle(0xFFBFCCFF, _black),
  ScaleStyle(0xFFA0E6FF, _black),
  ScaleStyle(0xFF80FFFF, _black),
  ScaleStyle(0xFF7AFF93, _black),
  ScaleStyle(0xFFFFFF00, _black),
  ScaleStyle(0xFFFFC800, _black),
  ScaleStyle(0xFFFF9100, _black),
  ScaleStyle(0xFFFF0000, _white),
  ScaleStyle(0xFFC80000, _white),
  ScaleStyle(0xFF800000, _white),
];

/// A station that measured something below the scale's first step: a grey dot,
/// so felt and not felt stay apart while the map still shows where data is.
const ScaleStyle belowScaleStyle = ScaleStyle(0xFF8A8F98, _black);

/// The step (0–9) of an engine label, or null when it is none.
int? intensityStepIndex(String label) {
  final index = intensitySteps.indexOf(label.trim());
  return index < 0 ? null : index;
}

/// The 10-step scale's colours for an engine label. An unknown one gets step
/// 0's.
ScaleStyle intensityStepStyle(String label) =>
    _stepStyles[intensityStepIndex(label) ?? 0];

/// The step each class of CWA before 2020 (0–7) is coloured as. Its 5 and 6
/// start at the ground acceleration where the new 5- and 6- do.
const List<String> cwaOldSteps = ['0', '1', '2', '3', '4', '5-', '6-', '7'];

/// CWA before 2020, class 0–7, rounded and clamped.
ScaleStyle cwaOldStyle(num level) =>
    intensityStepStyle(cwaOldSteps[_clamped(level, 0, 7)]);

/// JMA's long-period class 0–4, rounded and clamped.
ScaleStyle lpgmClassStyle(num level) => _lpgmStyles[_clamped(level, 0, 4)];

/// MMI and CSIS level 1–12, rounded and clamped.
ScaleStyle romanLevelStyle(num level) => _romanStyles[_clamped(level, 1, 12)];

int _clamped(num level, int lo, int hi) =>
    level.isFinite ? level.round().clamp(lo, hi) : lo;

/// The ring a mark gets when its class colour is hard to see: this wide, in
/// the foreground colour at this opacity.
const ({double width, double opacity}) scaleRing = (width: 1.5, opacity: 0.6);

/// Whether the class colour [fill] is under 3:1 on [surface], so that its mark
/// gets [scaleRing]: CWA 0 on the dark panel, the pale MMI levels on the light
/// one. The class colour itself never changes.
bool scaleNeedsRing(int fill, int surface) {
  final a = _luminance(fill);
  final b = _luminance(surface);
  return (math.max(a, b) + 0.05) / (math.min(a, b) + 0.05) < 3;
}

/// WCAG relative luminance.
double _luminance(int argb) {
  double channel(int shift) {
    final c = (argb >> shift & 0xFF) / 255;
    return c <= 0.04045
        ? c / 12.92
        : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
  }

  return 0.2126 * channel(16) + 0.7152 * channel(8) + 0.0722 * channel(0);
}
