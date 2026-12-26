/// The engine's notices folded into one value.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/engine/session/sharing.dart';

part 'session_state.freezed.dart';

/// A channel whose newest sample is older than this is no longer live, seconds:
/// it leaves [SessionState.liveChannels] (the auto monitor's grace window), and
/// its wave row says how long its data has stopped.
const double liveChannelGraceS = 180;

/// How many problem messages a session keeps.
const int maxProblems = 200;

/// The live engine's overall link, the `status` notice.
@wireModel
abstract class LinkStatus with _$LinkStatus {
  /// [source] is the name of the source the phase is about.
  const factory LinkStatus({
    @Default('') String source,
    @Default(LinkPhase.starting) LinkPhase phase,
    @Default('') String detail,
  }) = _LinkStatus;
}

/// The engine's counters and clock, the `stats` notice.
@wireModel
abstract class EngineStats with _$EngineStats {
  /// [now] is the engine's calibrated clock, UTC epoch seconds, null before the
  /// first notice; [arrivedAt] the session's monotonic clock when it came.
  /// Read the running clock from `EngineSession.engineNow`.
  const factory EngineStats({
    @Default(0) double packetsPerS,
    double? medianLatencyS,
    double? now,
    @Default(NtpStatus()) NtpStatus ntp,
    @Default(Duration.zero) Duration arrivedAt,
  }) = _EngineStats;
}

/// The problems the engine reported.
@wireModel
abstract class ProblemLog with _$ProblemLog {
  /// [messages] are the newest, at most [maxProblems]. [count] is every one
  /// ever received, never capped: the unread dot compares it with the count
  /// seen when the log was last opened, so it keeps lighting.
  const factory ProblemLog({
    @Default(<String>[]) List<String> messages,
    @Default(0) int count,
  }) = _ProblemLog;
}

/// What the quality check flagged. Values are codes for [QcReason.parse].
@wireModel
abstract class QcFlags with _$QcFlags {
  /// [stations] is keyed by `NET.STA`, [channels] by NSLC key.
  const factory QcFlags({
    @Default(<String, String>{}) Map<String, String> stations,
    @Default(<String, String>{}) Map<String, String> channels,
  }) = _QcFlags;
}

/// How far the newest intensity map request has got.
@wireModel
abstract class IntensityProgress with _$IntensityProgress {
  /// [done] of [total] stations are read. [id] grows with each request.
  const factory IntensityProgress({
    required int id,
    required int done,
    required int total,
  }) = _IntensityProgress;
}

/// Everything one engine window has said, as last heard.
///
/// Parts that did not change keep their identity from one state to the next.
/// The state itself has no value equality: comparing two would walk every
/// station and pick.
@Freezed(makeCollectionsUnmodifiable: false, equal: false)
abstract class SessionState with _$SessionState {
  /// [event] is the review desk's view, null before the first. A notice that
  /// changes only its `progress` keeps the whole view, so `event.progress` can
  /// lag: read [jobProgress]. [liveChannels] are `Nslc.liveKey`s with data in
  /// the last [liveChannelGraceS]; null until the first `stats`. [catalog],
  /// [savedEvents] and [monitor] are null until the engine reports them.
  /// [autoEvents] are the last seven days', newest first. [mseed] is what the
  /// waveform files hold, null when none are open; [history] the last fetch.
  const factory SessionState({
    @Default(LinkStatus()) LinkStatus status,
    @Default(EngineStats()) EngineStats stats,
    Set<String>? liveChannels,
    @Default(<Station>[]) List<Station> stations,
    @Default(<SourceStatusView>[]) List<SourceStatusView> sources,
    @Default(ProblemLog()) ProblemLog problems,
    @Default(QcFlags()) QcFlags qc,
    CatalogView? catalog,
    SavedEventsView? savedEvents,
    MonitorView? monitor,
    @Default(<AutoEventItem>[]) List<AutoEventItem> autoEvents,
    MonitorScanView? monitorScan,
    @Default(<MonitorPickItem>[]) List<MonitorPickItem> monitorPicks,
    MonitorCirclesView? monitorCircles,
    EventView? event,
    ProgressView? jobProgress,
    MseedLoadedView? mseed,
    HistoryView? history,
    IntensityProgress? intensityProgress,
    @Default('') String version,
  }) = _SessionState;
}

/// [state] after [notice], or [state] itself when the notice changed nothing.
///
/// [now] is the session's monotonic clock. An alert, a hand-off and the
/// settings are not session state and leave it as it was.
SessionState reduceNotice(
  SessionState state,
  Notice notice, {
  Duration now = Duration.zero,
}) {
  switch (notice) {
    case StatusNotice(:final source, :final phase, :final detail):
      final status = shareValue(
        state.status,
        LinkStatus(source: source, phase: phase, detail: detail),
      );
      return identical(status, state.status)
          ? state
          : state.copyWith(status: status);
    case StatsNotice():
      return state.copyWith(
        stats: EngineStats(
          packetsPerS: notice.packetsPerS,
          medianLatencyS: notice.medianLatencyS,
          now: notice.now,
          ntp: shareValue(state.stats.ntp, notice.ntp),
          arrivedAt: now,
        ),
        liveChannels: shareSet(state.liveChannels, _liveOf(notice.latency)),
      );
    case StationsNotice(:final stations):
      return _withStations(state, shareList(state.stations, stations));
    case SourcesNotice(:final sources):
      final shared = shareList(state.sources, sources);
      return identical(shared, state.sources)
          ? state
          : state.copyWith(sources: shared);
    case ProblemNotice(:final message):
      final messages = [...state.problems.messages, message];
      return state.copyWith(
        problems: ProblemLog(
          messages: List.unmodifiable(
            messages.length > maxProblems ? messages.sublist(1) : messages,
          ),
          count: state.problems.count + 1,
        ),
      );
    case CatalogNotice(:final catalog):
      final shared = shareValue(state.catalog, catalog);
      return identical(shared, state.catalog)
          ? state
          : state.copyWith(catalog: shared);
    case SavedEventsNotice(:final savedEvents):
      final shared = shareValue(state.savedEvents, savedEvents);
      return identical(shared, state.savedEvents)
          ? state
          : state.copyWith(savedEvents: shared);
    case MonitorNotice(:final monitor):
      final shared = shareValue(state.monitor, monitor);
      return identical(shared, state.monitor)
          ? state
          : state.copyWith(monitor: shared);
    case AutoEventsNotice(:final items):
      final shared = shareList(state.autoEvents, items);
      return identical(shared, state.autoEvents)
          ? state
          : state.copyWith(autoEvents: shared);
    case MonitorScanNotice(:final scan):
      final shared = shareValue(state.monitorScan, scan);
      return identical(shared, state.monitorScan)
          ? state
          : state.copyWith(monitorScan: shared);
    case MonitorPicksNotice(:final picks):
      final shared = shareList(state.monitorPicks, picks);
      return identical(shared, state.monitorPicks)
          ? state
          : state.copyWith(monitorPicks: shared);
    case MonitorCirclesNotice(:final circles):
      final shared = shareValue(state.monitorCircles, circles);
      return identical(shared, state.monitorCircles)
          ? state
          : state.copyWith(monitorCircles: shared);
    case StationQcNotice(:final issues, :final channels):
      final qc = QcFlags(
        stations: shareMap(state.qc.stations, {
          for (final issue in issues) issue.station: issue.reason,
        }),
        channels: shareMap(state.qc.channels, {
          for (final issue in channels) issue.nslc: issue.reason,
        }),
      );
      return qc == state.qc ? state : state.copyWith(qc: qc);
    case EventNotice(:final event):
      final shared = shareEvent(state.event, event);
      final progress = shareProgress(state.jobProgress, event.progress);
      return identical(shared, state.event) &&
              identical(progress, state.jobProgress)
          ? state
          : state.copyWith(event: shared, jobProgress: progress);
    case MseedLoadedNotice(:final mseed):
      final shared = shareValue(state.mseed, mseed);
      final failed = state.history?.state == HistoryState.error;
      return identical(shared, state.mseed) && !failed
          ? state
          : state.copyWith(
              mseed: shared,
              history: failed ? null : state.history,
            );
    case HistoryNotice(:final history):
      // A fetch that replaced the data drops the files' view; one that filled
      // their gaps keeps it.
      final replaced = history.state == HistoryState.ready && !history.merged;
      final shared = shareValue(state.history, history);
      final mseed = replaced ? null : state.mseed;
      return identical(shared, state.history) && identical(mseed, state.mseed)
          ? state
          : state.copyWith(history: shared, mseed: mseed);
    case IntensityProgressNotice(:final id, :final done, :final total):
      final held = state.intensityProgress;
      if (held != null && id < held.id) return state;
      // Stations are read in parallel, so the counts can arrive out of order.
      final most = held != null && id == held.id && held.done > done
          ? held.done
          : done;
      final next = IntensityProgress(id: id, done: most, total: total);
      return next == held ? state : state.copyWith(intensityProgress: next);
    case DataChangedNotice() ||
        CoverageChangedNotice() ||
        MonitorAlertNotice() ||
        ConfigNotice() ||
        ResponsesNotice() ||
        ReviewNotice() ||
        UnknownNotice():
      return state;
  }
}

Set<String> _liveOf(List<ChannelLatency> latency) => Set.unmodifiable({
  for (final item in latency)
    if (item.latencyS case final seconds? when seconds <= liveChannelGraceS)
      item.nslc.liveKey,
});

/// Closing a file's channel drops it from the files' view too, and closing the
/// last one closes the files.
SessionState _withStations(SessionState state, List<Station> stations) {
  final mseed = state.mseed;
  if (mseed == null) {
    return identical(stations, state.stations)
        ? state
        : state.copyWith(stations: stations);
  }
  final channels = shareList(mseed.channels, [
    for (final station in stations) ...station.nslcs,
  ]);
  if (identical(stations, state.stations) &&
      identical(channels, mseed.channels)) {
    return state;
  }
  return state.copyWith(
    stations: stations,
    mseed: channels.isEmpty ? null : mseed.copyWith(channels: channels),
  );
}
