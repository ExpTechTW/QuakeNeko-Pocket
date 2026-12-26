/// Offline data: loaded waveform files and history fetches.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'history.freezed.dart';

/// The waveform files a review desk holds.
@wireModel
abstract class MseedLoadedView with _$MseedLoadedView {
  /// [t0]–[t1] is the span of all traces.
  const factory MseedLoadedView({
    required List<String> files,
    required List<Nslc> channels,
    required double t0,
    required double t1,
    required int traces,
  }) = _MseedLoadedView;

  const MseedLoadedView._();

  /// Reads one summary.
  factory MseedLoadedView.fromJson(Object? json) {
    final wire = Wire(json);
    return MseedLoadedView(
      files: wire.texts('files'),
      channels: wire.objects('channels', Nslc.fromJson),
      t0: wire.number('t0'),
      t1: wire.number('t1'),
      traces: wire.integer('traces'),
    );
  }

  /// Whether the span is one a window can show.
  bool get hasSpan => t1 > t0;
}

/// The stage of a history fetch.
enum HistoryStage implements WireEnum {
  /// Asking the archives what they have.
  discovering('discovering'),

  /// Downloading waveforms.
  waveforms('waveforms'),

  /// Downloading responses.
  responses('responses'),

  /// Trying other sources for stations left without data.
  fallback('fallback'),

  /// A stage this build has no label for.
  unknown('');

  const HistoryStage(this.wire);

  @override
  final String wire;
}

/// Progress of a history fetch.
@wireModel
abstract class HistoryProgressView with _$HistoryProgressView {
  /// [etaS] is null until the engine can estimate it.
  const factory HistoryProgressView({
    required HistoryStage stage,
    required int done,
    required int total,
    required double elapsedS,
    required double? etaS,
  }) = _HistoryProgressView;

  /// Reads one snapshot.
  factory HistoryProgressView.fromJson(Object? json) {
    final wire = Wire(json);
    return HistoryProgressView(
      stage: wire.choice('stage', HistoryStage.values, HistoryStage.unknown),
      done: wire.integer('done'),
      total: wire.integer('total'),
      elapsedS: wire.number('elapsed_s'),
      etaS: wire.numberOrNull('eta_s'),
    );
  }
}

/// What one source gave one station.
enum HistoryOutcome implements WireEnum {
  /// Samples in the window.
  ok('ok'),

  /// HTTP 204 or 404.
  noData('no_data'),

  /// Another HTTP status.
  http('http'),

  /// A transport failure.
  transport('transport'),

  /// Timed out.
  timeout('timeout'),

  /// Data outside the window.
  empty('empty'),

  /// The station service lists no channels.
  noChannels('no_channels'),

  /// Another error. Also what an unknown outcome reads as.
  error('error');

  const HistoryOutcome(this.wire);

  @override
  final String wire;
}

/// One source tried for one station.
@wireModel
abstract class HistoryAttemptView with _$HistoryAttemptView {
  /// [status] is the HTTP status when there was one.
  const factory HistoryAttemptView({
    required String sourceId,
    required String sourceName,
    required HistoryOutcome outcome,
    required int? status,
    required String detail,
  }) = _HistoryAttemptView;

  /// Reads one attempt.
  factory HistoryAttemptView.fromJson(Object? json) {
    final wire = Wire(json);
    return HistoryAttemptView(
      sourceId: wire.text('source_id'),
      sourceName: wire.text('source_name'),
      outcome: wire.choice(
        'outcome',
        HistoryOutcome.values,
        HistoryOutcome.error,
      ),
      status: wire.integerOrNull('status'),
      detail: wire.text('detail'),
    );
  }
}

/// A station its chosen source gave no samples.
@wireModel
abstract class HistoryStationReportView with _$HistoryStationReportView {
  /// [station] is `NET.STA`. [attempts] are in the order tried; the last is
  /// `ok` when one delivered. [loadedFrom] is that fallback source, null when
  /// none did.
  const factory HistoryStationReportView({
    required String station,
    required List<HistoryAttemptView> attempts,
    required String? loadedFrom,
  }) = _HistoryStationReportView;

  /// Reads one station's report.
  factory HistoryStationReportView.fromJson(Object? json) {
    final wire = Wire(json);
    final id = Wire(wire['station']);
    return HistoryStationReportView(
      station: netStaKey(id.text('net'), id.text('sta')),
      attempts: wire.objects('attempts', HistoryAttemptView.fromJson),
      loadedFrom: wire.textOrNull('loaded_from'),
    );
  }
}

/// Outcome of a finished history fetch.
@wireModel
abstract class HistoryReportView with _$HistoryReportView {
  /// Counts of stations; [stations] lists the ones loaded through a fallback
  /// or missing.
  const factory HistoryReportView({
    required int requested,
    required int loaded,
    required int viaFallback,
    required int missing,
    required List<HistoryStationReportView> stations,
  }) = _HistoryReportView;

  /// Reads one report.
  factory HistoryReportView.fromJson(Object? json) {
    final wire = Wire(json);
    return HistoryReportView(
      requested: wire.integer('requested'),
      loaded: wire.integer('loaded'),
      viaFallback: wire.integer('via_fallback'),
      missing: wire.integer('missing'),
      stations: wire.objects('stations', HistoryStationReportView.fromJson),
    );
  }
}

/// State of a history fetch.
enum HistoryState implements WireEnum {
  /// None asked. Also what an unknown state reads as.
  idle('idle'),

  /// Running.
  loading('loading'),

  /// Finished; the data is held.
  ready('ready'),

  /// Failed; the view carries the text.
  error('error');

  const HistoryState(this.wire);

  @override
  final String wire;
}

/// The latest history fetch.
@wireModel
abstract class HistoryView with _$HistoryView {
  /// [merged]: the fetch filled the gaps of the data held instead of replacing
  /// it. [report] is set on `ready` and `error` when stations were selected.
  const factory HistoryView({
    required HistoryState state,
    double? t0,
    double? t1,
    @Default(<Nslc>[]) List<Nslc> channels,
    @Default(0) int traces,
    String? error,
    HistoryProgressView? progress,
    @Default(false) bool merged,
    HistoryReportView? report,
  }) = _HistoryView;

  const HistoryView._();

  /// Reads one state.
  factory HistoryView.fromJson(Object? json) {
    final wire = Wire(json);
    return HistoryView(
      state: wire.choice('state', HistoryState.values, HistoryState.idle),
      t0: wire.numberOrNull('t0'),
      t1: wire.numberOrNull('t1'),
      channels: wire.objects('channels', Nslc.fromJson),
      traces: wire.integer('traces'),
      error: wire.textOrNull('error'),
      progress: wire.object('progress', HistoryProgressView.fromJson),
      merged: wire.flag('merged'),
      report: wire.object('report', HistoryReportView.fromJson),
    );
  }

  /// Whether the span is one a window can show.
  bool get hasSpan => switch ((t0, t1)) {
    (final from?, final to?) => to > from,
    _ => false,
  };
}

/// The channels a history fetch asks one archive for.
@wireModel
abstract class HistoryFetchTarget with _$HistoryFetchTarget {
  /// [sourceId] is an id of `ConfigView.historySources`; the engine resolves
  /// the rest from its settings. [channels] are `NET.STA.LOC.CHA`;
  /// `NET.STA.*.*` picks a whole station.
  const factory HistoryFetchTarget({
    required String sourceId,
    required List<String> channels,
  }) = _HistoryFetchTarget;

  const HistoryFetchTarget._();

  /// The object `fetch_history` takes.
  JsonMap toJson() => {'source_id': sourceId, 'channels': channels};
}

/// The arguments of `probe_history_region`.
@wireModel
abstract class HistoryRegionProbe with _$HistoryRegionProbe {
  /// [sourceIds] are ids of `ConfigView.historySources`; the engine skips any
  /// other.
  const factory HistoryRegionProbe({
    required List<String> sourceIds,
    required double minLat,
    required double maxLat,
    required double minLon,
    required double maxLon,
    required double t0,
    required double t1,
  }) = _HistoryRegionProbe;

  const HistoryRegionProbe._();

  /// The command's arguments.
  JsonMap toJson() => {
    'source_ids': sourceIds,
    'min_lat': minLat,
    'max_lat': maxLat,
    'min_lon': minLon,
    'max_lon': maxLon,
    't0': t0,
    't1': t1,
  };
}
