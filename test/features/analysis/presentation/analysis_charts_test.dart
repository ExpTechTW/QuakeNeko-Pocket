import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_charts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';

import '../analysis_fixtures.dart';
import '../recording_pen.dart';

final l10n = AppLocalizationsEn();

/// Every panel of the three engineering tabs and both spectra.
List<ChartPanel> everyPanel() {
  final v = fixtureView(l10n);
  return [
    ...v.waveforms,
    ...v.amplitudes,
    v.fourier,
    v.response.panel,
    fixtureView(l10n, spectrum: ResponseSpectrumMode.sa).response.panel,
    for (final tab in EngineeringTab.values)
      fixtureView(l10n, engineering: tab).engineering.panel,
  ];
}

RecordingPen draw(ChartPanel panel, {QnColors colors = QnColors.dark}) {
  final pen = RecordingPen(colors);
  final height = switch (panel) {
    TriaxialPanel() => 220.0,
    AmplitudePanel() => 140.0,
    _ => 290.0,
  };
  drawChartPanel(pen, Size(1200, height), panel);
  return pen;
}

void main() {
  test('every chart has its title, line under it, axis title and ticks', () {
    for (final colors in [QnColors.dark, QnColors.light]) {
      for (final panel in everyPanel()) {
        final pen = draw(panel, colors: colors);
        expect(
          pen.texts,
          containsAll([panel.title, panel.meta, panel.yTitle]),
          reason: panel.id,
        );
        final mono = pen.drawn.where((t) => t.style.fontFamily == 'Menlo');
        expect(mono.length, greaterThan(3), reason: panel.id);
        final title = pen.drawn.firstWhere((t) => t.text == panel.title);
        expect(title.style.fontFamily, isNot('Menlo'));
        for (final text in pen.texts) {
          expect(text, isNot(contains('NaN')), reason: panel.id);
          // A tick is written out or as a power of ten, never 1e-3.
          expect(text, isNot(matches(RegExp(r'^\d+(\.\d+)?e'))));
        }
      }
    }
  });

  test('draws no chart in the accent colour, which means selection only', () {
    for (final colors in [QnColors.dark, QnColors.light]) {
      for (final panel in everyPanel()) {
        expect(
          draw(panel, colors: colors).used,
          isNot(contains(colors.accent.toARGB32())),
          reason: panel.id,
        );
      }
    }
  });

  test(
    'gives the time charts clocks, the date once and the zone at the end',
    () {
      final panels = everyPanel().where((p) => p is! SpectrumPanel).toList()
        ..removeWhere((p) => p is LpgmPanel);
      expect(panels, hasLength(7));
      for (final panel in panels) {
        final texts = draw(panel).texts;
        int count(String pattern) =>
            texts.where(RegExp(pattern).hasMatch).length;
        expect(count(r'^UTC\+8$'), 1, reason: panel.id);
        expect(count(r'^\d\d:\d\d:\d\d$'), greaterThan(2), reason: panel.id);
        expect(count(r'^\d{4}-\d\d-\d\d$'), 1, reason: panel.id);
      }
    },
  );

  test('names the curves over a plot and labels each peak', () {
    final v = fixtureView(l10n);
    final waveform = v.waveforms.first;
    expect(
      draw(waveform).texts,
      containsAll([
        for (final row in waveform.rows) ...[row.label, row.peak!.label],
      ]),
    );
    expect(
      draw(v.response.panel).texts,
      containsAll([l10n.analysisHorizontal, v.response.panel.peak!.label]),
    );
  });

  test('marks classes with chips and boundary values, never class 0', () {
    final v = fixtureView(l10n);
    final pga = draw(v.amplitudes.first);
    expect(pga.texts, containsAll(['3', '8 gal']));
    expect(pga.used, contains(bandTint(intensityStepStyle('3')).toARGB32()));
    expect(pga.used, contains(intensityStepStyle('3').bg));
    final zero = intensityStepStyle('0');
    expect(pga.used, isNot(contains(zero.bg)));
    expect(pga.used, isNot(contains(bandTint(zero).toARGB32())));
    expect(
      draw(v.engineering.panel).texts,
      containsAll([
        '1',
        '5 cm/s',
        '15 cm/s',
        'Sva 3.875 cm/s · 1.6 s · Class 1',
      ]),
    );
  });

  test('writes log ticks out and labels the site frequency and bounds', () {
    final fourier = draw(fixtureView(l10n).fourier).texts;
    expect(fourier, containsAll(['0.1', '1', '10', l10n.axisFrequencyHz]));
    expect(
      draw(
        fixtureView(l10n, engineering: EngineeringTab.hvsr).engineering.panel,
      ).texts,
      contains('f₀ = 2.500 Hz · A₀ = 3.100'),
    );
    final husid =
        fixtureView(l10n, engineering: EngineeringTab.husid).engineering.panel
            as HusidPanel;
    expect(
      draw(husid).texts,
      containsAll([
        for (final mark in husid.marks) mark.label,
        husid.span!.label,
      ]),
    );
  });

  test('keeps every label inside the box, on the narrowest phone too', () {
    for (final width in [280.0, 420.0, 900.0]) {
      for (final panel in everyPanel()) {
        final pen = RecordingPen(QnColors.dark);
        final size = Size(width, panel is AmplitudePanel ? 152 : 270);
        drawChartPanel(pen, size, panel);
        for (final line in pen.drawn) {
          // The upright title is drawn at the origin of a turned canvas.
          if (line.text == panel.yTitle) continue;
          expect(
            (Offset.zero & size).inflate(1).expandToInclude(line.rect),
            (Offset.zero & size).inflate(1),
            reason: '${panel.id} at $width: ${line.text}',
          );
        }
      }
    }
  });

  test('moves the note out from under the peak label', () {
    final pgv = fixtureView(l10n).amplitudes[1];
    for (final width in [420.0, 1200.0]) {
      final pen = RecordingPen(QnColors.dark);
      drawChartPanel(pen, Size(width, 152), pgv);
      final note = pen.drawn.firstWhere(
        (line) => line.text == l10n.analysisPgvNoteUnder80,
      );
      final peak = pen.drawn.firstWhere((t) => t.text == pgv.peak!.label);
      expect(note.rect.overlaps(peak.rect), isFalse, reason: '$width');
    }
  });

  test('draws nothing that is not finite from an empty analysis', () {
    final silent = fixtureAnalysis.copyWith(
      accPlot: fixtureAnalysis.accPlot.copyWith(tS: [], ns: [], ew: [], ud: []),
      pgaPlot: fixtureAnalysis.pgaPlot.copyWith(tS: [], values: []),
      fourier: fixtureAnalysis.fourier.copyWith(
        freqHz: [],
        ns: [],
        ew: [],
        ud: [],
      ),
      durationS: 0,
    );
    final v = fixtureView(l10n, report: fixtureReport(silent));
    for (final panel in [v.waveforms.first, v.amplitudes.first, v.fourier]) {
      for (final line in draw(panel).drawn) {
        expect(line.rect.isFinite, isTrue, reason: '${panel.id} ${line.text}');
      }
    }
  });
}
