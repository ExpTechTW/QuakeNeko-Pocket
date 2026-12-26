/// The one place that decides what an analysis reads as. Port of the desktop's
/// `analysisView.ts`.
///
/// Every label, number, unit, scale colour, axis range, and which rows and
/// panels exist, is derived here once from the engine's analysis. The page and
/// the share image only lay it out, so they cannot say different things.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/core/display/significant.dart';
import 'package:quakeneko_pocket/core/engine/model/analysis.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_panels.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

export 'package:quakeneko_pocket/features/analysis/domain/analysis_panels.dart';

/// `NET.STA[.LOC].BAND`, the instrument as the page names it.
String analysisIdent({
  required String net,
  required String sta,
  required String loc,
  required String band,
}) => [net, sta, if (loc.isNotEmpty) loc, band].join('.');

/// An intensity cut, not rounded, to one decimal, as JMA publishes it and as
/// the engine takes its class: 4.48 reads `4.4`.
String floor1(double value) => value.isFinite
    ? (((value * 100 + 0.5).floor() / 10).floor() / 10).toStringAsFixed(1)
    : dash;

/// A setting or axis value with up to four significant digits and no trailing
/// zeros: `0.01`, `45`, `2.5`.
String formatPlain(double value) {
  final text = formatSignificant(value);
  return text.contains('.') ? text.replaceFirst(RegExp(r'\.?0+$'), '') : text;
}

double _log10(double value) => math.log(value) / math.ln10;

double _pow10(int exponent) => math.pow(10.0, exponent).toDouble();

/// A chart's round upper limit at or above [value]: 1.2, 2, 2.5, 5 or 10 times
/// a power of ten.
double niceMax(double value) {
  if (!value.isFinite || value <= 0) return 1;
  final magnitude = _pow10(_log10(value).floor());
  final norm = value / magnitude;
  return const [
        1.2,
        2.0,
        2.5,
        5.0,
      ].firstWhere((step) => norm <= step, orElse: () => 10) *
      magnitude;
}

ClassBand _step(double lo, double hi, String label) =>
    (lo: lo, hi: hi, label: label, style: intensityStepStyle(label));

ClassBand _long(double lo, double hi, int level) =>
    (lo: lo, hi: hi, label: '$level', style: lpgmClassStyle(level));

/// CWA 2020 PGA classes 1–4, gal. From 80 gal the class is read from PGV, so
/// the PGA chart's classes stop there.
final List<ClassBand> cwaPgaBands = List.unmodifiable([
  _step(0.8, 2.5, '1'),
  _step(2.5, 8, '2'),
  _step(8, 25, '3'),
  _step(25, 80, '4'),
]);

/// CWA 2020 PGV classes, cm/s, used once PGA reaches 80 gal.
final List<ClassBand> cwaPgvBands = List.unmodifiable([
  _step(0, 15, '4'),
  _step(15, 30, '5-'),
  _step(30, 50, '5+'),
  _step(50, 80, '6-'),
  _step(80, 140, '6+'),
  _step(140, double.infinity, '7'),
]);

/// JMA instrumental intensity classes 1–7.
final List<ClassBand> jmaBands = List.unmodifiable([
  _step(0.5, 1.5, '1'),
  _step(1.5, 2.5, '2'),
  _step(2.5, 3.5, '3'),
  _step(3.5, 4.5, '4'),
  _step(4.5, 5, '5-'),
  _step(5, 5.5, '5+'),
  _step(5.5, 6, '6-'),
  _step(6, 6.5, '6+'),
  _step(6.5, double.infinity, '7'),
]);

/// JMA long-period classes 1–4, Sva in cm/s.
final List<ClassBand> lpgmBands = List.unmodifiable([
  _long(5, 15, 1),
  _long(15, 50, 2),
  _long(50, 100, 3),
  _long(100, double.infinity, 4),
]);

/// NS, EW, UD; `1`, `2`, `3` for a sensor that is not oriented.
const List<String> _axisOrder = ['N', '1', 'E', '2', 'Z', '3'];

/// The channels the analysis read, in NS, EW, UD order: `HNN/HNE/HNZ`.
String analysisChannels(Iterable<({String axis, String nslc})> components) {
  int rank(String axis) {
    // The engine names an axis `EW`, `NS` or `UD`; a file may name its letter.
    final key = switch (axis.toUpperCase()) {
      'NS' => 'N',
      'EW' => 'E',
      'UD' => 'Z',
      final other => other,
    };
    final index = _axisOrder.indexOf(key);
    return index < 0 ? _axisOrder.length : index;
  }

  final ordered = components.toList();
  // Ties keep their order; `List.sort` alone does not promise that.
  final indexed = [
    for (final (index, c) in ordered.indexed) (rank(c.axis), index, c.nslc),
  ]..sort((a, b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2);
  return [
    for (final (_, _, nslc) in indexed)
      if (nslc.split('.').last case final code when code.isNotEmpty) code,
  ].join('/');
}

/// The deconvolution's pre-filter, `pre_filt 0.01/0.02–40/45 Hz`, when a
/// response was removed. Data that came calibrated (GDMS, a header in gal) is
/// only scaled and has none.
String? analysisFilter(Iterable<ComponentCalibrationInfo> components) {
  for (final c in components) {
    final removed =
        (c.status == CalibrationStatus.matched ||
            c.status == CalibrationStatus.fdsnPaz) &&
        !c.format.startsWith('Pre-calibrated');
    if (!removed) continue;
    final [f1, f2, f3, f4] = [for (final f in c.preFilt) formatPlain(f)];
    return 'pre_filt $f1/$f2–$f3/$f4 Hz';
  }
  return null;
}

String? _coords(double? lat, double? lon) => lat == null || lon == null
    ? null
    : '${lat.abs().toStringAsFixed(3)}°${lat >= 0 ? 'N' : 'S'}, '
          '${lon.abs().toStringAsFixed(3)}°${lon >= 0 ? 'E' : 'W'}';

/// A sensitivity with four significant digits, in powers of ten when it is very
/// large or small.
String _sensitivity(double? value) {
  if (value == null || !value.isFinite || value == 0) return dash;
  return value.abs() >= 1e5 || value.abs() < 1e-2
      ? value.toStringAsExponential(3)
      : formatSignificant(value);
}

/// `1,234,567`, as the desktop writes a sample count in every language.
String _grouped(int value) => '$value'.replaceAllMapped(
  RegExp(r'(\d)(?=(\d{3})+$)'),
  (match) => '${match[1]},',
);

/// The y range of a spectrum: what [curves] reach between [xMin] and [xMax].
({double lo, double hi}) spectrumRange(
  List<double> x,
  Iterable<List<double>> curves, {
  required double xMin,
  required double xMax,
  required bool log,
}) {
  var lo = double.infinity;
  var hi = double.negativeInfinity;
  for (final values in curves) {
    for (var i = 0; i < x.length && i < values.length; i++) {
      final value = values[i];
      if (x[i] < xMin || x[i] > xMax || !value.isFinite) continue;
      if (log ? value <= 0 : value < 0) continue;
      lo = math.min(lo, value);
      hi = math.max(hi, value);
    }
  }
  if (!lo.isFinite || !hi.isFinite || hi <= 0) {
    return (lo: log ? 1e-3 : 0, hi: 1);
  }
  if (!log) return (lo: 0, hi: niceMax(hi * 1.15));
  final bottom = _pow10(_log10(math.max(lo, hi * 1e-5)).floor());
  final top = _pow10(_log10(hi * 1.15).ceil());
  return (lo: bottom, hi: top > bottom ? top : bottom * 10);
}

SpectrumPanel _spectrum({
  required String id,
  required String title,
  required String meta,
  required String xTitle,
  required String yTitle,
  required List<double> x,
  required double xMin,
  required double xMax,
  required bool yLog,
  required List<SpectrumCurve> curves,
  required ChartPeak? peak,
  ({double x, String label})? reference,
  String? note,
}) {
  final range = spectrumRange(
    x,
    [for (final curve in curves) curve.values],
    xMin: xMin,
    xMax: xMax,
    log: yLog,
  );
  return SpectrumPanel(
    id: id,
    title: title,
    meta: meta,
    xTitle: xTitle,
    yTitle: yTitle,
    x: x,
    xMin: xMin,
    xMax: xMax,
    yLog: yLog,
    yLo: range.lo,
    yHi: range.hi,
    curves: curves,
    peak: peak,
    reference: reference,
    note: note,
  );
}

/// The highest point of [values] over [x] between [xMin] and [xMax], or null
/// when nothing there is above zero.
({double x, double y})? curvePeak(
  List<double> x,
  List<double> values, {
  double xMin = double.negativeInfinity,
  double xMax = double.infinity,
}) {
  ({double x, double y})? best;
  for (var i = 0; i < x.length && i < values.length; i++) {
    final value = values[i];
    if (x[i] < xMin || x[i] > xMax || !value.isFinite || value <= 0) continue;
    if (best == null || value > best.y) best = (x: x[i], y: value);
  }
  return best;
}

/// The highest curve's highest point, labelled `NS 3.210 cm/s · 2.5 Hz`; of
/// [only] when that is given.
ChartPeak? _spectrumPeak(
  List<double> x,
  List<SpectrumCurve> curves, {
  required double xMin,
  required double xMax,
  required String unit,
  required String xUnit,
  CurveColor? only,
}) {
  ChartPeak? best;
  for (final curve in curves) {
    if (only != null && curve.color != only) continue;
    final peak = curvePeak(x, curve.values, xMin: xMin, xMax: xMax);
    if (peak == null || (best != null && peak.y <= best.y)) continue;
    best = (
      x: peak.x,
      y: peak.y,
      label:
          '${curve.label} ${formatSignificant(peak.y)} $unit · '
          '${formatPlain(peak.x)} $xUnit',
      color: curve.color,
    );
  }
  return best;
}

/// The time and value of the largest absolute sample, or null when all are 0.
({double t, double value})? _absPeak(List<double> tS, List<double> values) {
  ({double t, double value})? best;
  for (var i = 0; i < values.length; i++) {
    final value = values[i];
    if (!value.isFinite || value == 0) continue;
    if (best == null || value.abs() > best.value.abs()) {
      best = (t: i < tS.length ? tS[i] : 0, value: value);
    }
  }
  return best;
}

List<IntensityCardView> _cards(
  GroundMotionAnalysis a,
  AppLocalizations l10n,
) => [
  (
    id: 'cwa',
    title: l10n.analysisScaleCwa,
    badge: a.cwa.classLabel,
    style: intensityStepStyle(a.cwa.classLabel),
    primary: floor1(a.cwa.intensity),
    sub: a.cwa.usesPgv
        ? 'PGV ${formatSignificant(a.cwa.pgvCmS)} cm/s'
        : 'PGA ${formatSignificant(a.cwa.pgaGal)} gal',
  ),
  (
    id: 'cwa_old',
    title: l10n.analysisScaleCwaOld,
    badge: a.cwaOld.classLabel,
    style: cwaOldStyle(int.tryParse(a.cwaOld.classLabel) ?? 0),
    primary: floor1(a.cwaOld.intensity),
    sub: l10n.analysisPgaSingleAxis(pga: formatSignificant(a.cwaOld.pgaGal)),
  ),
  (
    id: 'jma',
    title: l10n.analysisScaleJma,
    badge: a.jma.classLabel,
    style: intensityStepStyle(a.jma.classLabel),
    primary: floor1(a.jma.intensity),
    sub: 'a₀.₃ = ${formatSignificant(a.jma.featureAccGal)} gal',
  ),
  (
    id: 'lpgm',
    title: l10n.analysisScaleLpgm,
    badge: '${a.lpgm.classLevel}',
    style: lpgmClassStyle(a.lpgm.classLevel),
    primary: '${formatSignificant(a.lpgm.maxSvaCmS)} cm/s',
    sub: '1.6–7.8 s Sva',
  ),
  (
    id: 'csis',
    title: l10n.analysisScaleCsis,
    badge: a.csis.available ? a.csis.roman : dash,
    style: a.csis.available ? romanLevelStyle(a.csis.level) : null,
    primary: a.csis.available
        ? '${fixed(a.csis.intensity, 1)} (${a.csis.level})'
        : l10n.analysisRateTooLow,
    sub: a.csis.available
        ? 'PGA ${formatSignificant(a.csis.pgaMS2)} m/s²'
        : 'fs > 20 Hz',
  ),
  (
    id: 'mmi',
    title: l10n.analysisScaleMmi,
    badge: a.mmi.roman,
    style: romanLevelStyle(a.mmi.level),
    primary: fixed(a.mmi.intensity, 1),
    sub: 'PGA ${fixed(a.mmi.fromPga, 1)} / PGV ${fixed(a.mmi.fromPgv, 1)}',
  ),
];

/// The analysis as the page and the share image show it.
///
/// [analysis] is `report.analysis`, passed apart so that the caller has checked
/// it is there. [offsetSeconds] is the display zone.
AnalysisView buildAnalysisView(
  ChannelAnalysisReport report,
  GroundMotionAnalysis analysis, {
  required AnalysisUiState ui,
  required AppLocalizations l10n,
  required double offsetSeconds,
}) => _Builder(report, analysis, ui, l10n, offsetSeconds).build();

/// What every chart's lines and labels are made from.
final class _Builder {
  _Builder(this.report, this.a, this.ui, this.l10n, this.offset);

  final ChannelAnalysisReport report;
  final GroundMotionAnalysis a;
  final AnalysisUiState ui;
  final AppLocalizations l10n;
  final double offset;

  late final String ident = analysisIdent(
    net: report.net,
    sta: report.sta,
    loc: report.loc,
    band: report.band,
  );

  late final List<ComponentCalibrationInfo> components = [
    for (final c in report.components)
      if (c.status != CalibrationStatus.absent) c,
  ];

  late final List<String> source = [
    ident,
    if (analysisChannels([
          for (final c in components) (axis: c.axis, nslc: c.nslc),
        ])
        case final channels when channels.isNotEmpty)
      channels,
  ];

  late final String? filter = analysisFilter(components);

  late final String window = l10n.analysisMetaWindow(
    start: localClock(report.startEpoch, offset),
    end: localClock(report.startEpoch + a.durationS, offset),
    dur: formatPlain(a.durationS),
  );

  late final String damping = l10n.analysisMetaDamping(h: '5%');

  late final TimeAxis time = (
    startEpoch: report.startEpoch,
    durationS: a.durationS,
    offsetSeconds: offset,
  );

  /// The clock time of [t] seconds after the start.
  String clockAt(double t) => localClock(report.startEpoch + t, offset);

  String meta([List<String?> items = const []]) =>
      [...source, for (final item in items) ?item, window].join(' · ');

  AnalysisView build() => AnalysisView(
    header: _header(),
    cards: _cards(a, l10n),
    waveforms: [
      _triaxial('acc', l10n.analysisAcc, 'gal', a.accPlot),
      _triaxial('vel', l10n.analysisVel, 'cm/s', a.velPlot),
      _triaxial('disp', l10n.analysisDisp, 'cm', a.dispPlot),
    ],
    amplitudes: _amplitudes(),
    fourier: _fourier(),
    response: _response(),
    engineering: (
      tab: ui.engineering,
      tabs: [
        (id: EngineeringTab.lpgm, label: l10n.analysisTabLpgm),
        (id: EngineeringTab.hvsr, label: l10n.analysisTabHvsr),
        (id: EngineeringTab.husid, label: l10n.analysisTabHusid),
      ],
      panel: switch (ui.engineering) {
        EngineeringTab.lpgm => _lpgm(),
        EngineeringTab.hvsr => _hvsr(),
        EngineeringTab.husid => _husid(),
      },
      lpgmBands: ui.engineering == EngineeringTab.lpgm
          ? [for (final (i, value) in a.lpgm.svaByBand.indexed) _band(i, value)]
          : null,
    ),
    peaks: _peaks(),
    metrics: _metrics(),
    durations: (
      title: l10n.analysisDurationTableTitle,
      items: [
        for (final d in a.durations)
          (
            level: d.level,
            style: intensityStepStyle(d.level),
            cwa: 'CWA ${formatSignificant(d.cwaS)} s',
            jma: 'JMA ${formatSignificant(d.jmaS)} s',
          ),
      ],
    ),
    responses: _responses(),
  );

  LpgmBandView _band(int index, double value) {
    final classes = a.lpgm.classByBand;
    final cls = index < classes.length ? classes[index] : 0;
    return (
      label: '${index + 1}s',
      cls: cls,
      style: lpgmClassStyle(cls),
      value: formatSignificant(value),
    );
  }

  AnalysisHeader _header() {
    final stamp = localStamp(
      report.startEpoch,
      offset,
    ).replaceAll(RegExp('[-:]'), '').replaceFirst(' ', '_');
    return (
      ident: ident,
      stationName: report.stationName,
      coords: _coords(report.lat, report.lon),
      components: a.triaxial
          ? (label: l10n.analysisBadge3comp, tone: Tone.ok)
          : (label: l10n.analysisBadge1comp, tone: Tone.warn),
      sampling:
          '${formatPlain(a.sampleRate)} Hz · ${formatPlain(a.durationS)} s · '
          '${l10n.analysisSampleCount(n: _grouped(a.sampleCount))}',
      mode: switch (report.calibrationMode) {
        CalibrationMode.gdms => l10n.analysisCalGdms,
        CalibrationMode.auto => l10n.analysisCalAuto,
      },
      // An analysis that no response stands behind says so, even if the engine
      // sent one.
      status: report.calibrated
          ? (label: l10n.analysisStatusCalibrated, tone: Tone.ok)
          : (label: l10n.analysisStatusUncalibrated, tone: Tone.warn),
      span:
          '${localStamp(report.startEpoch, offset)} ~ '
          '${localClock(report.endEpoch, offset)} (${zoneLabel(offset)})',
      warnings: report.warnings,
      watermark: l10n.analysisShareWatermark,
      fileStem: 'QuakeNeko_Analysis_${ident.replaceAll('.', '_')}_$stamp',
    );
  }

  TriaxialPanel _triaxial(
    String id,
    String title,
    String unit,
    PlotSeries plot,
  ) {
    TriaxialRow row(String label, CurveColor color, List<double> values) {
      final peak = _absPeak(plot.tS, values);
      return (
        label: label,
        color: color,
        values: values,
        peak: peak == null
            ? null
            : (
                x: peak.t,
                y: peak.value,
                label:
                    '$label ${formatSignificant(peak.value.abs())} $unit · '
                    '${clockAt(peak.t)}',
                color: color,
              ),
      );
    }

    final rows = [
      row('NS', CurveColor.ns, plot.ns),
      row('EW', CurveColor.ew, plot.ew),
      row('UD', CurveColor.ud, plot.ud),
    ];
    final largest = rows.fold<double>(
      0,
      (most, row) => math.max(most, row.peak?.y.abs() ?? 0),
    );
    return TriaxialPanel(
      id: id,
      title: title,
      meta: meta([filter]),
      yTitle: '$title ($unit)',
      unit: unit,
      time: time,
      tS: plot.tS,
      rows: rows,
      yLimit: niceMax(largest * 1.1),
    );
  }

  List<AmplitudePanel> _amplitudes() {
    final cwa = a.cwa;
    final running = _absPeak(a.jmaRtPlot.tS, a.jmaRtPlot.values);
    return [
      _amplitude(
        id: 'pga',
        title: l10n.analysisPgaSeriesTitle,
        yTitle: 'PGA (gal)',
        unit: 'gal',
        series: a.pgaPlot,
        bands: cwaPgaBands,
        peak: (
          x: cwa.pgaTimeS,
          y: cwa.pgaGal,
          label:
              'PGA ${formatSignificant(cwa.pgaGal)} gal · '
              '${clockAt(cwa.pgaTimeS)}',
          color: CurveColor.trace,
        ),
      ),
      _amplitude(
        id: 'pgv',
        title: l10n.analysisPgvSeriesTitle,
        yTitle: 'PGV (cm/s)',
        unit: 'cm/s',
        series: a.pgvPlot,
        bands: cwa.usesPgv ? cwaPgvBands : const [],
        peak: (
          x: cwa.pgvTimeS,
          y: cwa.pgvCmS,
          label:
              'PGV ${formatSignificant(cwa.pgvCmS)} cm/s · '
              '${clockAt(cwa.pgvTimeS)}',
          color: CurveColor.trace,
        ),
        note: cwa.usesPgv ? null : l10n.analysisPgvNoteUnder80,
      ),
      _amplitude(
        id: 'jma',
        title: l10n.analysisJmaRtTitle,
        yTitle: l10n.analysisAxisJmaIntensity,
        unit: '',
        series: a.jmaRtPlot,
        bands: jmaBands,
        peak: running == null
            ? null
            : (
                x: running.t,
                y: running.value,
                label:
                    'JMA ${floor1(a.jma.intensity)} [${a.jma.classLabel}] · '
                    '${clockAt(running.t)}',
                color: CurveColor.trace,
              ),
        intensityMax: 7,
      ),
    ];
  }

  /// [peak] is what the label names. [intensityMax] makes it an intensity axis:
  /// whole-number ticks, from 0 to that or less.
  AmplitudePanel _amplitude({
    required String id,
    required String title,
    required String yTitle,
    required String unit,
    required ScalarSeries series,
    required List<ClassBand> bands,
    required ChartPeak? peak,
    double? intensityMax,
    String? note,
  }) {
    final top = series.values.fold<double>(
      peak?.y ?? 0,
      (most, value) => value.isFinite ? math.max(most, value) : most,
    );
    return AmplitudePanel(
      id: id,
      title: title,
      meta: meta([filter]),
      yTitle: yTitle,
      unit: unit,
      time: time,
      tS: series.tS,
      values: series.values,
      bands: bands,
      yMax: intensityMax == null
          ? niceMax(math.max(top, 1e-4) * 1.15)
          : math.min(intensityMax, math.max(3, (top + 0.5).ceilToDouble())),
      integerTicks: intensityMax != null,
      peak: peak != null && peak.y > 0 ? peak : null,
      note: note,
    );
  }

  SpectrumPanel _fourier() {
    const xMin = 0.1;
    final xMax = math.min(40, math.max(2, 0.4 * a.sampleRate)).toDouble();
    final curves = <SpectrumCurve>[
      (label: 'NS', values: a.fourier.ns, color: CurveColor.ns, width: 1.5),
      (label: 'EW', values: a.fourier.ew, color: CurveColor.ew, width: 1.5),
      (label: 'UD', values: a.fourier.ud, color: CurveColor.ud, width: 1.5),
    ];
    return _spectrum(
      id: 'fourier',
      title: l10n.analysisFourierTitle,
      meta: meta([filter, l10n.analysisParzenSmoothing]),
      xTitle: l10n.axisFrequencyHz,
      yTitle: '${l10n.analysisAxisFourierAmplitude} (cm/s)',
      x: a.fourier.freqHz,
      xMin: xMin,
      xMax: xMax,
      yLog: true,
      curves: curves,
      peak: _spectrumPeak(
        a.fourier.freqHz,
        curves,
        xMin: xMin,
        xMax: xMax,
        unit: 'cm/s',
        xUnit: 'Hz',
      ),
    );
  }

  ({
    String heading,
    ResponseSpectrumMode mode,
    List<({ResponseSpectrumMode id, String label})> options,
    SpectrumPanel panel,
  })
  _response() {
    const labels = {
      ResponseSpectrumMode.sv: 'Sv (cm/s)',
      ResponseSpectrumMode.sa: 'Sa (gal)',
    };
    const xMin = 0.05;
    const xMax = 20.0;
    final rs = a.responseSpectra;
    final sv = ui.spectrum == ResponseSpectrumMode.sv;
    final curves = <SpectrumCurve>[
      (
        label: 'NS',
        values: sv ? rs.svNs : rs.saNsGal,
        color: CurveColor.ns,
        width: 1.5,
      ),
      (
        label: 'EW',
        values: sv ? rs.svEw : rs.saEwGal,
        color: CurveColor.ew,
        width: 1.5,
      ),
      (
        label: 'UD',
        values: sv ? rs.svUd : rs.saUdGal,
        color: CurveColor.ud,
        width: 1.5,
      ),
      (
        label: l10n.analysisHorizontal,
        values: sv ? rs.svH : rs.saHGal,
        color: CurveColor.horizontal,
        width: 2,
      ),
    ];
    return (
      heading: l10n.analysisResponseSpectraHeading,
      mode: ui.spectrum,
      options: [
        for (final MapEntry(:key, :value) in labels.entries)
          (id: key, label: value),
      ],
      panel: _spectrum(
        id: ui.spectrum.name,
        title: sv ? l10n.analysisSvTitle : l10n.analysisSaTitle,
        meta: meta([filter, damping]),
        xTitle: l10n.axisPeriodS,
        yTitle: labels[ui.spectrum]!,
        x: rs.periodsS,
        xMin: xMin,
        xMax: xMax,
        yLog: true,
        curves: curves,
        peak: _spectrumPeak(
          rs.periodsS,
          curves,
          xMin: xMin,
          xMax: xMax,
          unit: sv ? 'cm/s' : 'gal',
          xUnit: 's',
          only: CurveColor.horizontal,
        ),
      ),
    );
  }

  SpectrumPanel _hvsr() {
    final f0 = a.engineering.hvsrF0Hz;
    final a0 = a.engineering.hvsrA0;
    final ratio = a0 == null ? '' : ' · A₀ = ${formatSignificant(a0)}';
    return _spectrum(
      id: 'hvsr',
      title: l10n.analysisHvsrTitle,
      meta: meta([l10n.analysisParzenSmoothing]),
      xTitle: l10n.axisFrequencyHz,
      yTitle: 'H/V',
      x: a.fourier.freqHz,
      xMin: 0.1,
      xMax: math.min(25, math.max(2, 0.4 * a.sampleRate)).toDouble(),
      yLog: false,
      curves: [
        (
          label: 'H/V',
          values: a.fourier.hvsr,
          color: CurveColor.trace,
          width: 1.5,
        ),
      ],
      peak: f0 == null || a0 == null
          ? null
          : (x: f0, y: a0, label: '', color: CurveColor.trace),
      reference: f0 == null
          ? null
          : (x: f0, label: 'f₀ = ${formatSignificant(f0)} Hz$ratio'),
      note: f0 == null ? l10n.analysisHvsrNeed3comp : null,
    );
  }

  HusidPanel _husid() {
    final eng = a.engineering;
    final known = eng.d5To95S > 0;
    return HusidPanel(
      id: 'husid',
      title: l10n.analysisHusidTitle,
      meta: meta(['Iₐ = ${formatSignificant(eng.ariasTotalMS)} m/s']),
      yTitle: l10n.analysisAxisAriasPercent,
      time: time,
      tS: a.husidPlot.tS,
      values: a.husidPlot.values,
      marks: [
        if (known)
          for (final (name, at) in [
            ('D₅', eng.t5S),
            ('D₇₅', eng.t75S),
            ('D₉₅', eng.t95S),
          ])
            (t: at, label: '$name ${clockAt(at)}'),
      ],
      span: known
          ? (
              t0: eng.t5S,
              t1: eng.t95S,
              label: 'D₅₋₉₅ = ${formatSignificant(eng.d5To95S)} s',
            )
          : null,
    );
  }

  LpgmPanel _lpgm() {
    final peak = curvePeak(a.lpgm.periodsS, a.lpgm.svaCmS);
    return LpgmPanel(
      id: 'lpgm',
      title: '${l10n.analysisScaleLpgm} Sva (1.6–7.8 s)',
      meta: meta([damping]),
      xTitle: l10n.axisPeriodS,
      yTitle: 'Sva (cm/s)',
      unit: 'cm/s',
      periods: a.lpgm.periodsS,
      sva: a.lpgm.svaCmS,
      pMin: 1.6,
      pMax: 7.8,
      yMax: niceMax(math.max((peak?.y ?? 0) * 1.15, 16)),
      bands: lpgmBands,
      peak: peak == null
          ? null
          : (
              x: peak.x,
              y: peak.y,
              label:
                  'Sva ${formatSignificant(peak.y)} cm/s · '
                  '${formatPlain(peak.x)} s · '
                  '${l10n.analysisLpgmClass(n: a.lpgm.classLevel)}',
              color: CurveColor.trace,
            ),
    );
  }

  ({
    String title,
    List<String> columns,
    List<({String label, List<String> values})> rows,
  })
  _peaks() {
    ({String label, List<String> values}) row(
      String label,
      AxisPeaks peaks,
      double vector,
    ) => (
      label: label,
      values: [
        for (final value in [peaks.ns, peaks.ew, peaks.ud, vector])
          formatSignificant(value),
      ],
    );

    return (
      title: l10n.analysisGmTableTitle,
      columns: [
        l10n.analysisColStandard,
        'NS',
        'EW',
        'UD',
        l10n.analysisColVector,
      ],
      rows: [
        row('CWA PGA (gal)', a.cwa.maxAcc, a.cwa.pgaGal),
        row('CWA PGV (cm/s)', a.cwa.maxVel, a.cwa.pgvCmS),
        row('CWA PGD (cm)', a.cwa.maxDisp, a.cwa.pgdCm),
        row('JMA / NIED PGA (gal)', a.jma.maxAcc, a.jma.pgaGal),
        row('JMA / NIED PGV (cm/s)', a.jma.maxVel, a.jma.pgvCmS),
        row('JMA PGD (cm)', a.jma.maxDisp, a.jma.pgdCm),
        if (a.csis.available) ...[
          row('CSIS PGA (m/s²)', a.csis.maxAccMS2, a.csis.pgaMS2),
          row('CSIS PGV (m/s)', a.csis.maxVelMS, a.csis.pgvMS),
        ],
      ],
    );
  }

  ({String title, List<({String key, String value})> items}) _metrics() {
    const n = formatSignificant;
    final eng = a.engineering;
    final dominant = eng.dominantFreqHz;
    final f0 = eng.hvsrF0Hz;
    return (
      title: l10n.analysisEngTableTitle,
      items: [
        (key: l10n.analysisAriasIntensity, value: '${n(eng.ariasTotalMS)} m/s'),
        (key: 'CAV', value: '${n(eng.cavCmS)} cm/s (${n(eng.cavGS)} g·s)'),
        (
          key: 'D₅₋₉₅ / D₅₋₇₅',
          value: '${n(eng.d5To95S)} s / ${n(eng.d5To75S)} s',
        ),
        (key: l10n.analysisRmsAcc, value: '${n(eng.rmsAccGal)} gal'),
        (
          key: '${l10n.analysisBracketedDuration} ≥ 5 gal',
          value: '${n(eng.bracketed5GalS)} s',
        ),
        (
          key: '${l10n.analysisBracketedDuration} ≥ 0.05g',
          value: '${n(eng.bracketed005GS)} s',
        ),
        (
          key: '${l10n.analysisDominantFreq} (NS/EW/UD)',
          value: '${n(dominant.ns)} / ${n(dominant.ew)} / ${n(dominant.ud)} Hz',
        ),
        (
          key: 'HVSR f₀ / A₀',
          value: f0 == null ? dash : '${n(f0)} Hz / ${n(eng.hvsrA0 ?? 0)}',
        ),
      ],
    );
  }

  ({
    String title,
    String? deconv,
    List<String> columns,
    List<ResponseRowView> rows,
  })
  _responses() {
    final first = components.firstOrNull;
    return (
      title: l10n.analysisRespTableTitle,
      deconv: first == null
          ? null
          : l10n.analysisDeconvParams(
              preFilt: first.preFilt.map(formatPlain).join(', '),
              waterLevel: formatPlain(first.waterLevelDb),
            ),
      columns: [
        l10n.analysisRespColAxis,
        'NSLC',
        l10n.analysisRespColStatus,
        l10n.analysisRespColFile,
        l10n.analysisRespColEpoch,
        l10n.analysisRespColUnits,
        l10n.analysisRespColSensitivity,
      ],
      rows: [
        for (final c in components)
          (
            axis: c.axis,
            nslc: c.nslc,
            status: calibrationStatusText(c.status),
            tone: c.calibrated ? Tone.ok : Tone.warn,
            temporary: c.temporaryResponse
                ? l10n.responsesTemporaryResponse
                : null,
            file: c.sourceFile.isEmpty
                ? dash
                : l10n.analysisRespFileStages(
                    file: c.sourceFile,
                    format: c.format,
                    n: c.stageCount,
                  ),
            epoch: _epoch(c),
            units: c.inputUnits.isEmpty ? dash : c.inputUnits,
            sensitivity: _sensitivity(c.sensitivity),
          ),
      ],
    );
  }

  String _epoch(ComponentCalibrationInfo c) {
    String span(double start, double? end) =>
        '${localStamp(start, offset)} ~ '
        '${end == null ? l10n.responsesEpochOpen : localStamp(end, offset)}';

    if (c.epochStart case final start?) return span(start, c.epochEnd);
    if (c.availableEpochs.isEmpty) return dash;
    return c.availableEpochs
        .take(2)
        .map((epoch) => span(epoch.start, epoch.end))
        .join('; ');
  }
}

/// The engine's word for [status], as the desktop shows it.
String calibrationStatusText(CalibrationStatus status) =>
    status.wire.isEmpty ? dash : status.wire;
