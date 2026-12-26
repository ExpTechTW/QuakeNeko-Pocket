/// The part of the page that outlives it: the `workspace` section of the
/// engine's store, in the desktop's own shape, so an exported layout opens in
/// either app.
library;

import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/workspace/auto_seen.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// The fields the section keeps, beside the span of the live window.
enum LayoutSlice {
  /// The wave rows: the user's own, not an opened event's.
  rows,

  /// The display filter.
  filter,

  /// The last filter that was on.
  lastFilter,

  /// The left panel's tab and fold.
  left,

  /// The right column's folds.
  eventPanel,

  /// The map's legend.
  mapLegend,

  /// The left panel's width.
  leftWidth,

  /// The right column's width.
  rightWidth,

  /// The helicorder.
  heli,

  /// Automatic events the user has seen.
  autoSeen;

  /// The value of this slice in [state].
  Object? of(WorkspaceState state) => switch (this) {
    rows => state.rows,
    filter => state.filter,
    lastFilter => state.lastFilter,
    left => state.left,
    eventPanel => state.eventPanel,
    mapLegend => state.mapLegend,
    leftWidth => state.leftWidth,
    rightWidth => state.rightWidth,
    heli => state.heli,
    autoSeen => state.autoSeen,
  };
}

/// Reads a `workspace` section.
///
/// Every field has its own check and falls back to [fallback]'s on its own: one
/// broken value does not cost the user the rest of the layout. An unknown field
/// is ignored.
///
/// The section's live span is written for the desktop's sake and not read: a
/// new window opens on the startup span of the display settings.
WorkspaceState readLayout(Object? doc, WorkspaceState fallback) {
  final raw = doc is Map ? doc : const <Object?, Object?>{};
  final lastFilter = readStoredFilter(raw['last_filter']);
  return fallback.copyWith(
    rows: groupStationRows(_readRows(raw['rows']) ?? fallback.rows),
    savedRows: null,
    savedWindow: null,
    selection: const [],
    anchor: null,
    filter: readStoredFilter(raw['filter']) ?? fallback.filter,
    lastFilter: lastFilter != null && !lastFilter.isNone
        ? lastFilter
        : fallback.lastFilter,
    left: _readLeft(raw['left'], fallback.left),
    eventPanel: _readEventPanel(raw['event_panel'], fallback.eventPanel),
    mapLegend: _readMapLegend(raw['map_legend'], fallback.mapLegend),
    leftWidth: _readWidth(raw['left_width_px'], leftWidthLimits),
    rightWidth: _readWidth(raw['right_width_px'], rightWidthLimits),
    heli: _readHeli(raw['heli'], fallback.heli),
    autoSeen: readSeen(raw['auto_seen']),
  );
}

/// The section for [state], with [liveSpan] the last live window's span.
///
/// While an event is open the rows are the ones from before it: the event's
/// channels are a visit, not the user's list.
JsonMap layoutDoc(WorkspaceState state, double liveSpan) => {
  'rows': [
    for (final row in state.savedRows ?? state.rows)
      {'nslc': row.nslc, 'kind': row.kind.wire},
  ],
  'live_span_s': liveSpan,
  'filter': state.filter.toJson(),
  'last_filter': state.lastFilter.toJson(),
  'left': {'tab': state.left.tab.name, 'collapsed': state.left.collapsed},
  'event_panel': {
    'tab': state.eventPanel.tab.name,
    'collapsed': state.eventPanel.collapsed,
    'open': {
      for (final section in EventSection.values)
        section.name: state.eventPanel.open.contains(section),
    },
  },
  'map_legend': {
    'locate': state.mapLegend.locate,
    'intensity': state.mapLegend.intensity,
  },
  // Whole numbers: the engine refuses a width with a fraction.
  'left_width_px': state.leftWidth.round(),
  'right_width_px': state.rightWidth.round(),
  'heli': {
    'nslc': state.heli.nslc,
    'follow': state.heli.follow,
    'line_s': state.heli.lineS,
    'span_h': state.heli.spanH,
    'filter': state.heli.filter.toJson(),
    'kind': state.heli.kind.wire,
  },
  'auto_seen': state.autoSeen,
};

/// [state] with [slices] taken from [layout]. A selection of rows that are gone
/// is dropped.
WorkspaceState withLayout(
  WorkspaceState state,
  WorkspaceState layout, [
  Iterable<LayoutSlice> slices = LayoutSlice.values,
]) {
  var next = state;
  for (final slice in slices) {
    next = switch (slice) {
      LayoutSlice.rows => next.setRows(layout.rows),
      LayoutSlice.filter => next.copyWith(filter: layout.filter),
      LayoutSlice.lastFilter => next.copyWith(lastFilter: layout.lastFilter),
      LayoutSlice.left => next.copyWith(left: layout.left),
      LayoutSlice.eventPanel => next.copyWith(eventPanel: layout.eventPanel),
      LayoutSlice.mapLegend => next.copyWith(mapLegend: layout.mapLegend),
      LayoutSlice.leftWidth => next.copyWith(leftWidth: layout.leftWidth),
      LayoutSlice.rightWidth => next.copyWith(rightWidth: layout.rightWidth),
      LayoutSlice.heli => next.copyWith(heli: layout.heli.copyWith(end: null)),
      LayoutSlice.autoSeen => next.copyWith(autoSeen: layout.autoSeen),
    };
  }
  return next;
}

List<WaveRow>? _readRows(Object? value) {
  if (value is! List) return null;
  final rows = <WaveRow>[];
  final seen = <String>{};
  for (final item in value) {
    if (item is! Map) return null;
    final nslc = item['nslc'];
    final kind = wireEnumOrNull(RowKind.values, item['kind']);
    if (nslc is! String || Nslc.tryParse(nslc) == null || kind == null) {
      return null;
    }
    if (seen.add(nslc)) rows.add(WaveRow(nslc, kind));
  }
  return rows;
}

bool _readBool(Object? value, bool fallback) =>
    value is bool ? value : fallback;

T _readName<T extends Enum>(Object? value, List<T> choices, T fallback) {
  for (final choice in choices) {
    if (choice.name == value) return choice;
  }
  return fallback;
}

LeftState _readLeft(Object? value, LeftState fallback) {
  if (value is! Map) return fallback;
  return LeftState(
    tab: _readName(value['tab'], const [
      LeftTab.map,
      LeftTab.channels,
      LeftTab.log,
    ], fallback.tab),
    collapsed: _readBool(value['collapsed'], fallback.collapsed),
  );
}

EventPanelState _readEventPanel(Object? value, EventPanelState fallback) {
  if (value is! Map) return fallback;
  final open = value['open'];
  final folds = open is Map ? open : const <Object?, Object?>{};
  return EventPanelState(
    tab: _readName(value['tab'], RightTab.values, fallback.tab),
    collapsed: _readBool(value['collapsed'], fallback.collapsed),
    open: {
      for (final section in EventSection.values)
        if (_readBool(folds[section.name], fallback.open.contains(section)))
          section,
    },
  );
}

MapLegendState _readMapLegend(Object? value, MapLegendState fallback) {
  if (value is! Map) return fallback;
  return MapLegendState(
    locate: _readBool(value['locate'], fallback.locate),
    intensity: _readBool(value['intensity'], fallback.intensity),
  );
}

double _readWidth(Object? value, SideWidthLimits limits) =>
    value is num &&
        value == value.roundToDouble() &&
        value >= limits.min &&
        value <= limits.max
    ? value.toDouble()
    : limits.initial;

int _readChoice(Object? value, List<int> choices, int fallback) {
  for (final choice in choices) {
    if (value is num && value == choice) return choice;
  }
  return fallback;
}

HeliState _readHeli(Object? value, HeliState fallback) {
  if (value is! Map) return fallback.copyWith(end: null);
  final nslc = value['nslc'];
  return HeliState(
    nslc: nslc is String && Nslc.tryParse(nslc) != null ? nslc : null,
    follow: _readBool(value['follow'], fallback.follow),
    lineS: _readChoice(value['line_s'], heliLineSeconds, fallback.lineS),
    spanH: _readChoice(value['span_h'], heliSpanHours, fallback.spanH),
    filter: readStoredFilter(value['filter']) ?? fallback.filter,
    kind: wireEnumOrNull(RowKind.values, value['kind']) ?? fallback.kind,
  );
}
