/// Everything on the page that is not engine output, as one immutable value.
///
/// Plain values only: channel keys, epoch seconds, ids. The engine's own types
/// stay out, so the rules of the page are tested without an engine and do not
/// change when a notice does.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/workspace/auto_seen.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';

part 'workspace_state.freezed.dart';

/// Identity decides whether a slice changed, so lists keep theirs: freezed's
/// unmodifiable views are a new object on every read.
const _value = Freezed(makeCollectionsUnmodifiable: false);

/// What a wave row draws.
enum RowKind {
  /// The waveform.
  wave('wave'),

  /// Energy over time and frequency.
  spectrogram('spectrogram'),

  /// Amplitude over frequency.
  spectra('spectra'),

  /// One component against another.
  particleMotion('particle_motion');

  const RowKind(this.wire);

  /// The engine's name.
  final String wire;

  /// The kind called [wire], or null.
  static RowKind? byWire(Object? wire) {
    for (final kind in values) {
      if (kind.wire == wire) return kind;
    }
    return null;
  }
}

/// The phase a pick is of.
enum Phase {
  /// The first arrival.
  p('P'),

  /// The shear wave.
  s('S');

  const Phase(this.wire);

  /// The engine's name, and the label.
  final String wire;
}

/// How a tap on a row changes the selection.
enum SelectMode {
  /// That row and no other.
  only,

  /// That row in or out.
  toggle,

  /// From the anchor to that row.
  range,
}

/// The left panel's tabs. [data] is the review desk's only, and the desk's
/// layout is not stored, so a stored layout never names it.
enum LeftTab {
  /// History query and file import.
  data,

  /// The map.
  map,

  /// The stations and their channels.
  channels,

  /// The log.
  log,
}

/// The two tabs the right column had. Kept because the store keeps it.
enum RightTab {
  /// Location.
  locate,

  /// Events.
  event,
}

/// The folds of the review inspector.
enum EventSection {
  /// 1, the current event.
  summary,

  /// The event lists.
  events,

  /// 2, picks.
  picks,

  /// 4, location.
  locate,

  /// 3, magnitude.
  magnitude,
}

/// One wave row.
@_value
abstract class WaveRow with _$WaveRow {
  /// The channel [nslc] drawn as [kind].
  const factory WaveRow(String nslc, [@Default(RowKind.wave) RowKind kind]) =
      _WaveRow;
}

/// The left panel.
@_value
abstract class LeftState with _$LeftState {
  /// The [tab] it shows, and whether it is folded to its rail.
  const factory LeftState({required LeftTab tab, required bool collapsed}) =
      _LeftState;
}

/// The right column.
@_value
abstract class EventPanelState with _$EventPanelState {
  /// Whether it is folded, and which inspector sections are [open].
  const factory EventPanelState({
    required RightTab tab,
    required bool collapsed,
    required Set<EventSection> open,
  }) = _EventPanelState;
}

/// Whether the map's legend is open, per map mode. Both start closed: the map
/// is clear until the user asks for the key.
@_value
abstract class MapLegendState with _$MapLegendState {
  /// One flag for each mode.
  const factory MapLegendState({
    @Default(false) bool locate,
    @Default(false) bool intensity,
  }) = _MapLegendState;
}

/// The helicorder.
@_value
abstract class HeliState with _$HeliState {
  /// [end] null follows now, and is not persisted.
  const factory HeliState({
    String? nslc,
    @Default(true) bool follow,
    @Default(900) int lineS,
    @Default(12) int spanH,
    double? end,
    @Default(WaveFilter.none) WaveFilter filter,
    @Default(RowKind.wave) RowKind kind,
  }) = _HeliState;
}

/// The time under the crosshair, and the row it is on.
@_value
abstract class Cursor with _$Cursor {
  /// [t] is an epoch second; [nslc] is null on the time axis.
  const factory Cursor({required double t, String? nslc}) = _Cursor;
}

/// Something that would lose unsaved edits. Runs once the user has agreed, or
/// at once when there is nothing to lose.
@_value
sealed class ConfirmAction with _$ConfirmAction {
  const ConfirmAction._();

  /// Drops one event, and its picks unless [keepPicks].
  const factory ConfirmAction.removeEvent({
    required String id,
    required bool keepPicks,
  }) = RemoveEvent;

  /// Drops every event and pick.
  const factory ConfirmAction.clearWorkspace() = ClearWorkspace;

  /// The event command the engine reads.
  Map<String, Object?> toCommand() => switch (this) {
    RemoveEvent(:final id, :final keepPicks) => {
      'type': 'remove_event',
      'id': id,
      'keep_picks': keepPicks,
    },
    ClearWorkspace() => {'type': 'clear_workspace'},
  };
}

/// Adds an event to the workspace or selects it there. Never discards, so it
/// never asks.
@_value
sealed class OpenAction with _$OpenAction {
  const OpenAction._();

  /// An empty event.
  const factory OpenAction.newEvent() = NewEvent;

  /// One of the catalogue's.
  const factory OpenAction.catalogEvent(String id) = OpenCatalogEvent;

  /// A saved file.
  const factory OpenAction.savedEvent(String path) = OpenSavedEvent;

  /// One the monitor located.
  const factory OpenAction.autoEvent(String id) = OpenAutoEvent;

  /// The event command the engine reads.
  Map<String, Object?> toCommand() => switch (this) {
    NewEvent() => {'type': 'new_event'},
    OpenCatalogEvent(:final id) => {'type': 'load_catalog_event', 'id': id},
    OpenSavedEvent(:final path) => {'type': 'open_event', 'path': path},
    OpenAutoEvent(:final id) => {'type': 'open_auto_event', 'id': id},
  };
}

/// What the one modal slot holds.
@_value
sealed class WorkspaceModal with _$WorkspaceModal {
  /// Asks before [then] discards unsaved edits.
  const factory WorkspaceModal.confirm(ConfirmAction then) = ConfirmModal;

  /// Asks before an automatic pick runs over [manualCount] manual picks.
  /// [command] is the event command to send.
  const factory WorkspaceModal.confirmAutopick({
    required int manualCount,
    required Map<String, Object?> command,
  }) = ConfirmAutopickModal;

  /// Asks before the monitor's event [id] is deleted.
  const factory WorkspaceModal.deleteAuto(String id) = DeleteAutoModal;

  /// An event report as an image. [waitAutoId] names the automatic event the
  /// report has to wait for.
  const factory WorkspaceModal.shareReport({String? waitAutoId}) =
      ShareReportModal;

  /// The intensity map as an image: the scale and window the map showed.
  const factory WorkspaceModal.shareIntensity({
    required String scale,
    required double t0,
    required double t1,
  }) = ShareIntensityModal;

  /// A row's details over the time range it showed.
  const factory WorkspaceModal.channelDetails({
    required String nslc,
    double? t0,
    double? t1,
  }) = ChannelDetailsModal;

  /// Response files the user picked: use them for now, or save them.
  const factory WorkspaceModal.responseImport(List<String> paths) =
      ResponseImportModal;
}

/// A one-shot request for the map camera. [seq] tells repeats apart.
@_value
sealed class MapFocus with _$MapFocus {
  /// Fly to a point.
  const factory MapFocus.point({
    required double lat,
    required double lon,
    required int seq,
  }) = MapFocusPoint;

  /// Back to the active event, the latest earthquake, or all stations.
  const factory MapFocus.reset({required int seq}) = MapFocusReset;
}

/// A one-shot request for the inspector to scroll [section] into view.
@_value
abstract class InspectorReveal with _$InspectorReveal {
  /// [seq] tells repeats apart.
  const factory InspectorReveal({
    required EventSection section,
    required int seq,
  }) = _InspectorReveal;
}

/// The page.
///
/// Compared by identity: an action returns the same object when nothing
/// changed, and that is the whole test for whether to redraw.
@Freezed(makeCollectionsUnmodifiable: false, equal: false)
abstract class WorkspaceState with _$WorkspaceState {
  /// Every field. Start from [WorkspaceState.monitor] or [WorkspaceState.desk].
  const factory WorkspaceState({
    /// The wave rows, top to bottom.
    required List<WaveRow> rows,

    /// The user's rows from before an event was opened. Leaving the event puts
    /// them back. Never persisted over the user's own.
    List<WaveRow>? savedRows,

    /// The user's window from before an event was opened.
    TimeWindow? savedWindow,

    /// Selected rows, always in row order.
    @Default([]) List<String> selection,

    /// Where a range selection starts.
    String? anchor,

    /// What the waves show.
    required TimeWindow window,

    /// Earlier windows, latest last.
    @Default([]) List<TimeWindow> history,

    /// The display filter.
    @Default(WaveFilter.none) WaveFilter filter,

    /// The last filter that was on.
    @Default(WaveFilter.defaultLast) WaveFilter lastFilter,

    /// The phase the next tap on the plot picks.
    Phase? armed,

    /// The left panel.
    required LeftState left,

    /// The right column.
    required EventPanelState eventPanel,

    /// The map's legend.
    @Default(MapLegendState()) MapLegendState mapLegend,

    /// The left panel's width where the panels stand beside the waves.
    required double leftWidth,

    /// The right column's width there.
    required double rightWidth,

    /// The helicorder.
    @Default(HeliState()) HeliState heli,

    /// The crosshair.
    Cursor? cursor,

    /// The selected pick: ringed on the rows, marked in the tables, and what
    /// the pick actions act on.
    String? selectedPick,

    /// Log lines when the log was last looked at.
    @Default(0) int logSeen,

    /// Automatic events the user has seen.
    @Default({}) AutoSeen autoSeen,

    /// The one modal.
    WorkspaceModal? modal,

    /// Response files picked while another modal was open.
    @Default([]) List<String> pendingResponses,

    /// Where the map should fly.
    MapFocus? mapFocus,

    /// What the inspector should scroll to.
    InspectorReveal? inspectorReveal,
  }) = _WorkspaceState;

  /// The monitor wall as a new user finds it.
  ///
  /// [folded] starts both side panels as rails: where they open over the waves
  /// instead of beside them, two open panels would leave no waves to see.
  factory WorkspaceState.monitor({bool folded = false}) => WorkspaceState(
    rows: defaultRows,
    window: const LiveWindow(defaultLiveSpanS),
    left: LeftState(tab: LeftTab.map, collapsed: folded),
    eventPanel: EventPanelState(
      tab: RightTab.locate,
      collapsed: folded,
      open: const {...EventSection.values},
    ),
    leftWidth: leftWidthLimits.initial,
    rightWidth: rightWidthLimits.initial,
  );

  /// The review desk as it opens: no rows, the history query in front, and the
  /// inspector folded until there is something to inspect.
  factory WorkspaceState.desk({bool folded = false}) => WorkspaceState(
    rows: const [],
    window: const LiveWindow(defaultLiveSpanS),
    left: LeftState(tab: LeftTab.data, collapsed: folded),
    eventPanel: const EventPanelState(
      tab: RightTab.event,
      collapsed: true,
      open: {
        EventSection.summary,
        EventSection.picks,
        EventSection.locate,
        EventSection.magnitude,
      },
    ),
    leftWidth: leftWidthLimits.initial,
    rightWidth: rightWidthLimits.initial,
  );
}

/// How wide a side panel may be, logical pixels. The engine checks the same
/// ranges when the layout is saved.
typedef SideWidthLimits = ({double initial, double min, double max});

/// The left panel's.
const SideWidthLimits leftWidthLimits = (initial: 320, min: 240, max: 680);

/// The right column's.
const SideWidthLimits rightWidthLimits = (initial: 340, min: 280, max: 720);

/// [width] as a whole pixel within [limits], or the initial width when it is
/// not a number.
double clampSideWidth(double width, SideWidthLimits limits) => width.isFinite
    ? width.roundToDouble().clamp(limits.min, limits.max)
    : limits.initial;

/// Seconds per helicorder line.
const List<int> heliLineSeconds = [300, 600, 900, 1800, 3600];

/// Hours on a helicorder page.
const List<int> heliSpanHours = [2, 6, 12, 24, 48];

/// The channels a new user starts with: Taiwan's broadband verticals.
const List<WaveRow> defaultRows = [
  WaveRow('TW.KMNB..BHZ'),
  WaveRow('TW.NACB..BHZ'),
  WaveRow('TW.SSLB..BHZ'),
  WaveRow('TW.TPUB..BHZ'),
  WaveRow('TW.TWGB..BHZ'),
  WaveRow('TW.YHNB..BHZ'),
  WaveRow('TW.YULB..BHZ'),
  WaveRow('IU.TATO.00.BHZ'),
];
