/// Ground motion analysis of one station (`analyze_channel`).
///
/// Plot arrays are unboxed lists of equal length, indexed together.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'analysis.freezed.dart';

/// Where the calibration may take a response from.
enum CalibrationMode implements WireEnum {
  /// Every source, best first.
  auto('auto'),

  /// GDMS files only.
  gdms('gdms');

  const CalibrationMode(this.wire);

  @override
  final String wire;
}

/// How one component was calibrated. Each has its label.
enum CalibrationStatus implements WireEnum {
  /// Matched in the response library.
  matched('matched'),

  /// Poles and zeros of the station service.
  fdsnPaz('fdsn_paz'),

  /// A header the GDMS export calibrated.
  gdms('gdms'),

  /// There are epochs, none at this time.
  outOfRange('out_of_range'),

  /// No response.
  missing('missing'),

  /// The deconvolution failed.
  error('error'),

  /// The station has no such component.
  absent('absent'),

  /// A status this build has no label for.
  unknown('');

  const CalibrationStatus(this.wire);

  @override
  final String wire;
}

/// Calibration of one component.
@wireModel
abstract class ComponentCalibrationInfo with _$ComponentCalibrationInfo {
  /// [axis] is `EW`, `NS` or `UD`. [preFilt] are the four corners of the
  /// deconvolution's band, Hz. [note] is the engine's text.
  /// [temporaryResponse]: the epoch applied is a temporary one.
  const factory ComponentCalibrationInfo({
    required String axis,
    required String nslc,
    required CalibrationStatus status,
    required bool calibrated,
    required String sourceFile,
    required String format,
    required String inputUnits,
    required double? sensitivity,
    required int stageCount,
    required double? epochStart,
    required double? epochEnd,
    required List<double> preFilt,
    required double waterLevelDb,
    required List<ResponseEpochSpan> availableEpochs,
    required String note,
    required bool temporaryResponse,
  }) = _ComponentCalibrationInfo;

  /// Reads one component.
  factory ComponentCalibrationInfo.fromJson(Object? json) {
    final wire = Wire(json);
    final preFilt = wire.samples('pre_filt');
    return ComponentCalibrationInfo(
      axis: wire.text('axis'),
      nslc: wire.text('nslc'),
      status: wire.choice(
        'status',
        CalibrationStatus.values,
        CalibrationStatus.unknown,
      ),
      calibrated: wire.flag('calibrated'),
      sourceFile: wire.text('source_file'),
      format: wire.text('format'),
      inputUnits: wire.text('input_units'),
      sensitivity: wire.numberOrNull('sensitivity'),
      stageCount: wire.integer('stage_count'),
      epochStart: wire.numberOrNull('epoch_start'),
      epochEnd: wire.numberOrNull('epoch_end'),
      preFilt: preFilt.length == 4 ? preFilt : const [0, 0, 0, 0],
      waterLevelDb: wire.number('water_level_db'),
      availableEpochs: wire.objects(
        'available_epochs',
        ResponseEpochSpan.fromJson,
      ),
      note: wire.text('note'),
      temporaryResponse: wire.flag('temporary_response'),
    );
  }
}

/// One number per component.
@wireModel
abstract class AxisPeaks with _$AxisPeaks {
  /// East-west, north-south, up-down.
  const factory AxisPeaks({
    @Default(0) double ew,
    @Default(0) double ns,
    @Default(0) double ud,
  }) = _AxisPeaks;

  /// Reads one set.
  factory AxisPeaks.fromJson(Object? json) {
    final wire = Wire(json);
    return AxisPeaks(
      ew: wire.number('ew'),
      ns: wire.number('ns'),
      ud: wire.number('ud'),
    );
  }
}

/// How long the shaking stayed at or above a level.
@wireModel
abstract class TierDuration with _$TierDuration {
  /// [level] is a class label, `1` … `7`.
  const factory TierDuration({
    required String level,
    required double cwaS,
    required double jmaS,
  }) = _TierDuration;

  /// Reads one level.
  factory TierDuration.fromJson(Object? json) {
    final wire = Wire(json);
    return TierDuration(
      level: wire.text('level'),
      cwaS: wire.number('cwa_s'),
      jmaS: wire.number('jma_s'),
    );
  }
}

/// Taiwan CWA (2020) intensity.
@wireModel
abstract class CwaAnalysis with _$CwaAnalysis {
  /// Peaks are vector sums with their times in seconds into the record.
  /// [usesPgv]: the class came from PGV, not PGA.
  const factory CwaAnalysis({
    required double intensity,
    required String classLabel,
    required double pgaGal,
    required double pgvCmS,
    required double pgdCm,
    required double pgaTimeS,
    required double pgvTimeS,
    required double pgdTimeS,
    required AxisPeaks maxAcc,
    required AxisPeaks maxVel,
    required AxisPeaks maxDisp,
    required bool usesPgv,
  }) = _CwaAnalysis;

  /// Reads one result.
  factory CwaAnalysis.fromJson(Object? json) {
    final wire = Wire(json);
    return CwaAnalysis(
      intensity: wire.number('intensity'),
      classLabel: wire.text('class_label'),
      pgaGal: wire.number('pga_gal'),
      pgvCmS: wire.number('pgv_cm_s'),
      pgdCm: wire.number('pgd_cm'),
      pgaTimeS: wire.number('pga_time_s'),
      pgvTimeS: wire.number('pgv_time_s'),
      pgdTimeS: wire.number('pgd_time_s'),
      maxAcc: AxisPeaks.fromJson(wire['max_acc']),
      maxVel: AxisPeaks.fromJson(wire['max_vel']),
      maxDisp: AxisPeaks.fromJson(wire['max_disp']),
      usesPgv: wire.flag('uses_pgv'),
    );
  }
}

/// Taiwan CWA before 2020 (in force until 2019-12-31), from the 2020 vector
/// PGA.
@wireModel
abstract class CwaOldAnalysis with _$CwaOldAnalysis {
  /// [intensity] is `2·log10(PGA) + 0.7`, a reference value; the class is the
  /// PGA table's, `0` … `7`.
  const factory CwaOldAnalysis({
    required double intensity,
    required String classLabel,
    required double pgaGal,
  }) = _CwaOldAnalysis;

  /// Reads one result.
  factory CwaOldAnalysis.fromJson(Object? json) {
    final wire = Wire(json);
    return CwaOldAnalysis(
      intensity: wire.number('intensity'),
      classLabel: wire.text('class_label'),
      pgaGal: wire.number('pga_gal'),
    );
  }
}

/// JMA instrumental intensity.
@wireModel
abstract class JmaAnalysis with _$JmaAnalysis {
  /// [featureAccGal] is the filtered acceleration held for 0.3 s.
  const factory JmaAnalysis({
    required double intensity,
    required String classLabel,
    required double featureAccGal,
    required double pgaGal,
    required double pgvCmS,
    required double pgdCm,
    required AxisPeaks maxAcc,
    required AxisPeaks maxVel,
    required AxisPeaks maxDisp,
  }) = _JmaAnalysis;

  /// Reads one result.
  factory JmaAnalysis.fromJson(Object? json) {
    final wire = Wire(json);
    return JmaAnalysis(
      intensity: wire.number('intensity'),
      classLabel: wire.text('class_label'),
      featureAccGal: wire.number('feature_acc_gal'),
      pgaGal: wire.number('pga_gal'),
      pgvCmS: wire.number('pgv_cm_s'),
      pgdCm: wire.number('pgd_cm'),
      maxAcc: AxisPeaks.fromJson(wire['max_acc']),
      maxVel: AxisPeaks.fromJson(wire['max_vel']),
      maxDisp: AxisPeaks.fromJson(wire['max_disp']),
    );
  }
}

/// Long-period ground motion.
@wireModel
abstract class LpgmAnalysis with _$LpgmAnalysis {
  /// [classLevel] is 0–4. [svaByBand] and [classByBand] have one entry per
  /// one-second period band.
  const factory LpgmAnalysis({
    required double maxSvaCmS,
    required int classLevel,
    required List<double> periodsS,
    required List<double> svaCmS,
    required List<double> svaByBand,
    required List<int> classByBand,
  }) = _LpgmAnalysis;

  /// Reads one result.
  factory LpgmAnalysis.fromJson(Object? json) {
    final wire = Wire(json);
    return LpgmAnalysis(
      maxSvaCmS: wire.number('max_sva_cm_s'),
      classLevel: wire.integer('class_level'),
      periodsS: wire.samples('periods_s'),
      svaCmS: wire.samples('sva_cm_s'),
      svaByBand: wire.samples('sva_by_band'),
      classByBand: List.unmodifiable([
        for (final level in wire.samples('class_by_band'))
          level.isNaN ? 0 : level.toInt(),
      ]),
    );
  }
}

/// China GB/T 17742 instrumental intensity, in SI units.
@wireModel
abstract class CsisAnalysis with _$CsisAnalysis {
  /// [available] is false when the sample rate is too low for the scale's
  /// band-pass; the numbers then mean nothing.
  const factory CsisAnalysis({
    required bool available,
    required double intensity,
    required int level,
    required String roman,
    required double pgaMS2,
    required double pgvMS,
    required AxisPeaks maxAccMS2,
    required AxisPeaks maxVelMS,
  }) = _CsisAnalysis;

  /// Reads one result.
  factory CsisAnalysis.fromJson(Object? json) {
    final wire = Wire(json);
    return CsisAnalysis(
      available: wire.flag('available'),
      intensity: wire.number('intensity'),
      level: wire.integer('level'),
      roman: wire.text('roman'),
      pgaMS2: wire.number('pga_m_s2'),
      pgvMS: wire.number('pgv_m_s'),
      maxAccMS2: AxisPeaks.fromJson(wire['max_acc_m_s2']),
      maxVelMS: AxisPeaks.fromJson(wire['max_vel_m_s']),
    );
  }
}

/// NIED peaks.
@wireModel
abstract class NiedAnalysis with _$NiedAnalysis {
  /// Vector sums and per-component peaks.
  const factory NiedAnalysis({
    required double pgaGal,
    required double pgvCmS,
    required AxisPeaks maxAcc,
    required AxisPeaks maxVel,
  }) = _NiedAnalysis;

  /// Reads one result.
  factory NiedAnalysis.fromJson(Object? json) {
    final wire = Wire(json);
    return NiedAnalysis(
      pgaGal: wire.number('pga_gal'),
      pgvCmS: wire.number('pgv_cm_s'),
      maxAcc: AxisPeaks.fromJson(wire['max_acc']),
      maxVel: AxisPeaks.fromJson(wire['max_vel']),
    );
  }
}

/// Modified Mercalli intensity.
@wireModel
abstract class MmiAnalysis with _$MmiAnalysis {
  /// [fromPga] and [fromPgv] are the two estimates [intensity] comes from.
  const factory MmiAnalysis({
    required double intensity,
    required int level,
    required String roman,
    required double fromPga,
    required double fromPgv,
  }) = _MmiAnalysis;

  /// Reads one result.
  factory MmiAnalysis.fromJson(Object? json) {
    final wire = Wire(json);
    return MmiAnalysis(
      intensity: wire.number('intensity'),
      level: wire.integer('level'),
      roman: wire.text('roman'),
      fromPga: wire.number('from_pga'),
      fromPgv: wire.number('from_pgv'),
    );
  }
}

/// Engineering measures of the record.
///
/// The names keep the wire's digits: `d5To95S` is `d_5_95_s`, the significant
/// duration from 5 % to 95 % of the Arias intensity, and `t5S` the moment 5 %
/// was reached.
@wireModel
abstract class EngineeringMetrics with _$EngineeringMetrics {
  /// [bracketed5GalS] and [bracketed005GS] are the spans between the first and
  /// last sample above 5 gal and 0.05 g. The horizontal-to-vertical peak
  /// ([hvsrF0Hz], [hvsrA0]) is null when there is none.
  const factory EngineeringMetrics({
    required double ariasTotalMS,
    required AxisPeaks ariasAxisMS,
    required double cavCmS,
    required double cavGS,
    required AxisPeaks cavAxisCmS,
    required double d5To95S,
    required double t5S,
    required double t75S,
    required double t95S,
    required double d5To75S,
    required double bracketed5GalS,
    required double bracketed005GS,
    required double rmsAccGal,
    required AxisPeaks dominantFreqHz,
    required double? hvsrF0Hz,
    required double? hvsrA0,
  }) = _EngineeringMetrics;

  /// Reads one set.
  factory EngineeringMetrics.fromJson(Object? json) {
    final wire = Wire(json);
    return EngineeringMetrics(
      ariasTotalMS: wire.number('arias_total_m_s'),
      ariasAxisMS: AxisPeaks.fromJson(wire['arias_axis_m_s']),
      cavCmS: wire.number('cav_cm_s'),
      cavGS: wire.number('cav_g_s'),
      cavAxisCmS: AxisPeaks.fromJson(wire['cav_axis_cm_s']),
      d5To95S: wire.number('d_5_95_s'),
      t5S: wire.number('t_5_s'),
      t75S: wire.number('t_75_s'),
      t95S: wire.number('t_95_s'),
      d5To75S: wire.number('d_5_75_s'),
      bracketed5GalS: wire.number('bracketed_5gal_s'),
      bracketed005GS: wire.number('bracketed_005g_s'),
      rmsAccGal: wire.number('rms_acc_gal'),
      dominantFreqHz: AxisPeaks.fromJson(wire['dominant_freq_hz']),
      hvsrF0Hz: wire.numberOrNull('hvsr_f0_hz'),
      hvsrA0: wire.numberOrNull('hvsr_a0'),
    );
  }
}

/// Three components over time.
@wireModel
abstract class PlotSeries with _$PlotSeries {
  /// [tS] are seconds into the record.
  const factory PlotSeries({
    @Default(<double>[]) List<double> tS,
    @Default(<double>[]) List<double> ns,
    @Default(<double>[]) List<double> ew,
    @Default(<double>[]) List<double> ud,
  }) = _PlotSeries;

  /// Reads one series.
  factory PlotSeries.fromJson(Object? json) {
    final wire = Wire(json);
    return PlotSeries(
      tS: wire.samples('t_s'),
      ns: wire.samples('ns'),
      ew: wire.samples('ew'),
      ud: wire.samples('ud'),
    );
  }
}

/// One value over time.
@wireModel
abstract class ScalarSeries with _$ScalarSeries {
  /// [tS] are seconds into the record.
  const factory ScalarSeries({
    @Default(<double>[]) List<double> tS,
    @Default(<double>[]) List<double> values,
  }) = _ScalarSeries;

  /// Reads one series.
  factory ScalarSeries.fromJson(Object? json) {
    final wire = Wire(json);
    return ScalarSeries(
      tS: wire.samples('t_s'),
      values: wire.samples('values'),
    );
  }
}

/// Fourier spectra and the horizontal-to-vertical ratio.
@wireModel
abstract class FourierData with _$FourierData {
  /// Every list has one entry per [freqHz].
  const factory FourierData({
    @Default(<double>[]) List<double> freqHz,
    @Default(<double>[]) List<double> ns,
    @Default(<double>[]) List<double> ew,
    @Default(<double>[]) List<double> ud,
    @Default(<double>[]) List<double> hvsr,
  }) = _FourierData;

  /// Reads one set.
  factory FourierData.fromJson(Object? json) {
    final wire = Wire(json);
    return FourierData(
      freqHz: wire.samples('freq_hz'),
      ns: wire.samples('ns'),
      ew: wire.samples('ew'),
      ud: wire.samples('ud'),
      hvsr: wire.samples('hvsr'),
    );
  }
}

/// Response spectra: velocity (`sv`, cm/s) and acceleration (`sa`, gal).
@wireModel
abstract class ResponseSpectraData with _$ResponseSpectraData {
  /// Every list has one entry per [periodsS]; `H` is the horizontal vector.
  const factory ResponseSpectraData({
    @Default(<double>[]) List<double> periodsS,
    @Default(<double>[]) List<double> svNs,
    @Default(<double>[]) List<double> svEw,
    @Default(<double>[]) List<double> svUd,
    @Default(<double>[]) List<double> svH,
    @Default(<double>[]) List<double> saNsGal,
    @Default(<double>[]) List<double> saEwGal,
    @Default(<double>[]) List<double> saUdGal,
    @Default(<double>[]) List<double> saHGal,
  }) = _ResponseSpectraData;

  /// Reads one set.
  factory ResponseSpectraData.fromJson(Object? json) {
    final wire = Wire(json);
    return ResponseSpectraData(
      periodsS: wire.samples('periods_s'),
      svNs: wire.samples('sv_ns'),
      svEw: wire.samples('sv_ew'),
      svUd: wire.samples('sv_ud'),
      svH: wire.samples('sv_h'),
      saNsGal: wire.samples('sa_ns_gal'),
      saEwGal: wire.samples('sa_ew_gal'),
      saUdGal: wire.samples('sa_ud_gal'),
      saHGal: wire.samples('sa_h_gal'),
    );
  }
}

/// Every measure of one calibrated record.
@wireModel
abstract class GroundMotionAnalysis with _$GroundMotionAnalysis {
  /// [triaxial]: all three components were read. The plots are downsampled.
  const factory GroundMotionAnalysis({
    required double sampleRate,
    required double durationS,
    required int sampleCount,
    required bool triaxial,
    required CwaAnalysis cwa,
    required CwaOldAnalysis cwaOld,
    required JmaAnalysis jma,
    required LpgmAnalysis lpgm,
    required CsisAnalysis csis,
    required NiedAnalysis nied,
    required MmiAnalysis mmi,
    required List<TierDuration> durations,
    required EngineeringMetrics engineering,
    required PlotSeries accPlot,
    required PlotSeries velPlot,
    required PlotSeries dispPlot,
    required ScalarSeries pgaPlot,
    required ScalarSeries pgvPlot,
    required ScalarSeries jmaRtPlot,
    required ScalarSeries husidPlot,
    required FourierData fourier,
    required ResponseSpectraData responseSpectra,
  }) = _GroundMotionAnalysis;

  /// Reads one analysis.
  factory GroundMotionAnalysis.fromJson(Object? json) {
    final wire = Wire(json);
    return GroundMotionAnalysis(
      sampleRate: wire.number('sample_rate'),
      durationS: wire.number('duration_s'),
      sampleCount: wire.integer('sample_count'),
      triaxial: wire.flag('triaxial'),
      cwa: CwaAnalysis.fromJson(wire['cwa']),
      cwaOld: CwaOldAnalysis.fromJson(wire['cwa_old']),
      jma: JmaAnalysis.fromJson(wire['jma']),
      lpgm: LpgmAnalysis.fromJson(wire['lpgm']),
      csis: CsisAnalysis.fromJson(wire['csis']),
      nied: NiedAnalysis.fromJson(wire['nied']),
      mmi: MmiAnalysis.fromJson(wire['mmi']),
      durations: wire.objects('durations', TierDuration.fromJson),
      engineering: EngineeringMetrics.fromJson(wire['engineering']),
      accPlot: PlotSeries.fromJson(wire['acc_plot']),
      velPlot: PlotSeries.fromJson(wire['vel_plot']),
      dispPlot: PlotSeries.fromJson(wire['disp_plot']),
      pgaPlot: ScalarSeries.fromJson(wire['pga_plot']),
      pgvPlot: ScalarSeries.fromJson(wire['pgv_plot']),
      jmaRtPlot: ScalarSeries.fromJson(wire['jma_rt_plot']),
      husidPlot: ScalarSeries.fromJson(wire['husid_plot']),
      fourier: FourierData.fromJson(wire['fourier']),
      responseSpectra: ResponseSpectraData.fromJson(wire['response_spectra']),
    );
  }
}

/// The analysis of one station's three components.
@wireModel
abstract class ChannelAnalysisReport with _$ChannelAnalysisReport {
  /// [band] is the band and instrument letters read. [warnings] are the
  /// engine's texts. [analysis] is null when nothing could be calibrated.
  const factory ChannelAnalysisReport({
    required String requestedNslc,
    required String net,
    required String sta,
    required String loc,
    required String band,
    required String stationName,
    required double? lat,
    required double? lon,
    required double startEpoch,
    required double endEpoch,
    required CalibrationMode calibrationMode,
    required bool calibrated,
    required List<String> warnings,
    required List<ComponentCalibrationInfo> components,
    required GroundMotionAnalysis? analysis,
  }) = _ChannelAnalysisReport;

  /// Reads one report.
  factory ChannelAnalysisReport.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelAnalysisReport(
      requestedNslc: wire.text('requested_nslc'),
      net: wire.text('net'),
      sta: wire.text('sta'),
      loc: wire.text('loc'),
      band: wire.text('band'),
      stationName: wire.text('station_name'),
      lat: wire.numberOrNull('lat'),
      lon: wire.numberOrNull('lon'),
      startEpoch: wire.number('start_epoch'),
      endEpoch: wire.number('end_epoch'),
      calibrationMode: wire.choice(
        'calibration_mode',
        CalibrationMode.values,
        CalibrationMode.auto,
      ),
      calibrated: wire.flag('calibrated'),
      warnings: wire.texts('warnings'),
      components: wire.objects('components', ComponentCalibrationInfo.fromJson),
      analysis: wire.object('analysis', GroundMotionAnalysis.fromJson),
    );
  }
}
