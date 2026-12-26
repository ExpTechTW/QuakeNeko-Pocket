/// The auto monitor: its settings, its state, and its automatic events.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';

part 'monitor.freezed.dart';

/// The auto monitor's settings. The engine stores them and applies them at
/// startup; the page sends all of them with `monitor_configure`.
@wireModel
abstract class MonitorSettings with _$MonitorSettings {
  /// [stepS] seconds between cycles. [windowS] is the association window;
  /// older open events become final. [notifyMagnitude] is the alert threshold
  /// against the headline magnitude. [exclude] are `NET.STA` codes.
  const factory MonitorSettings({
    @Default(30) double stepS,
    @Default(300) double windowS,
    @Default(3) double notifyMagnitude,
    @Default(true) bool sound,
    @Default(true) bool popup,
    @Default(true) bool autostart,
    @Default(<String>[]) List<String> exclude,
  }) = _MonitorSettings;

  const MonitorSettings._();

  /// Reads the section.
  factory MonitorSettings.fromJson(Object? json) {
    const fallback = MonitorSettings();
    final wire = Wire(json);
    return MonitorSettings(
      stepS: wire.number('step_s', fallback.stepS),
      windowS: wire.number('window_s', fallback.windowS),
      notifyMagnitude: wire.number(
        'notify_magnitude',
        fallback.notifyMagnitude,
      ),
      sound: wire.flag('sound', fallback.sound),
      popup: wire.flag('popup', fallback.popup),
      autostart: wire.flag('autostart', fallback.autostart),
      exclude: wire.texts('exclude'),
    );
  }

  /// The fields `monitor_configure` takes.
  JsonMap toJson() => {
    'step_s': stepS,
    'window_s': windowS,
    'notify_magnitude': notifyMagnitude,
    'sound': sound,
    'popup': popup,
    'autostart': autostart,
    'exclude': exclude,
  };
}

/// What the monitor is doing.
enum MonitorState implements WireEnum {
  /// Off. Also what an unknown state reads as: never claim it is watching.
  stopped('stopped'),

  /// Watching.
  running('running'),

  /// On, without enough live stations.
  noData('no_data'),

  /// Failed; the view carries the text.
  error('error');

  const MonitorState(this.wire);

  @override
  final String wire;
}

/// A replay of archived data through the monitor.
@wireModel
abstract class MonitorReplay with _$MonitorReplay {
  /// The replay's window and its clock.
  const factory MonitorReplay({
    required double t0,
    required double t1,
    required double now,
  }) = _MonitorReplay;

  /// Reads one replay.
  factory MonitorReplay.fromJson(Object? json) {
    final wire = Wire(json);
    return MonitorReplay(
      t0: wire.number('t0'),
      t1: wire.number('t1'),
      now: wire.number('now'),
    );
  }
}

/// One active teleseismic detection.
@wireModel
abstract class TeleseismItem with _$TeleseismItem {
  /// [distanceKm] is to the association grid's centre, where [pAtNetwork] and
  /// [sAtNetwork] are predicted. Until [activeUntil] its phases are not taken
  /// for local events.
  const factory TeleseismItem({
    required int id,
    required double originTime,
    required double lat,
    required double lon,
    required double depthKm,
    required double distanceKm,
    required int nStations,
    required double rmsS,
    required double? pAtNetwork,
    required double? sAtNetwork,
    required double detectedAt,
    required double activeUntil,
  }) = _TeleseismItem;

  /// Reads one detection.
  factory TeleseismItem.fromJson(Object? json) {
    final wire = Wire(json);
    return TeleseismItem(
      id: wire.integer('id'),
      originTime: wire.number('origin_time'),
      lat: wire.number('lat'),
      lon: wire.number('lon'),
      depthKm: wire.number('depth_km'),
      distanceKm: wire.number('distance_km'),
      nStations: wire.integer('n_stations'),
      rmsS: wire.number('rms_s'),
      pAtNetwork: wire.numberOrNull('p_at_network'),
      sAtNetwork: wire.numberOrNull('s_at_network'),
      detectedAt: wire.number('detected_at'),
      activeUntil: wire.number('active_until'),
    );
  }
}

/// The monitor's state. Every number is measured by the engine.
@wireModel
abstract class MonitorView with _$MonitorView {
  /// [busy]: a cycle or the startup backfill is running. [stationsLive] have
  /// three live components now, of [stationsTotal]. [cycleMs] is how long the
  /// last cycle took and [lagS] how far its data end lagged behind now.
  /// [picks10m] are the picks of the last ten minutes. [eventsToday] counts
  /// from local midnight.
  const factory MonitorView({
    required MonitorState state,
    required bool busy,
    required int stationsLive,
    required int stationsTotal,
    required double? lastCycleAt,
    required double? cycleMs,
    required double? lagS,
    required int picks10m,
    required int eventsToday,
    required String? error,
    required MonitorReplay? replay,
    required List<TeleseismItem> teleseisms,
  }) = _MonitorView;

  /// Reads one state.
  factory MonitorView.fromJson(Object? json) {
    final wire = Wire(json);
    return MonitorView(
      state: wire.choice('state', MonitorState.values, MonitorState.stopped),
      busy: wire.flag('busy'),
      stationsLive: wire.integer('stations_live'),
      stationsTotal: wire.integer('stations_total'),
      lastCycleAt: wire.numberOrNull('last_cycle_at'),
      cycleMs: wire.numberOrNull('cycle_ms'),
      lagS: wire.numberOrNull('lag_s'),
      picks10m: wire.integer('picks_10m'),
      eventsToday: wire.integer('events_today'),
      error: wire.textOrNull('error'),
      replay: wire.object('replay', MonitorReplay.fromJson),
      teleseisms: wire.objects('teleseisms', TeleseismItem.fromJson),
    );
  }
}

/// Live read-head progress while the monitor picks.
@wireModel
abstract class MonitorScanView with _$MonitorScanView {
  /// The window being read and each station's position in it.
  const factory MonitorScanView({
    required double t0,
    required double t1,
    required List<ProgressRow> rows,
  }) = _MonitorScanView;

  /// Reads one scan.
  factory MonitorScanView.fromJson(Object? json) {
    final wire = Wire(json);
    return MonitorScanView(
      t0: wire.number('t0'),
      t1: wire.number('t1'),
      rows: wire.objects('rows', ProgressRow.fromJson),
    );
  }
}

/// One pick the monitor holds, for drawing on the live waves.
@wireModel
abstract class MonitorPickItem with _$MonitorPickItem {
  /// [autoId] is the automatic event it belongs to, null when none.
  const factory MonitorPickItem({
    required String id,
    required String nslc,
    required String phase,
    required double time,
    required double? probability,
    required String method,
    required String? autoId,
  }) = _MonitorPickItem;

  /// Reads one pick.
  factory MonitorPickItem.fromJson(Object? json) {
    final wire = Wire(json);
    return MonitorPickItem(
      id: wire.text('id'),
      nslc: wire.text('nslc'),
      phase: wire.text('phase'),
      time: wire.number('time'),
      probability: wire.numberOrNull('probability'),
      method: wire.text('method'),
      autoId: wire.textOrNull('auto_id'),
    );
  }
}

/// One station's arrival location circle (P solid, S dashed).
@wireModel
abstract class ArrivalCircleItem with _$ArrivalCircleItem {
  /// [radiusKm] is the distance corrected by the residual.
  const factory ArrivalCircleItem({
    required String station,
    required double lat,
    required double lon,
    required String phase,
    required double distanceKm,
    required double? residual,
    required double radiusKm,
  }) = _ArrivalCircleItem;

  /// Reads one circle.
  factory ArrivalCircleItem.fromJson(Object? json) {
    final wire = Wire(json);
    return ArrivalCircleItem(
      station: wire.text('station'),
      lat: wire.number('lat', double.nan),
      lon: wire.number('lon', double.nan),
      phase: wire.text('phase'),
      distanceKm: wire.number('distance_km'),
      residual: wire.numberOrNull('residual'),
      radiusKm: wire.number('radius_km'),
    );
  }
}

/// Arrival location circles of the newest active automatic event.
@wireModel
abstract class MonitorCirclesView with _$MonitorCirclesView {
  /// [magnitudeStations] are the `NET.STA` codes the headline magnitude used.
  const factory MonitorCirclesView({
    required String eventId,
    required double lat,
    required double lon,
    required double depthKm,
    required double? erhKm,
    required List<ArrivalCircleItem> circles,
    @Default(<String>[]) List<String> magnitudeStations,
  }) = _MonitorCirclesView;

  /// Reads one set of circles.
  factory MonitorCirclesView.fromJson(Object? json) {
    final wire = Wire(json);
    return MonitorCirclesView(
      eventId: wire.text('event_id'),
      lat: wire.number('lat', double.nan),
      lon: wire.number('lon', double.nan),
      depthKm: wire.number('depth_km'),
      erhKm: wire.numberOrNull('erh_km'),
      circles: wire.objects('circles', ArrivalCircleItem.fromJson),
      magnitudeStations: wire.texts('magnitude_stations'),
    );
  }
}

/// Where an automatic event is in its life.
enum AutoEventStatus implements WireEnum {
  /// Still inside the association window. Also what an unknown status reads
  /// as: a report that may change is the honest default.
  open('open'),

  /// Left the window; it changes no more.
  finished('final'),

  /// Taken back.
  withdrawn('withdrawn');

  const AutoEventStatus(this.wire);

  @override
  final String wire;
}

/// An automatic event's location.
@wireModel
abstract class AutoOrigin with _$AutoOrigin {
  /// [quality] is the HYPO71 letter A–D.
  const factory AutoOrigin({
    required double time,
    required double lat,
    required double lon,
    required double depthKm,
    required bool depthFixed,
    required DepthSource depthSource,
    required double? rms,
    required String? quality,
  }) = _AutoOrigin;

  /// Reads one location.
  factory AutoOrigin.fromJson(Object? json) {
    final wire = Wire(json);
    return AutoOrigin(
      time: wire.number('time'),
      lat: wire.number('lat', double.nan),
      lon: wire.number('lon', double.nan),
      depthKm: wire.number('depth_km'),
      depthFixed: wire.flag('depth_fixed'),
      depthSource: wire.choice(
        'depth_source',
        DepthSource.values,
        DepthSource.free,
      ),
      rms: wire.numberOrNull('rms'),
      quality: wire.textOrNull('quality'),
    );
  }
}

/// One automatic event.
@wireModel
abstract class AutoEventItem with _$AutoEventItem {
  /// [magnitude] is the engine's headline; it carries no warnings here.
  /// [picks] and [stations] are counts. [place] is null when the engine has no
  /// name and the page shows the coordinates. [path] is the QuakeML file under
  /// the event folder.
  const factory AutoEventItem({
    required String id,
    required AutoEventStatus status,
    required int revision,
    required double createdAt,
    required double updatedAt,
    required AutoOrigin origin,
    required HeadlineMagnitude? magnitude,
    required int picks,
    required int stations,
    required String? place,
    required String? path,
  }) = _AutoEventItem;

  /// Reads one event.
  factory AutoEventItem.fromJson(Object? json) {
    final wire = Wire(json);
    return AutoEventItem(
      id: wire.text('id'),
      status: wire.choice(
        'status',
        AutoEventStatus.values,
        AutoEventStatus.open,
      ),
      revision: wire.integer('revision'),
      createdAt: wire.number('created_at'),
      updatedAt: wire.number('updated_at'),
      origin: AutoOrigin.fromJson(wire['origin']),
      magnitude: HeadlineMagnitude.of(wire, 'magnitude'),
      picks: wire.integer('picks'),
      stations: wire.integer('stations'),
      place: wire.textOrNull('place'),
      path: wire.textOrNull('path'),
    );
  }
}
