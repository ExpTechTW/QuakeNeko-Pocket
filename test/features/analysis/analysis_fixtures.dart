/// One analysis with every field the page reads, as the desktop's tests have
/// it. The numbers are made up; no record is behind them.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/core/engine/model/analysis.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// UTC+8.
const double fixtureOffset = 8 * 3600;

/// When the record starts.
const double fixtureStart = 1765000000;

AxisPeaks peaks(double ns, double ew, double ud) =>
    AxisPeaks(ns: ns, ew: ew, ud: ud);

List<double> range(int n, double Function(int i) f) => [
  for (var i = 0; i < n; i++) f(i),
];

List<double> _logspace(double lo, double hi, int n) =>
    range(n, (i) => lo * math.pow(hi / lo, i / (n - 1)));

final List<double> _tS = range(51, (i) => i * 0.2);
final List<double> _freq = _logspace(0.05, 50, 40);
final List<double> _periods = _logspace(0.02, 20, 40);
final List<double> _lpgmPeriods = range(32, (i) => 1.6 + (i * 6.2) / 31);

PlotSeries _wave(double ns, double ew, double ud) {
  List<double> of(double amp, double phase) =>
      range(51, (i) => amp * math.sin(i / 3 + phase));
  return PlotSeries(tS: _tS, ns: of(ns, 0), ew: of(ew, 1), ud: of(ud, 2));
}

/// CWA 3, JMA 3, long-period class 1, CSIS and MMI IV.
final GroundMotionAnalysis fixtureAnalysis = GroundMotionAnalysis(
  sampleRate: 100,
  durationS: 10,
  sampleCount: 1000,
  triaxial: true,
  cwa: CwaAnalysis(
    intensity: 3.47,
    classLabel: '3',
    pgaGal: 12.3456,
    pgvCmS: 0.81234,
    pgdCm: 0.0512,
    pgaTimeS: 4.2,
    pgvTimeS: 4.6,
    pgdTimeS: 5,
    maxAcc: peaks(12.3456, 10.5, 4.25),
    maxVel: peaks(0.81234, 0.7, 0.3),
    maxDisp: peaks(0.0512, 0.04, 0.0009391),
    usesPgv: false,
  ),
  cwaOld: const CwaOldAnalysis(intensity: 2.921, classLabel: '3', pgaGal: 12.9),
  jma: JmaAnalysis(
    intensity: 2.98,
    classLabel: '3',
    featureAccGal: 9.87654,
    pgaGal: 12.9,
    pgvCmS: 0.85,
    pgdCm: 0.061,
    maxAcc: peaks(12.9, 11.1, 4.4),
    maxVel: peaks(0.85, 0.71, 0.31),
    maxDisp: peaks(0.061, 0.05, 0.002),
  ),
  lpgm: LpgmAnalysis(
    maxSvaCmS: 6.2,
    classLevel: 1,
    periodsS: _lpgmPeriods,
    svaCmS: [for (final p in _lpgmPeriods) 6.2 / p],
    svaByBand: const [6.2, 3.1, 2.07, 1.55, 1.24, 1.03, 0.886],
    classByBand: const [1, 0, 0, 0, 0, 0, 0],
  ),
  csis: CsisAnalysis(
    available: true,
    intensity: 4.21,
    level: 4,
    roman: 'IV',
    pgaMS2: 0.123,
    pgvMS: 0.0081,
    maxAccMS2: peaks(0.123, 0.105, 0.0425),
    maxVelMS: peaks(0.0081, 0.007, 0.003),
  ),
  nied: NiedAnalysis(
    pgaGal: 12.9,
    pgvCmS: 0.85,
    maxAcc: peaks(12.9, 11.1, 4.4),
    maxVel: peaks(0.85, 0.71, 0.31),
  ),
  mmi: const MmiAnalysis(
    intensity: 3.62,
    level: 4,
    roman: 'IV',
    fromPga: 3.8,
    fromPgv: 3.4,
  ),
  durations: [
    for (final (i, level) in intensitySteps.indexed)
      TierDuration(
        level: level,
        cwaS: math.max(0, 10 - i * 3.5),
        jmaS: math.max(0, 9.5 - i * 3.25),
      ),
  ],
  engineering: EngineeringMetrics(
    ariasTotalMS: 0.0012345,
    ariasAxisMS: peaks(0.0007, 0.0004, 0.0001),
    cavCmS: 45.678,
    cavGS: 0.04657,
    cavAxisCmS: peaks(20, 18, 7),
    d5To95S: 3.21,
    t5S: 3.5,
    t75S: 5,
    t95S: 6.71,
    d5To75S: 1.5,
    bracketed5GalS: 2.01,
    bracketed005GS: 0,
    rmsAccGal: 3.4567,
    dominantFreqHz: peaks(2.5, 3.1, 4),
    hvsrF0Hz: 2.5,
    hvsrA0: 3.1,
  ),
  accPlot: _wave(12, 10, 4),
  velPlot: _wave(0.8, 0.7, 0.3),
  dispPlot: _wave(0.05, 0.04, 0.01),
  pgaPlot: ScalarSeries(
    tS: _tS,
    values: range(51, (i) => i == 21 ? 12.3456 : i / 5),
  ),
  pgvPlot: ScalarSeries(
    tS: _tS,
    values: range(51, (i) => i == 23 ? 0.81234 : i / 100),
  ),
  jmaRtPlot: ScalarSeries(
    tS: _tS,
    values: range(51, (i) => math.min(2.98, i / 10)),
  ),
  husidPlot: ScalarSeries(tS: _tS, values: range(51, (i) => i / 50 * 100)),
  fourier: FourierData(
    freqHz: _freq,
    ns: [for (final f in _freq) 10 / (1 + f)],
    ew: [for (final f in _freq) 8 / (1 + f)],
    ud: [for (final f in _freq) 3 / (1 + f)],
    hvsr: [for (final f in _freq) 1 + 2 * math.exp(-math.pow(f - 2.5, 2))],
  ),
  responseSpectra: ResponseSpectraData(
    periodsS: _periods,
    svNs: [for (final p in _periods) 5 * p],
    svEw: [for (final p in _periods) 4 * p],
    svUd: [for (final p in _periods) 2 * p],
    svH: [for (final p in _periods) 4.5 * p],
    saNsGal: [for (final p in _periods) 30 / p],
    saEwGal: [for (final p in _periods) 25 / p],
    saUdGal: [for (final p in _periods) 10 / p],
    saHGal: [for (final p in _periods) 28 / p],
  ),
);

/// A shaken site: classes from PGV, a rate CSIS cannot use, the longest texts.
final GroundMotionAnalysis strongAnalysis = fixtureAnalysis.copyWith(
  cwa: fixtureAnalysis.cwa.copyWith(
    usesPgv: true,
    classLabel: '5-',
    intensity: 4.93,
    pgaGal: 123.4,
    pgvCmS: 123.456,
  ),
  csis: fixtureAnalysis.csis.copyWith(available: false),
  cwaOld: const CwaOldAnalysis(
    intensity: 5.654,
    classLabel: '6',
    pgaGal: 301.23,
  ),
  lpgm: fixtureAnalysis.lpgm.copyWith(maxSvaCmS: 1234.5, classLevel: 4),
  mmi: const MmiAnalysis(
    intensity: 8.4,
    level: 8,
    roman: 'VIII',
    fromPga: 10,
    fromPgv: 10,
  ),
);

/// A component whose response was removed.
ComponentCalibrationInfo fixtureComponent(
  String axis, {
  CalibrationStatus status = CalibrationStatus.matched,
  bool calibrated = true,
  String format = 'RESP',
  double? sensitivity = 4.2e5,
  double? epochStart = fixtureStart - 86400 * 400,
  double? epochEnd,
  List<ResponseEpochSpan> availableEpochs = const [],
  String note = '',
  bool temporary = false,
}) => ComponentCalibrationInfo(
  axis: axis,
  nslc: 'TW.ABCD.10.HN${const {'NS': 'N', 'EW': 'E', 'UD': 'Z'}[axis] ?? axis}',
  status: status,
  calibrated: calibrated,
  sourceFile: calibrated ? 'RESP.TW.ABCD.10.HN' : '',
  format: calibrated ? format : '',
  inputUnits: calibrated ? 'M/S**2' : '',
  sensitivity: sensitivity,
  stageCount: calibrated ? 3 : 0,
  epochStart: calibrated ? epochStart : null,
  epochEnd: epochEnd,
  preFilt: const [0.01, 0.02, 40, 45],
  waterLevelDb: 60,
  availableEpochs: availableEpochs,
  note: note,
  temporaryResponse: temporary,
);

/// The report of [analysis] at a station with three calibrated components.
ChannelAnalysisReport fixtureReport([
  GroundMotionAnalysis? analysis,
]) => ChannelAnalysisReport(
  requestedNslc: 'TW.ABCD.10.HNZ',
  net: 'TW',
  sta: 'ABCD',
  loc: '10',
  band: 'HN',
  stationName: 'Test Station',
  lat: 23.5,
  lon: 121.25,
  startEpoch: fixtureStart,
  endEpoch: fixtureStart + 10,
  calibrationMode: CalibrationMode.auto,
  calibrated: true,
  warnings: const [],
  components: [
    fixtureComponent('NS'),
    fixtureComponent('EW', temporary: true),
    fixtureComponent('UD', epochEnd: fixtureStart + 86400, sensitivity: 1234.5),
    fixtureComponent('X', status: CalibrationStatus.absent, calibrated: false),
  ],
  analysis: analysis ?? fixtureAnalysis,
);

/// A station whose response covers another time, or that has none.
final ChannelAnalysisReport uncalibratedReport = fixtureReport().copyWith(
  calibrated: false,
  analysis: null,
  warnings: const ['no response covers this time'],
  components: [
    fixtureComponent(
      'NS',
      status: CalibrationStatus.outOfRange,
      calibrated: false,
      availableEpochs: const [
        ResponseEpochSpan(
          start: 1500000000,
          end: 1600000000,
          sourceFile: 'RESP.OLD',
          format: 'RESP',
        ),
      ],
    ),
    fixtureComponent(
      'EW',
      status: CalibrationStatus.missing,
      calibrated: false,
    ),
    fixtureComponent(
      'UD',
      status: CalibrationStatus.error,
      calibrated: false,
      note: 'the response has no stage 0',
    ),
  ],
);

/// The view of [report], in the display zone UTC+8.
AnalysisView fixtureView(
  AppLocalizations l10n, {
  ChannelAnalysisReport? report,
  ResponseSpectrumMode spectrum = ResponseSpectrumMode.sv,
  EngineeringTab engineering = EngineeringTab.lpgm,
}) {
  final of = report ?? fixtureReport();
  return buildAnalysisView(
    of,
    of.analysis!,
    ui: AnalysisUiState(spectrum: spectrum, engineering: engineering),
    l10n: l10n,
    offsetSeconds: fixtureOffset,
  );
}
