import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/features/analysis/domain/share_names.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_share_image.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';

import '../analysis_fixtures.dart';
import '../recording_pen.dart';

void main() {
  final l10n = AppLocalizationsEn();

  RecordingPen draw(AnalysisView view, [QnColors colors = QnColors.dark]) {
    final pen = RecordingPen(colors);
    drawAnalysisShare(pen, view);
    return pen;
  }

  for (final (spectrum, engineering) in [
    (ResponseSpectrumMode.sv, EngineeringTab.lpgm),
    (ResponseSpectrumMode.sa, EngineeringTab.hvsr),
    (ResponseSpectrumMode.sv, EngineeringTab.husid),
  ]) {
    test('has every text of the page with $spectrum and $engineering', () {
      final v = fixtureView(l10n, spectrum: spectrum, engineering: engineering);
      final texts = draw(v).texts;
      for (final text in [
        v.header.ident,
        v.header.mode,
        v.header.components.label,
        v.header.sampling,
        v.header.watermark,
        '${v.header.stationName}  ·  ${v.header.coords}',
        v.header.status.label,
        v.header.span,
        for (final c in v.cards) ...[c.title, c.badge, c.primary, c.sub],
        v.response.heading,
        for (final option in v.response.options)
          if (option.id == v.response.mode) option.label,
        for (final tab in v.engineering.tabs)
          if (tab.id == v.engineering.tab) tab.label,
        for (final band
            in v.engineering.lpgmBands ?? const <LpgmBandView>[]) ...[
          band.label,
          '${band.cls}',
          band.value,
        ],
        v.peaks.title,
        ...v.peaks.columns,
        for (final row in v.peaks.rows) ...[row.label, ...row.values],
        v.metrics.title,
        for (final item in v.metrics.items) ...[item.key, item.value],
        v.durations.title,
        for (final d in v.durations.items) ...[d.level, d.cwa, d.jma],
        v.responses.title,
        ?v.responses.deconv,
        ...v.responses.columns,
        for (final r in v.responses.rows) ...[
          r.axis,
          r.nslc,
          r.status,
          r.file,
          r.epoch,
          r.units,
          r.sensitivity,
          ?r.temporary,
        ],
        for (final panel in [
          ...v.waveforms,
          ...v.amplitudes,
          v.fourier,
          v.response.panel,
          v.engineering.panel,
        ]) ...[panel.title, panel.meta, panel.yTitle],
      ]) {
        expect(texts, contains(text));
      }
    });
  }

  test('draws the chosen spectrum and tab only', () {
    final sv = draw(fixtureView(l10n)).texts;
    expect(sv, contains(l10n.analysisSvTitle));
    expect(sv, isNot(contains(l10n.analysisSaTitle)));
    expect(sv, isNot(contains(l10n.analysisHvsrTitle)));
    final sa = draw(
      fixtureView(
        l10n,
        spectrum: ResponseSpectrumMode.sa,
        engineering: EngineeringTab.husid,
      ),
    ).texts;
    expect(sa, contains(l10n.analysisSaTitle));
    expect(sa, isNot(contains(l10n.analysisSvTitle)));
    expect(sa, isNot(contains('1s')));
  });

  test('cuts no text of a card, in any language', () async {
    for (final language in AppLanguage.values) {
      final l10n = await AppLocalizations.delegate.load(language.locale);
      for (final report in [fixtureReport(), fixtureReport(strongAnalysis)]) {
        final v = fixtureView(l10n, report: report);
        expect(v.cards, hasLength(6));
        final pen = draw(v);
        for (final card in v.cards) {
          for (final text in [card.title, card.badge, card.primary, card.sub]) {
            final line = pen.drawn.firstWhere((line) => line.text == text);
            expect(
              likelyWidth(text, line.style.fontSize!),
              lessThanOrEqualTo(pen.rooms[text]!),
              reason: '${language.name}: $text',
            );
          }
        }
      }
    }
  });

  test('says when the numbers were not calibrated', () {
    final report = fixtureReport().copyWith(calibrated: false);
    final pen = draw(fixtureView(l10n, report: report));
    expect(pen.texts, contains(l10n.analysisStatusUncalibrated));
    expect(pen.texts, isNot(contains(l10n.analysisStatusCalibrated)));
  });

  test('paints the colours of the levels', () {
    final v = fixtureView(l10n);
    final pen = draw(v);
    for (final style in [
      for (final card in v.cards) ?card.style,
      for (final item in v.durations.items) item.style,
      for (final band in v.engineering.lpgmBands!) band.style,
    ]) {
      expect(pen.used, contains(style.bg));
      expect(
        pen.drawn.map((line) => line.style.color!.toARGB32()),
        contains(style.fg),
      );
    }
  });

  test('draws everything inside the picture, whatever the warnings say', () {
    final report = fixtureReport(strongAnalysis).copyWith(
      warnings: [for (var i = 0; i < 9; i++) 'a warning that is long $i'],
      stationName: 'A station with a very long name ' * 8,
    );
    for (final line in draw(fixtureView(l10n, report: report)).drawn) {
      // The charts' texts are in their own coordinates, inside theirs.
      expect(line.rect.right, lessThanOrEqualTo(2400), reason: line.text);
    }
  });

  testWidgets('is a PNG of 2400 × 1760 in the chosen theme', (tester) async {
    await tester.runAsync(() async {
      for (final (theme, colors) in [
        (ReportTheme.dark, QnColors.dark),
        (ReportTheme.light, QnColors.light),
      ]) {
        final png = await renderAnalysisShare(fixtureView(l10n), theme: theme);
        final codec = await ui.instantiateImageCodec(png);
        final image = (await codec.getNextFrame()).image;
        expect((image.width, image.height), (2400, 1760));
        final data = (await image.toByteData())!;
        final argb = colors.background.toARGB32();
        expect(data.getUint32(0), (argb & 0xFFFFFF) << 8 | 0xFF);
      }
    });
  });

  test('is named after the station, the time and the theme', () {
    final v = fixtureView(l10n);
    expect(
      analysisFileName(v, ReportTheme.light),
      '${v.header.fileStem}_light.png',
    );
  });
}
