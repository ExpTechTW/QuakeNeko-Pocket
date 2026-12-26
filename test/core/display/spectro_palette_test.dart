import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';

String _hex(int argb) => '#${argb.toRadixString(16).substring(2)}';

int _argbAt(SpectroPalette palette, double t) {
  final (r, g, b) = spectroColor(palette, t);
  return 0xff000000 |
      (r * 255).round() << 16 |
      (g * 255).round() << 8 |
      (b * 255).round();
}

void main() {
  test('every palette has a gradient sampled from the map the cells use', () {
    final swarm = spectroGradient(SpectroPalette.swarm).map(_hex);
    expect(swarm, containsAll(['#000080', '#00ffff', '#800000']));
    for (final palette in SpectroPalette.values) {
      final stops = spectroGradient(palette);
      expect(stops, hasLength(spectroGradientStops));
      expect(stops.first, _argbAt(palette, 0));
      expect(stops[8], _argbAt(palette, 0.5));
      expect(stops.last, _argbAt(palette, 1));
    }
  });

  test('a palette is the same outside its range as at the ends', () {
    for (final palette in SpectroPalette.values) {
      expect(spectroColor(palette, -3), spectroColor(palette, 0));
      expect(spectroColor(palette, 7), spectroColor(palette, 1));
    }
  });

  test('the lookup table holds the map in the order the image takes', () {
    for (final palette in SpectroPalette.values) {
      final lut = spectroPaletteLut(palette);
      expect(lut, hasLength(1024));
      expect(identical(spectroPaletteLut(palette), lut), isTrue);
      for (final i in [0, 97, 255]) {
        final (r, g, b) = spectroColor(palette, i / 255);
        expect(lut.sublist(i * 4, i * 4 + 4), [
          (r * 255).round(),
          (g * 255).round(),
          (b * 255).round(),
          255,
        ]);
      }
    }
  });

  test('resolves a colour range safely', () {
    const manual = SpectroDbRange(
      mode: SpectroDbMode.manual,
      min: -20,
      max: 60,
    );
    expect(resolveSpectroDb(12, 88), (12, 88));
    expect(resolveSpectroDb(12, 88, const SpectroDbRange()), (12, 88));
    expect(resolveSpectroDb(12, 88, manual), (-20, 60));
    // Bounds that are the wrong way round fall back to the engine's.
    expect(resolveSpectroDb(12, 88, manual.copyWith(min: 80, max: 40)), (
      12,
      88,
    ));
    expect(
      manual.copyWith(min: -500, max: 500).normalized(),
      manual.copyWith(min: -240, max: 240),
    );
    expect(
      manual.copyWith(min: 50, max: 50).normalized(),
      manual.copyWith(min: 0, max: 100),
    );
  });

  test('writes a window length without trailing zeros', () {
    expect(formatSpectroWindowS(0.5), '0.5s');
    expect(formatSpectroWindowS(2), '2s');
    expect(formatSpectroWindowS(20), '20s');
    expect(formatSpectroWindowS(1.257), '1.26s');
    expect(formatSpectroWindowS(100), '64s');
    expect(formatSpectroWindowS(double.nan), '5s');
    expect(spectroNumber(100), '100');
  });

  test('measures a label wide enough in every script', () {
    expect(labelWidthPx('Hz', 6.5), 13);
    expect(labelWidthPx('頻率（Hz）', 6.5), closeTo(4 * 6.5 * 1.55 + 13, 1e-6));
  });
}
