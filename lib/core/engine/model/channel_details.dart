/// The channel inspector's report (`inspect_channel`).
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'channel_details.freezed.dart';

/// The numbers the quality check worked from.
@wireModel
abstract class QcMetrics with _$QcMetrics {
  /// Counts of samples, amplitudes in counts, and the drift features. The last
  /// four are the teleseismic test's, null unless a drift rule fired.
  const factory QcMetrics({
    required QcReason? issue,
    required int sampleCount,
    required int finiteCount,
    required double sampleRate,
    required double durationS,
    required double? min,
    required double? max,
    required double? mean,
    required double? rms,
    required double? peakToPeak,
    required bool allInteger,
    required double sameConsecutivePct,
    required double clippedPct,
    required double? localAc2s,
    required double? baselineIqr2s,
    required double? baselineP95Over2s,
    required double? baselineP95Over10s,
    required double? driftIqrRatio,
    required double? driftP95Ratio,
    required double? drift10sRatio,
    required double? lpHfDb,
    required double? ulpLpDb,
    required int? blockMedianCrossings,
    required double? blockMedianTrendR2,
  }) = _QcMetrics;

  /// Reads one set.
  factory QcMetrics.fromJson(Object? json) {
    final wire = Wire(json);
    return QcMetrics(
      issue: QcReason.parse(wire.textOrNull('issue')),
      sampleCount: wire.integer('sample_count'),
      finiteCount: wire.integer('finite_count'),
      sampleRate: wire.number('sample_rate'),
      durationS: wire.number('duration_s'),
      min: wire.numberOrNull('min'),
      max: wire.numberOrNull('max'),
      mean: wire.numberOrNull('mean'),
      rms: wire.numberOrNull('rms'),
      peakToPeak: wire.numberOrNull('peak_to_peak'),
      allInteger: wire.flag('all_integer'),
      sameConsecutivePct: wire.number('same_consecutive_pct'),
      clippedPct: wire.number('clipped_pct'),
      localAc2s: wire.numberOrNull('local_ac_2s'),
      baselineIqr2s: wire.numberOrNull('baseline_iqr_2s'),
      baselineP95Over2s: wire.numberOrNull('baseline_p95_2s'),
      baselineP95Over10s: wire.numberOrNull('baseline_p95_10s'),
      driftIqrRatio: wire.numberOrNull('drift_iqr_ratio'),
      driftP95Ratio: wire.numberOrNull('drift_p95_ratio'),
      drift10sRatio: wire.numberOrNull('drift_10s_ratio'),
      lpHfDb: wire.numberOrNull('lp_hf_db'),
      ulpLpDb: wire.numberOrNull('ulp_lp_db'),
      blockMedianCrossings: wire.integerOrNull('block_median_crossings'),
      blockMedianTrendR2: wire.numberOrNull('block_median_trend_r2'),
    );
  }
}

/// Where a channel's samples came from. Each has its label `cd.mode_<mode>`.
enum ChannelSourceMode implements WireEnum {
  /// A live feed.
  live('live'),

  /// Loaded files.
  file('file'),

  /// A history fetch.
  history('history'),

  /// A mode this build has no label for.
  unknown('');

  const ChannelSourceMode(this.wire);

  @override
  final String wire;
}

/// The source of a channel.
@wireModel
abstract class ChannelSourceInfo with _$ChannelSourceInfo {
  /// [protocol] is the engine's text. [latencyS] is null when not live.
  const factory ChannelSourceInfo({
    required ChannelSourceMode mode,
    required String name,
    required String protocol,
    required String endpoint,
    required List<String> files,
    required double? latencyS,
  }) = _ChannelSourceInfo;

  /// Reads one source.
  factory ChannelSourceInfo.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelSourceInfo(
      mode: wire.choice(
        'mode',
        ChannelSourceMode.values,
        ChannelSourceMode.unknown,
      ),
      name: wire.text('name'),
      protocol: wire.text('protocol'),
      endpoint: wire.text('endpoint'),
      files: wire.texts('files'),
      latencyS: wire.numberOrNull('latency_s'),
    );
  }
}

/// What the engine holds of a channel.
@wireModel
abstract class ChannelBufferInfo with _$ChannelBufferInfo {
  /// [inspectT0]–[inspectT1] is the span the numbers were measured on.
  const factory ChannelBufferInfo({
    required double? start,
    required double? end,
    required double durationS,
    required int segments,
    required int gaps,
    required int samples,
    required double? inspectT0,
    required double? inspectT1,
  }) = _ChannelBufferInfo;

  /// Reads one buffer.
  factory ChannelBufferInfo.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelBufferInfo(
      start: wire.numberOrNull('start'),
      end: wire.numberOrNull('end'),
      durationS: wire.number('duration_s'),
      segments: wire.integer('segments'),
      gaps: wire.integer('gaps'),
      samples: wire.integer('samples'),
      inspectT0: wire.numberOrNull('inspect_t0'),
      inspectT1: wire.numberOrNull('inspect_t1'),
    );
  }
}

/// How a channel's response was found. Each has its label `cd.resp_<status>`.
enum ResponseMatchStatus implements WireEnum {
  /// From the response library.
  matchedDb('matched_db'),

  /// From the station metadata.
  matchedMetadata('matched_metadata'),

  /// There are epochs, none at this time.
  outOfRange('out_of_range'),

  /// None. Also what an unknown status reads as.
  missing('missing');

  const ResponseMatchStatus(this.wire);

  @override
  final String wire;
}

/// The response that applies to a channel.
@wireModel
abstract class ChannelResponseDetails with _$ChannelResponseDetails {
  /// [temporary]: matched from a temporary epoch.
  const factory ChannelResponseDetails({
    required ResponseMatchStatus status,
    required String format,
    required String sourceFile,
    required double? sensitivity,
    required double? sensitivityFreq,
    required String inputUnits,
    required double? epochStart,
    required double? epochEnd,
    required int stageCount,
    required bool hasPaz,
    required int zerosCount,
    required int polesCount,
    required double? normalizationA0,
    required List<ResponseEpochSpan> availableEpochs,
    required bool temporary,
  }) = _ChannelResponseDetails;

  /// Reads one response.
  factory ChannelResponseDetails.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelResponseDetails(
      status: wire.choice(
        'status',
        ResponseMatchStatus.values,
        ResponseMatchStatus.missing,
      ),
      format: wire.text('format'),
      sourceFile: wire.text('source_file'),
      sensitivity: wire.numberOrNull('sensitivity'),
      sensitivityFreq: wire.numberOrNull('sensitivity_freq'),
      inputUnits: wire.text('input_units'),
      epochStart: wire.numberOrNull('epoch_start'),
      epochEnd: wire.numberOrNull('epoch_end'),
      stageCount: wire.integer('stage_count'),
      hasPaz: wire.flag('has_paz'),
      zerosCount: wire.integer('zeros_count'),
      polesCount: wire.integer('poles_count'),
      normalizationA0: wire.numberOrNull('normalization_a0'),
      availableEpochs: wire.objects(
        'available_epochs',
        ResponseEpochSpan.fromJson,
      ),
      temporary: wire.flag('temporary'),
    );
  }
}

/// One of the current event's picks on the channel's station.
@wireModel
abstract class ChannelEventPickInfo with _$ChannelEventPickInfo {
  /// [residual] is seconds, null without an origin.
  const factory ChannelEventPickInfo({
    required String phase,
    required double time,
    required String nslc,
    required String method,
    required int weight,
    required double? residual,
    required bool used,
  }) = _ChannelEventPickInfo;

  /// Reads one pick.
  factory ChannelEventPickInfo.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelEventPickInfo(
      phase: wire.text('phase'),
      time: wire.number('time'),
      nslc: wire.text('nslc'),
      method: wire.text('method'),
      weight: wire.integer('weight'),
      residual: wire.numberOrNull('residual'),
      used: wire.flag('used'),
    );
  }
}

/// The channel's part in the current event.
@wireModel
abstract class ChannelEventInfo with _$ChannelEventInfo {
  /// [usedInMagnitudes] are magnitude types.
  const factory ChannelEventInfo({
    required bool hasOrigin,
    required double? distKm,
    required double? azimuthDeg,
    required bool usedInLocate,
    required List<String> usedInMagnitudes,
    required List<ChannelEventPickInfo> picks,
  }) = _ChannelEventInfo;

  /// Reads one part.
  factory ChannelEventInfo.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelEventInfo(
      hasOrigin: wire.flag('has_origin'),
      distKm: wire.numberOrNull('dist_km'),
      azimuthDeg: wire.numberOrNull('azimuth_deg'),
      usedInLocate: wire.flag('used_in_locate'),
      usedInMagnitudes: wire.texts('used_in_magnitudes'),
      picks: wire.objects('picks', ChannelEventPickInfo.fromJson),
    );
  }
}

/// Everything the engine knows about one channel.
@wireModel
abstract class ChannelDetailsReport with _$ChannelDetailsReport {
  /// [qcStatus] is `pass`, `no_data` or a quality reason code
  /// ([QcReason.parse]). [siblingChannels] are the other components.
  const factory ChannelDetailsReport({
    required String nslc,
    required String net,
    required String sta,
    required String loc,
    required String cha,
    required String stationName,
    required double? lat,
    required double? lon,
    required double? elevM,
    required double? sampleRate,
    required double? azimuth,
    required double? dip,
    required List<String> siblingChannels,
    required ChannelSourceInfo source,
    required ChannelBufferInfo buffer,
    required String qcStatus,
    required String? stationQcIssue,
    required QcMetrics? qc,
    required ChannelResponseDetails response,
    required ChannelEventInfo event,
  }) = _ChannelDetailsReport;

  /// Reads one report.
  factory ChannelDetailsReport.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelDetailsReport(
      nslc: wire.text('nslc'),
      net: wire.text('net'),
      sta: wire.text('sta'),
      loc: wire.text('loc'),
      cha: wire.text('cha'),
      stationName: wire.text('station_name'),
      lat: wire.numberOrNull('lat'),
      lon: wire.numberOrNull('lon'),
      elevM: wire.numberOrNull('elev_m'),
      sampleRate: wire.numberOrNull('sample_rate'),
      azimuth: wire.numberOrNull('azimuth'),
      dip: wire.numberOrNull('dip'),
      siblingChannels: wire.texts('sibling_channels'),
      source: ChannelSourceInfo.fromJson(wire['source']),
      buffer: ChannelBufferInfo.fromJson(wire['buffer']),
      qcStatus: wire.text('qc_status', 'no_data'),
      stationQcIssue: wire.textOrNull('station_qc_issue'),
      qc: wire.object('qc', QcMetrics.fromJson),
      response: ChannelResponseDetails.fromJson(wire['response']),
      event: ChannelEventInfo.fromJson(wire['event']),
    );
  }
}
