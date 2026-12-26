/// The spectrogram colour maps, and the few rules of its display that the
/// toolbar, the wave rows and the helicorder share.
///
/// The palettes, the colour range and the window length are settings: their
/// types are in `core/engine/model/spectro.dart`. This file turns them into
/// colours and text.
library;

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/model/spectro.dart';

export 'package:quakeneko_pocket/core/engine/model/spectro.dart'
    show
        SpectroDbMode,
        SpectroDbRange,
        SpectroPalette,
        defaultSpectroWindowS,
        maxSpectroWindowS,
        minSpectroWindowS,
        normalizeSpectroWindowS,
        spectroDbMaxLimit,
        spectroDbMinLimit,
        spectroWindowPresets;

/// Red, green and blue, each 0 to 1.
typedef SpectroRgb = (double, double, double);

double _clamp01(double v) => v < 0 ? 0 : (v > 1 ? 1 : v);

/// Coefficients of a sixth-degree polynomial for each channel, constant first.
typedef _Poly = ({List<double> r, List<double> g, List<double> b});

const _Poly _viridis = (
  r: [
    0.2777273272234177,
    0.1050930431085774,
    -0.3308618287255563,
    -4.634230498983486,
    6.228269936347081,
    4.776384997670288,
    -5.435455855934631,
  ],
  g: [
    0.005407344544966578,
    1.404613529898575,
    0.214847559468213,
    -5.799100973351585,
    14.17993336680509,
    -13.74514537774601,
    4.645852612178535,
  ],
  b: [
    0.3340998053353061,
    1.384590162594685,
    0.09509516302823659,
    -19.33244095627987,
    56.69055260068105,
    -65.35303263337234,
    26.3124352495832,
  ],
);

const _Poly _magma = (
  r: [
    -0.002136485053939582,
    0.2516605407371642,
    8.353717279216625,
    -27.66873308576866,
    52.17613981234068,
    -50.76852536473588,
    18.65570506591883,
  ],
  g: [
    -0.000749655052795221,
    0.6775232436837668,
    -3.577719514958484,
    14.26473078096533,
    -27.94360607168351,
    29.04658282127291,
    -11.48977351997711,
  ],
  b: [
    -0.005386127855323933,
    2.494026599312351,
    0.3144679030132573,
    -13.64921318813922,
    12.94416944238394,
    4.23415299384598,
    -5.601961508734096,
  ],
);

const _Poly _plasma = (
  r: [
    0.05873234392399702,
    2.176514634195958,
    -2.689460476452034,
    6.130348345893603,
    -11.10743619062271,
    10.02306557647065,
    -3.658713842777788,
  ],
  g: [
    0.02333670892565664,
    0.2383834171260182,
    -7.455851135738909,
    42.3461881477227,
    -82.66631109428045,
    71.41361770095349,
    -22.93153465461149,
  ],
  b: [
    0.5433401826748754,
    0.7539604599784036,
    3.110799939717086,
    -28.51885465332158,
    60.13984767418263,
    -54.07218655560067,
    18.19190778539828,
  ],
);

const _Poly _inferno = (
  r: [
    0.0002189403691192265,
    0.1065134194856116,
    11.60249308247187,
    -41.70399613139459,
    77.162935699427,
    -71.31942824499214,
    25.13112622477341,
  ],
  g: [
    0.001651004631001012,
    0.5639564367884091,
    -3.972853965665698,
    17.43639888205313,
    -33.40235894210092,
    32.62606426397723,
    -12.24266895238567,
  ],
  b: [
    -0.01948089843709184,
    3.932712388889277,
    -15.9423941062914,
    44.35414519872813,
    -81.80730925738993,
    73.20951985803202,
    -23.07032500287172,
  ],
);

/// Turbo is a fifth-degree fit; the sixth coefficient is zero.
const _Poly _turbo = (
  r: [
    0.13572138,
    4.6153926,
    -42.66032258,
    132.13108234,
    -152.94239396,
    59.28637943,
    0,
  ],
  g: [
    0.09140261,
    2.19418839,
    4.84296658,
    -14.18503333,
    4.27729857,
    2.82956604,
    0,
  ],
  b: [
    0.1066733,
    12.64194608,
    -60.58204836,
    110.36276771,
    -89.90310912,
    27.34824973,
    0,
  ],
);

double _horner(double t, List<double> c) {
  var sum = c[6];
  for (var i = 5; i >= 0; i--) {
    sum = c[i] + t * sum;
  }
  return _clamp01(sum);
}

SpectroRgb _poly(double t, _Poly p) =>
    (_horner(t, p.r), _horner(t, p.g), _horner(t, p.b));

/// The colour of [value], 0 the bottom of the range and 1 the top. Outside it,
/// the colour of the nearer end.
SpectroRgb spectroColor(SpectroPalette palette, double value) {
  final t = _clamp01(value);
  return switch (palette) {
    SpectroPalette.swarm => (
      _clamp01(math.min(4 * t - 1.5, -4 * t + 4.5)),
      _clamp01(math.min(4 * t - 0.5, -4 * t + 3.5)),
      _clamp01(math.min(4 * t + 0.5, -4 * t + 2.5)),
    ),
    SpectroPalette.viridis => _poly(t, _viridis),
    SpectroPalette.magma => _poly(t, _magma),
    SpectroPalette.plasma => _poly(t, _plasma),
    SpectroPalette.turbo => _poly(t, _turbo),
    SpectroPalette.inferno => _poly(t, _inferno),
    SpectroPalette.grayscale => (
      0.04 + 0.92 * t,
      0.04 + 0.92 * t,
      0.04 + 0.92 * t,
    ),
  };
}

final Map<SpectroPalette, Uint8List> _luts = {};

/// 256 colours of [palette] from low to high, four bytes each: red, green,
/// blue, alpha. The same list every time; do not write to it.
///
/// `ui.PixelFormat.rgba8888` takes these bytes in this order, so a cell is
/// coloured by copying one entry: `lut.buffer.asUint32List()[index]` is the
/// same entry as one word.
Uint8List spectroPaletteLut(SpectroPalette palette) =>
    _luts.putIfAbsent(palette, () {
      final lut = Uint8List(256 * 4);
      for (var i = 0; i < 256; i++) {
        final (r, g, b) = spectroColor(palette, i / 255);
        lut[i * 4] = (r * 255).round();
        lut[i * 4 + 1] = (g * 255).round();
        lut[i * 4 + 2] = (b * 255).round();
        lut[i * 4 + 3] = 255;
      }
      return lut;
    });

/// How many stops a legend's gradient has: enough for the polynomial maps.
const int spectroGradientStops = 17;

/// The colours of a legend from low to high, as `0xAARRGGBB`, evenly spaced.
///
/// Sampled from the map the cells use, so the legend cannot show other colours
/// than the plot. Give `reversed` of it to a gradient that runs from the top.
List<int> spectroGradient(SpectroPalette palette) => [
  for (var i = 0; i < spectroGradientStops; i++)
    _argb(spectroColor(palette, i / (spectroGradientStops - 1))),
];

int _argb(SpectroRgb color) {
  final (r, g, b) = color;
  return 0xff000000 |
      (r * 255).round() << 16 |
      (g * 255).round() << 8 |
      (b * 255).round();
}

/// The range to draw a row with: [range]'s bounds when the user set them, else
/// what the engine chose for the row.
(double, double) resolveSpectroDb(
  double autoMin,
  double autoMax, [
  SpectroDbRange? range,
]) => range == null ? (autoMin, autoMax) : range.resolve(autoMin, autoMax);

/// A window length as the controls write it: `0.5s`, `2s`, `16s`.
String formatSpectroWindowS(double seconds) =>
    '${spectroNumber(normalizeSpectroWindowS(seconds))}s';

/// A number with at most two decimals and no trailing zeros.
String spectroNumber(double value) {
  final text = value.toStringAsFixed(2);
  return text.replaceFirst(RegExp(r'\.?0+$'), '');
}

/// CJK and full-width glyphs, about 1 em wide where a Latin one is 0.6.
final RegExp _wide = RegExp(
  '[\u1100-\u115f\u2e80-\u303e\u3041-\ua4cf\uac00-\ud7a3\uf900-\ufaff'
  '\ufe30-\ufe4f\uff00-\uff60\uffe0-\uffe6]',
);

/// About how wide [text] is in a label font whose Latin glyph is [charPx] wide.
///
/// A wide glyph counts 1.55 of them (1 em against a 0.65 em mono digit), so
/// that a title is never measured short in Chinese or Japanese.
double labelWidthPx(String text, double charPx) {
  var width = 0.0;
  for (final rune in text.runes) {
    width += _wide.hasMatch(String.fromCharCode(rune)) ? charPx * 1.55 : charPx;
  }
  return width;
}
