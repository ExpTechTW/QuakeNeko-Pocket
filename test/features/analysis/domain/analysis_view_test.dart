import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/core/display/significant.dart';
import 'package:quakeneko_pocket/core/engine/model/analysis.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';

import '../analysis_fixtures.dart';

final l10n = AppLocalizationsEn();

String clock(double t) => localClock(fixtureStart + t, fixtureOffset);
String stamp(double epoch) => localStamp(epoch, fixtureOffset);

AnalysisView view({
  GroundMotionAnalysis? analysis,
  ResponseSpectrumMode spectrum = ResponseSpectrumMode.sv,
  EngineeringTab engineering = EngineeringTab.lpgm,
}) => fixtureView(
  l10n,
  report: fixtureReport(analysis),
  spectrum: spectrum,
  engineering: engineering,
);

void main() {
  test('names the station, its position, span and sampling', () {
    final header = view().header;
    expect(header.ident, 'TW.ABCD.10.HN');
    expect(analysisIdent(net: 'TW', sta: 'X', loc: '', band: 'BH'), 'TW.X.BH');
    expect(header.coords, '23.500°N, 121.250°E');
    expect(header.span, '${stamp(fixtureStart)} ~ ${clock(10)} (UTC+8)');
    expect(header.sampling, '100 Hz · 10 s · 1,000 samples');
    expect(header.mode, l10n.analysisCalAuto);
    expect(header.status, (
      label: l10n.analysisStatusCalibrated,
      tone: Tone.ok,
    ));
    expect(header.components, (label: l10n.analysisBadge3comp, tone: Tone.ok));
    expect(
      header.fileStem,
      matches(RegExp(r'^QuakeNeko_Analysis_TW_ABCD_10_HN_\d{8}_\d{6}$')),
    );

    AnalysisHeader of(ChannelAnalysisReport report) =>
        fixtureView(l10n, report: report).header;
    expect(
      of(fixtureReport().copyWith(lat: -33.9, lon: -70.6)).coords,
      '33.900°S, 70.600°W',
    );
    expect(of(fixtureReport().copyWith(lat: null)).coords, isNull);
  });

  test('never calls an analysis without a response calibrated', () {
    final header = fixtureView(
      l10n,
      report: fixtureReport().copyWith(
        calibrated: false,
        calibrationMode: CalibrationMode.gdms,
        warnings: ['a', 'b'],
      ),
    ).header;
    expect(header.status, (
      label: l10n.analysisStatusUncalibrated,
      tone: Tone.warn,
    ));
    expect(header.mode, l10n.analysisCalGdms);
    expect(header.warnings, ['a', 'b']);
  });

  test('colours every intensity card from the shared scale palette', () {
    final cards = view().cards;
    expect(
      [for (final c in cards) c.id],
      [
        'cwa', 'cwa_old', 'jma', 'lpgm', 'csis', 'mmi', //
      ],
    );
    final [cwa, cwaOld, jma, lpgm, csis, mmi] = cards;
    expect((cwa.badge, cwa.primary, cwa.sub), ('3', '3.4', 'PGA 12.35 gal'));
    expect(cwa.style, intensityStepStyle('3'));
    expect(cwaOld.title, l10n.analysisScaleCwaOld);
    expect((cwaOld.badge, cwaOld.primary), ('3', '2.9'));
    expect(cwaOld.style, cwaOldStyle(3));
    expect(cwaOld.sub, l10n.analysisPgaSingleAxis(pga: '12.90'));
    expect((jma.primary, jma.sub), ('2.9', 'a₀.₃ = 9.877 gal'));
    expect((lpgm.badge, lpgm.primary), ('1', '6.200 cm/s'));
    expect(lpgm.style, lpgmClassStyle(1));
    expect(
      (csis.badge, csis.primary, csis.sub),
      ('IV', '4.2 (4)', 'PGA 0.1230 m/s²'),
    );
    expect(csis.style, romanLevelStyle(4));
    expect(
      (mmi.badge, mmi.primary, mmi.sub),
      ('IV', '3.6', 'PGA 3.8 / PGV 3.4'),
    );

    final strong = view(analysis: strongAnalysis).cards;
    expect(strong[0].style, intensityStepStyle('5-'));
    expect(strong[0].sub, 'PGV 123.5 cm/s');
    // The old scale stays on PGA: its class 6 has the new scale's 6- colour.
    expect((strong[1].badge, strong[1].primary), ('6', '5.6'));
    expect(strong[1].style, intensityStepStyle('6-'));
    expect(
      (strong[4].badge, strong[4].style, strong[4].primary),
      (dash, null, l10n.analysisRateTooLow),
    );
  });

  test('decides the class bands, axes and peaks of the amplitude panels', () {
    final [pga, pgv, jma] = view().amplitudes;
    // Classes 1–4 on PGA: no class-0 band and no untinted band above.
    expect(pga.bands, cwaPgaBands);
    expect(
      [for (final b in cwaPgaBands) (b.lo, b.hi, b.label)],
      [(0.8, 2.5, '1'), (2.5, 8.0, '2'), (8.0, 25.0, '3'), (25.0, 80.0, '4')],
    );
    for (final band in [...cwaPgaBands, ...cwaPgvBands, ...jmaBands]) {
      expect(band.style, intensityStepStyle(band.label));
      expect(band.label, isNot('0'));
    }
    expect([for (final b in jmaBands) b.label], intensitySteps.skip(1));
    expect(pga.yMax, niceMax(12.3456 * 1.15));
    expect(pga.yTitle, 'PGA (gal)');
    expect(pga.peak, (
      x: 4.2,
      y: 12.3456,
      label: 'PGA 12.35 gal · ${clock(4.2)}',
      color: CurveColor.trace,
    ));
    expect(
      pga.meta,
      'TW.ABCD.10.HN · HNN/HNE/HNZ · pre_filt 0.01/0.02–40/45 Hz · '
      'Window ${clock(0)}–${clock(10)} (10 s)',
    );
    // PGA under 80 gal: no PGV classes, and the note says why.
    expect(pgv.bands, isEmpty);
    expect(pgv.note, l10n.analysisPgvNoteUnder80);
    expect(pgv.peak?.label, 'PGV 0.8123 cm/s · ${clock(4.6)}');
    // The JMA axis stops a class above the peak; its ticks are whole.
    expect((jma.yMax, jma.integerTicks, jma.unit), (4, true, ''));
    expect(jma.yTitle, l10n.analysisAxisJmaIntensity);
    expect(jma.bands, jmaBands);
    expect(jma.peak, (
      x: 30 * 0.2,
      y: 2.98,
      label: 'JMA 2.9 [3] · ${clock(6)}',
      color: CurveColor.trace,
    ));

    final strong = view(analysis: strongAnalysis).amplitudes[1];
    expect((strong.bands, strong.note), (cwaPgvBands, null));
    final top = fixtureAnalysis.copyWith(
      jmaRtPlot: fixtureAnalysis.jmaRtPlot.copyWith(
        values: range(51, (_) => 6.8),
      ),
    );
    expect(view(analysis: top).amplitudes[2].yMax, 7);
  });

  test('puts the waveforms on one symmetric scale per panel', () {
    final waveforms = view().waveforms;
    expect(
      [for (final p in waveforms) (p.id, p.yTitle)],
      [
        ('acc', '${l10n.analysisAcc} (gal)'),
        ('vel', '${l10n.analysisVel} (cm/s)'),
        ('disp', '${l10n.analysisDisp} (cm)'),
      ],
    );
    final acc = waveforms.first;
    expect(
      [for (final r in acc.rows) (r.label, r.color)],
      [('NS', CurveColor.ns), ('EW', CurveColor.ew), ('UD', CurveColor.ud)],
    );
    final plot = fixtureAnalysis.accPlot;
    final peak = plot.ns.map((v) => v.abs()).reduce(math.max);
    final at = plot.ns.indexWhere((v) => v.abs() == peak);
    expect(acc.yLimit, niceMax(peak * 1.1));
    expect(acc.rows.first.peak, (
      x: plot.tS[at],
      y: plot.ns[at],
      label: 'NS ${formatSignificant(peak)} gal · ${clock(plot.tS[at])}',
      color: CurveColor.ns,
    ));
    expect(acc.time, (
      startEpoch: fixtureStart,
      durationS: 10,
      offsetSeconds: fixtureOffset,
    ));
    final flat = fixtureAnalysis.copyWith(
      velPlot: fixtureAnalysis.velPlot.copyWith(ud: range(51, (_) => 0)),
    );
    expect(view(analysis: flat).waveforms[1].rows[2].peak, isNull);
  });

  test('lists the channels in order, the filter only when deconvolved', () {
    expect(
      analysisChannels([
        (axis: 'UD', nslc: 'TW.A..HHZ'),
        (axis: 'E', nslc: 'TW.A..HHE'),
        (axis: 'NS', nslc: 'TW.A..HHN'),
      ]),
      'HHN/HHE/HHZ',
    );
    expect(analysisChannels(const []), '');
    expect(
      analysisFilter([fixtureComponent('UD')]),
      'pre_filt 0.01/0.02–40/45 Hz',
    );
    expect(
      analysisFilter([
        fixtureComponent(
          'NS',
          status: CalibrationStatus.gdms,
          format: 'GDMS 1e4 counts/gal',
        ),
        fixtureComponent('EW', format: 'Pre-calibrated (gal)'),
        fixtureComponent(
          'UD',
          status: CalibrationStatus.missing,
          calibrated: false,
        ),
      ]),
      isNull,
    );
    final gdms = fixtureView(
      l10n,
      report: fixtureReport().copyWith(
        calibrationMode: CalibrationMode.gdms,
        components: [
          fixtureComponent(
            'UD',
            status: CalibrationStatus.gdms,
            format: 'GDMS 1e4 counts/gal',
          ),
        ],
      ),
    );
    expect(
      gdms.waveforms.first.meta,
      'TW.ABCD.10.HN · HNZ · Window ${clock(0)}–${clock(10)} (10 s)',
    );
  });

  test('shows the response spectrum chosen, its horizontal peak labelled', () {
    final rs = fixtureAnalysis.responseSpectra;
    final sv = view().response;
    expect((sv.mode, sv.panel.id), (ResponseSpectrumMode.sv, 'sv'));
    expect(sv.panel.title, l10n.analysisSvTitle);
    expect((sv.panel.yTitle, sv.panel.xTitle), ('Sv (cm/s)', l10n.axisPeriodS));
    expect(sv.panel.meta, contains('Damping h = 5%'));
    expect(
      [for (final c in sv.panel.curves) c.values],
      [rs.svNs, rs.svEw, rs.svUd, rs.svH],
    );
    expect([for (final c in sv.panel.curves) c.width], [1.5, 1.5, 1.5, 2]);
    final peak = curvePeak(rs.periodsS, rs.svH, xMin: 0.05, xMax: 20)!;
    expect(sv.panel.peak, (
      x: peak.x,
      y: peak.y,
      label:
          '${l10n.analysisHorizontal} ${formatSignificant(peak.y)} cm/s · '
          '${formatPlain(peak.x)} s',
      color: CurveColor.horizontal,
    ));

    final sa = view(spectrum: ResponseSpectrumMode.sa).response.panel;
    expect((sa.id, sa.title), ('sa', l10n.analysisSaTitle));
    expect(sa.yTitle, 'Sa (gal)');
    expect(sa.curves[3].values, rs.saHGal);
    expect(sa.peak?.label, matches(RegExp(r' gal · [\d.]+ s$')));
  });

  test("labels the Fourier spectra's highest component at its frequency", () {
    final f = view().fourier;
    expect(f.yTitle, '${l10n.analysisAxisFourierAmplitude} (cm/s)');
    expect(f.xTitle, l10n.axisFrequencyHz);
    expect(f.meta, contains(l10n.analysisParzenSmoothing));
    expect([for (final c in f.curves) c.label], ['NS', 'EW', 'UD']);
    final fourier = fixtureAnalysis.fourier;
    final peak = curvePeak(fourier.freqHz, fourier.ns, xMin: 0.1, xMax: 40)!;
    expect(f.peak, (
      x: peak.x,
      y: peak.y,
      label: 'NS ${formatSignificant(peak.y)} cm/s · ${formatPlain(peak.x)} Hz',
      color: CurveColor.ns,
    ));
    expect(curvePeak([1, 2], [0, -1], xMin: 0, xMax: 10), isNull);
  });

  test('shows the long-period panel and its period bands', () {
    final engineering = view().engineering;
    expect(
      [for (final b in engineering.lpgmBands!) (b.label, b.cls, b.value)],
      [
        ('1s', 1, '6.200'),
        ('2s', 0, '3.100'),
        ('3s', 0, '2.070'),
        ('4s', 0, '1.550'),
        ('5s', 0, '1.240'),
        ('6s', 0, '1.030'),
        ('7s', 0, '0.8860'),
      ],
    );
    expect(engineering.lpgmBands!.first.style, lpgmClassStyle(1));
    final panel = engineering.panel as LpgmPanel;
    expect(panel.title, '${l10n.analysisScaleLpgm} Sva (1.6–7.8 s)');
    expect(panel.meta, contains('Damping h = 5%'));
    expect(
      [for (final b in panel.bands) (b.lo, b.label, b.style)],
      [
        (5, '1', lpgmClassStyle(1)),
        (15, '2', lpgmClassStyle(2)),
        (50, '3', lpgmClassStyle(3)),
        (100, '4', lpgmClassStyle(4)),
      ],
    );
    expect(panel.peak, (
      x: 1.6,
      y: 6.2 / 1.6,
      label: 'Sva 3.875 cm/s · 1.6 s · Class 1',
      color: CurveColor.trace,
    ));
    expect(panel.yMax, 20);
  });

  test('marks the site frequency, or says why there is none', () {
    final engineering = view(engineering: EngineeringTab.hvsr).engineering;
    expect(engineering.lpgmBands, isNull);
    final panel = engineering.panel as SpectrumPanel;
    expect((panel.id, panel.yLog, panel.yTitle), ('hvsr', false, 'H/V'));
    expect(panel.reference, (x: 2.5, label: 'f₀ = 2.500 Hz · A₀ = 3.100'));
    expect(panel.peak, (x: 2.5, y: 3.1, label: '', color: CurveColor.trace));
    expect(panel.note, isNull);

    final single = fixtureAnalysis.copyWith(
      engineering: fixtureAnalysis.engineering.copyWith(
        hvsrF0Hz: null,
        hvsrA0: null,
      ),
    );
    final without =
        view(
              analysis: single,
              engineering: EngineeringTab.hvsr,
            ).engineering.panel
            as SpectrumPanel;
    expect((without.reference, without.peak), (null, null));
    expect(without.note, l10n.analysisHvsrNeed3comp);
  });

  test('bounds the significant duration on the Husid panel', () {
    final panel =
        view(engineering: EngineeringTab.husid).engineering.panel as HusidPanel;
    expect(panel.title, l10n.analysisHusidTitle);
    expect(panel.yTitle, l10n.analysisAxisAriasPercent);
    expect(panel.marks, [
      (t: 3.5, label: 'D₅ ${clock(3.5)}'),
      (t: 5.0, label: 'D₇₅ ${clock(5)}'),
      (t: 6.71, label: 'D₉₅ ${clock(6.71)}'),
    ]);
    expect(panel.span, (t0: 3.5, t1: 6.71, label: 'D₅₋₉₅ = 3.210 s'));
    expect(panel.meta, contains('Iₐ = ${formatSignificant(0.0012345)} m/s'));

    final quiet = fixtureAnalysis.copyWith(
      engineering: fixtureAnalysis.engineering.copyWith(d5To95S: 0),
    );
    final empty =
        view(
              analysis: quiet,
              engineering: EngineeringTab.husid,
            ).engineering.panel
            as HusidPanel;
    expect(empty.marks, isEmpty);
    expect(empty.span, isNull);
  });

  test('lists peaks, metrics and durations with four significant digits', () {
    final v = view();
    expect(v.peaks.columns, [
      l10n.analysisColStandard,
      'NS',
      'EW',
      'UD',
      l10n.analysisColVector,
    ]);
    expect(
      [for (final r in v.peaks.rows) r.label],
      [
        'CWA PGA (gal)',
        'CWA PGV (cm/s)',
        'CWA PGD (cm)',
        'JMA / NIED PGA (gal)',
        'JMA / NIED PGV (cm/s)',
        'JMA PGD (cm)',
        'CSIS PGA (m/s²)',
        'CSIS PGV (m/s)',
      ],
    );
    expect(v.peaks.rows.first.values, ['12.35', '10.50', '4.250', '12.35']);
    expect(v.peaks.rows[2].values[2], '0.0009391');
    expect(view(analysis: strongAnalysis).peaks.rows, hasLength(6));

    expect(
      v.metrics.items,
      containsAll([
        (key: 'CAV', value: '45.68 cm/s (0.04657 g·s)'),
        // Zero is `0`, never `0.00`.
        (key: '${l10n.analysisBracketedDuration} ≥ 0.05g', value: '0 s'),
        (key: 'HVSR f₀ / A₀', value: '2.500 Hz / 3.100'),
      ]),
    );
    expect(v.durations.items, hasLength(10));
    expect(v.durations.items.first, (
      level: '0',
      style: intensityStepStyle('0'),
      cwa: 'CWA 10.00 s',
      jma: 'JMA 9.500 s',
    ));
    expect(v.durations.items.last.style, intensityStepStyle('7'));
  });

  test('audits the responses applied, without the absent axis', () {
    final responses = view().responses;
    expect(
      responses.deconv,
      'pre_filt = [0.01, 0.02, 40, 45] Hz · water_level = 60 dB',
    );
    expect([for (final r in responses.rows) r.axis], ['NS', 'EW', 'UD']);
    final [ns, ew, ud] = responses.rows;
    final since = stamp(fixtureStart - 86400 * 400);
    expect(ns.epoch, '$since ~ ${l10n.responsesEpochOpen}');
    expect(ud.epoch, '$since ~ ${stamp(fixtureStart + 86400)}');
    expect((ns.sensitivity, ud.sensitivity), ('4.200e+5', '1235'));
    expect(
      (ns.temporary, ew.temporary),
      (null, l10n.responsesTemporaryResponse),
    );
    expect(ns.file, 'RESP.TW.ABCD.10.HN (RESP, 3 stages)');
    expect((ns.status, ns.tone), ('matched', Tone.ok));
  });

  test('formats intensities and settings as the scales do', () {
    expect(floor1(4.48), '4.4');
    expect(floor1(4.499999), '4.5');
    expect(floor1(double.nan), dash);
    expect(
      [
        for (final v in [0.01, 45.0, 119.99, 12345.0]) formatPlain(v),
      ],
      ['0.01', '45', '120', '12345'],
    );
    expect(niceMax(13), 20);
    expect(niceMax(0), 1);
    expect(
      spectrumRange(
        [1, 10, 100],
        [
          [5, 50, 1e-9],
        ],
        xMin: 1,
        xMax: 10,
        log: true,
      ),
      (lo: 1.0, hi: 100.0),
    );
  });
}
