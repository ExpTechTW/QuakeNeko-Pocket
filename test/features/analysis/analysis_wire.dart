/// A report as the engine sends it.
library;

import 'package:quakeneko_pocket/core/engine/model/analysis.dart';

/// [r] in the engine's JSON, for a fake that answers `analyze_channel`.
Map<String, Object?> reportJson(ChannelAnalysisReport r) => {
  'requested_nslc': r.requestedNslc,
  'net': r.net,
  'sta': r.sta,
  'loc': r.loc,
  'band': r.band,
  'station_name': r.stationName,
  'lat': r.lat,
  'lon': r.lon,
  'start_epoch': r.startEpoch,
  'end_epoch': r.endEpoch,
  'calibration_mode': r.calibrationMode.wire,
  'calibrated': r.calibrated,
  'warnings': r.warnings,
  'components': [for (final c in r.components) _component(c)],
  'analysis': r.analysis == null ? null : _analysis(r.analysis!),
};

Map<String, Object?> _component(ComponentCalibrationInfo c) => {
  'axis': c.axis,
  'nslc': c.nslc,
  'status': c.status.wire,
  'calibrated': c.calibrated,
  'source_file': c.sourceFile,
  'format': c.format,
  'input_units': c.inputUnits,
  'sensitivity': c.sensitivity,
  'stage_count': c.stageCount,
  'epoch_start': c.epochStart,
  'epoch_end': c.epochEnd,
  'pre_filt': c.preFilt,
  'water_level_db': c.waterLevelDb,
  'available_epochs': [
    for (final e in c.availableEpochs)
      {
        'start': e.start,
        'end': e.end,
        'source_file': e.sourceFile,
        'format': e.format,
      },
  ],
  'note': c.note,
  'temporary_response': c.temporaryResponse,
};

Map<String, Object?> _peaks(AxisPeaks p) => {
  'ew': p.ew,
  'ns': p.ns,
  'ud': p.ud,
};

Map<String, Object?> _series(PlotSeries s) => {
  't_s': s.tS,
  'ns': s.ns,
  'ew': s.ew,
  'ud': s.ud,
};

Map<String, Object?> _scalar(ScalarSeries s) => {
  't_s': s.tS,
  'values': s.values,
};

Map<String, Object?> _analysis(GroundMotionAnalysis a) => {
  'sample_rate': a.sampleRate,
  'duration_s': a.durationS,
  'sample_count': a.sampleCount,
  'triaxial': a.triaxial,
  'cwa': {
    'intensity': a.cwa.intensity,
    'class_label': a.cwa.classLabel,
    'pga_gal': a.cwa.pgaGal,
    'pgv_cm_s': a.cwa.pgvCmS,
    'pgd_cm': a.cwa.pgdCm,
    'pga_time_s': a.cwa.pgaTimeS,
    'pgv_time_s': a.cwa.pgvTimeS,
    'pgd_time_s': a.cwa.pgdTimeS,
    'max_acc': _peaks(a.cwa.maxAcc),
    'max_vel': _peaks(a.cwa.maxVel),
    'max_disp': _peaks(a.cwa.maxDisp),
    'uses_pgv': a.cwa.usesPgv,
  },
  'cwa_old': {
    'intensity': a.cwaOld.intensity,
    'class_label': a.cwaOld.classLabel,
    'pga_gal': a.cwaOld.pgaGal,
  },
  'jma': {
    'intensity': a.jma.intensity,
    'class_label': a.jma.classLabel,
    'feature_acc_gal': a.jma.featureAccGal,
    'pga_gal': a.jma.pgaGal,
    'pgv_cm_s': a.jma.pgvCmS,
    'pgd_cm': a.jma.pgdCm,
    'max_acc': _peaks(a.jma.maxAcc),
    'max_vel': _peaks(a.jma.maxVel),
    'max_disp': _peaks(a.jma.maxDisp),
  },
  'lpgm': {
    'max_sva_cm_s': a.lpgm.maxSvaCmS,
    'class_level': a.lpgm.classLevel,
    'periods_s': a.lpgm.periodsS,
    'sva_cm_s': a.lpgm.svaCmS,
    'sva_by_band': a.lpgm.svaByBand,
    'class_by_band': a.lpgm.classByBand,
  },
  'csis': {
    'available': a.csis.available,
    'intensity': a.csis.intensity,
    'level': a.csis.level,
    'roman': a.csis.roman,
    'pga_m_s2': a.csis.pgaMS2,
    'pgv_m_s': a.csis.pgvMS,
    'max_acc_m_s2': _peaks(a.csis.maxAccMS2),
    'max_vel_m_s': _peaks(a.csis.maxVelMS),
  },
  'nied': {
    'pga_gal': a.nied.pgaGal,
    'pgv_cm_s': a.nied.pgvCmS,
    'max_acc': _peaks(a.nied.maxAcc),
    'max_vel': _peaks(a.nied.maxVel),
  },
  'mmi': {
    'intensity': a.mmi.intensity,
    'level': a.mmi.level,
    'roman': a.mmi.roman,
    'from_pga': a.mmi.fromPga,
    'from_pgv': a.mmi.fromPgv,
  },
  'durations': [
    for (final d in a.durations)
      {'level': d.level, 'cwa_s': d.cwaS, 'jma_s': d.jmaS},
  ],
  'engineering': {
    'arias_total_m_s': a.engineering.ariasTotalMS,
    'arias_axis_m_s': _peaks(a.engineering.ariasAxisMS),
    'cav_cm_s': a.engineering.cavCmS,
    'cav_g_s': a.engineering.cavGS,
    'cav_axis_cm_s': _peaks(a.engineering.cavAxisCmS),
    'd_5_95_s': a.engineering.d5To95S,
    't_5_s': a.engineering.t5S,
    't_75_s': a.engineering.t75S,
    't_95_s': a.engineering.t95S,
    'd_5_75_s': a.engineering.d5To75S,
    'bracketed_5gal_s': a.engineering.bracketed5GalS,
    'bracketed_005g_s': a.engineering.bracketed005GS,
    'rms_acc_gal': a.engineering.rmsAccGal,
    'dominant_freq_hz': _peaks(a.engineering.dominantFreqHz),
    'hvsr_f0_hz': a.engineering.hvsrF0Hz,
    'hvsr_a0': a.engineering.hvsrA0,
  },
  'acc_plot': _series(a.accPlot),
  'vel_plot': _series(a.velPlot),
  'disp_plot': _series(a.dispPlot),
  'pga_plot': _scalar(a.pgaPlot),
  'pgv_plot': _scalar(a.pgvPlot),
  'jma_rt_plot': _scalar(a.jmaRtPlot),
  'husid_plot': _scalar(a.husidPlot),
  'fourier': {
    'freq_hz': a.fourier.freqHz,
    'ns': a.fourier.ns,
    'ew': a.fourier.ew,
    'ud': a.fourier.ud,
    'hvsr': a.fourier.hvsr,
  },
  'response_spectra': {
    'periods_s': a.responseSpectra.periodsS,
    'sv_ns': a.responseSpectra.svNs,
    'sv_ew': a.responseSpectra.svEw,
    'sv_ud': a.responseSpectra.svUd,
    'sv_h': a.responseSpectra.svH,
    'sa_ns_gal': a.responseSpectra.saNsGal,
    'sa_ew_gal': a.responseSpectra.saEwGal,
    'sa_ud_gal': a.responseSpectra.saUdGal,
    'sa_h_gal': a.responseSpectra.saHGal,
  },
};
