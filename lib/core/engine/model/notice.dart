/// Every notice the engine sends, typed.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'notice.freezed.dart';

/// The engine's network clock.
@wireModel
abstract class NtpStatus with _$NtpStatus {
  /// [offsetS] is what the engine adds to the device's clock; 0 and not
  /// [synced] before the first sample.
  const factory NtpStatus({
    @Default('') String server,
    @Default(false) bool synced,
    @Default(0) double offsetS,
  }) = _NtpStatus;

  /// Reads one status.
  factory NtpStatus.fromJson(Object? json) {
    final wire = Wire(json);
    return NtpStatus(
      server: wire.text('server'),
      synced: wire.flag('synced'),
      offsetS: wire.number('offset_s'),
    );
  }
}

/// How far a channel's newest sample lags behind now.
@wireModel
abstract class ChannelLatency with _$ChannelLatency {
  /// [latencyS] is null when the engine did not say; a missing delay is not a
  /// delay of zero.
  const factory ChannelLatency({
    required Nslc nslc,
    required double? latencyS,
  }) = _ChannelLatency;

  /// Reads one channel's delay.
  factory ChannelLatency.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelLatency(
      nslc: Nslc.fromJson(wire['nslc']),
      latencyS: wire.numberOrNull('latency_s'),
    );
  }
}

/// A station the quality check flagged.
@wireModel
abstract class StationQcIssue with _$StationQcIssue {
  /// [station] is `NET.STA`; [reason] a code for [QcReason.parse].
  const factory StationQcIssue({
    required String station,
    required String reason,
  }) = _StationQcIssue;

  /// Reads one finding.
  factory StationQcIssue.fromJson(Object? json) {
    final wire = Wire(json);
    return StationQcIssue(
      station: wire.text('station'),
      reason: wire.text('reason'),
    );
  }
}

/// A channel the quality check flagged.
@wireModel
abstract class ChannelQcIssue with _$ChannelQcIssue {
  /// [nslc] is the dotted key; [reason] a code for [QcReason.parse].
  const factory ChannelQcIssue({required String nslc, required String reason}) =
      _ChannelQcIssue;

  /// Reads one finding.
  factory ChannelQcIssue.fromJson(Object? json) {
    final wire = Wire(json);
    return ChannelQcIssue(nslc: wire.text('nslc'), reason: wire.text('reason'));
  }
}

/// One notice, typed. [Notice.parse] reads it from the raw one.
@wireModel
sealed class Notice with _$Notice {
  /// The live engine's overall link.
  const factory Notice.status({
    required String source,
    required LinkPhase phase,
    required String detail,
  }) = StatusNotice;

  /// Every source's own link.
  const factory Notice.sources(List<SourceStatusView> sources) = SourcesNotice;

  /// The stations the engine knows.
  const factory Notice.stations(List<Station> stations) = StationsNotice;

  /// Samples of these channels changed.
  const factory Notice.dataChanged({
    required List<Nslc> nslcs,
    required int version,
  }) = DataChangedNotice;

  /// Which spans have data changed.
  const factory Notice.coverageChanged() = CoverageChangedNotice;

  /// Counters, about once a second or faster. [now] is the engine's clock,
  /// null when the sender left it out.
  const factory Notice.stats({
    required double packetsPerS,
    required double? medianLatencyS,
    required double? now,
    required NtpStatus ntp,
    required List<ChannelLatency> latency,
  }) = StatsNotice;

  /// Something went wrong; [message] is the engine's text.
  const factory Notice.problem(String message) = ProblemNotice;

  /// The review desk's event view.
  const factory Notice.event(EventView event) = EventNotice;

  /// The catalogue.
  const factory Notice.catalog(CatalogView catalog) = CatalogNotice;

  /// The event folder.
  const factory Notice.savedEvents(SavedEventsView savedEvents) =
      SavedEventsNotice;

  /// The auto monitor's state.
  const factory Notice.monitor(MonitorView monitor) = MonitorNotice;

  /// Every automatic event of the last seven days, newest first.
  const factory Notice.autoEvents(List<AutoEventItem> items) = AutoEventsNotice;

  /// Sent once per event, when its magnitude first reaches the threshold.
  const factory Notice.monitorAlert(AutoEventItem event) = MonitorAlertNotice;

  /// The monitor's read heads, null when idle.
  const factory Notice.monitorScan(MonitorScanView? scan) = MonitorScanNotice;

  /// The picks the monitor holds.
  const factory Notice.monitorPicks(List<MonitorPickItem> picks) =
      MonitorPicksNotice;

  /// The newest active automatic event's location circles.
  const factory Notice.monitorCircles(MonitorCirclesView? circles) =
      MonitorCirclesNotice;

  /// Waveform files were loaded.
  const factory Notice.mseedLoaded(MseedLoadedView mseed) = MseedLoadedNotice;

  /// A history fetch moved on.
  const factory Notice.history(HistoryView history) = HistoryNotice;

  /// Stations and channels the quality check flagged.
  const factory Notice.stationQc({
    required List<StationQcIssue> issues,
    required List<ChannelQcIssue> channels,
  }) = StationQcNotice;

  /// How far the newest intensity map request has got.
  const factory Notice.intensityProgress({
    required int id,
    required int done,
    required int total,
  }) = IntensityProgressNotice;

  /// The settings.
  const factory Notice.config(ConfigView config) = ConfigNotice;

  /// The response library's summary at a store [revision].
  const factory Notice.responses({
    required ResponseInventorySummary summary,
    required int revision,
  }) = ResponsesNotice;

  /// An event handed to this review desk, said once. Null when the reference
  /// is one this build cannot open.
  const factory Notice.review(ReviewRef? event) = ReviewNotice;

  /// A notice this build does not know.
  const factory Notice.unknown(String type) = UnknownNotice;

  /// Reads a raw notice. Never throws.
  static Notice parse(EngineNotice raw) {
    final wire = Wire(raw.data);
    return switch (raw.type) {
      'status' => Notice.status(
        source: wire.text('source'),
        phase: LinkPhase.parse(wire['phase']),
        detail: wire.text('detail'),
      ),
      'sources' => Notice.sources(
        wire.objects('sources', SourceStatusView.fromJson),
      ),
      'stations' => Notice.stations(wire.objects('stations', Station.fromJson)),
      'data_changed' => Notice.dataChanged(
        nslcs: wire.objects('nslcs', Nslc.fromJson),
        version: wire.integer('version'),
      ),
      'coverage_changed' => const Notice.coverageChanged(),
      'stats' => Notice.stats(
        packetsPerS: wire.number('packets_per_s'),
        medianLatencyS: wire.numberOrNull('median_latency_s'),
        now: wire.numberOrNull('now'),
        ntp: NtpStatus.fromJson(wire['ntp']),
        latency: wire.objects('latency', ChannelLatency.fromJson),
      ),
      'problem' => Notice.problem(wire.text('message')),
      'event' => Notice.event(EventView.fromJson(wire['event'])),
      'catalog' => Notice.catalog(CatalogView.fromJson(wire['catalog'])),
      'saved_events' => Notice.savedEvents(SavedEventsView.fromJson(raw.data)),
      'monitor' => Notice.monitor(MonitorView.fromJson(wire['monitor'])),
      'auto_events' => Notice.autoEvents(
        wire.objects('items', AutoEventItem.fromJson),
      ),
      'monitor_alert' => Notice.monitorAlert(
        AutoEventItem.fromJson(wire['event']),
      ),
      'monitor_scan' => Notice.monitorScan(
        wire.object('scan', MonitorScanView.fromJson),
      ),
      'monitor_picks' => Notice.monitorPicks(
        wire.objects('picks', MonitorPickItem.fromJson),
      ),
      'monitor_circles' => Notice.monitorCircles(
        wire.object('circles', MonitorCirclesView.fromJson),
      ),
      'mseed_loaded' => Notice.mseedLoaded(
        MseedLoadedView.fromJson(wire['mseed']),
      ),
      'history' => Notice.history(HistoryView.fromJson(wire['history'])),
      'station_qc' => Notice.stationQc(
        issues: wire.objects('issues', StationQcIssue.fromJson),
        channels: wire.objects('channels', ChannelQcIssue.fromJson),
      ),
      'intensity_progress' => Notice.intensityProgress(
        id: wire.integer('id'),
        done: wire.integer('done'),
        total: wire.integer('total'),
      ),
      'config' => Notice.config(ConfigView.fromJson(wire['config'])),
      'responses' => Notice.responses(
        summary: ResponseInventorySummary.fromJson(wire['summary']),
        revision: wire.integer('revision'),
      ),
      'review' => Notice.review(ReviewRef.tryParse(wire['event'])),
      final other => Notice.unknown(other),
    };
  }
}
