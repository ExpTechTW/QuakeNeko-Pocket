/// Every change the page can make to itself.
///
/// Each action is a pure function of the state. One that changes nothing
/// returns the very same object, so a listener is only woken by a real change.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/workspace/auto_seen.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// The view shared by [rows]: the most common one, the earlier on a tie, and
/// the waveform when there are none.
RowKind activeRowKind(List<WaveRow> rows) {
  if (rows.isEmpty) return RowKind.wave;
  final counts = <RowKind, int>{};
  var best = rows.first.kind;
  var bestCount = 0;
  for (final row in rows) {
    final count = (counts[row.kind] ?? 0) + 1;
    counts[row.kind] = count;
    if (count > bestCount) {
      best = row.kind;
      bestCount = count;
    }
  }
  return best;
}

int _componentRank(String cha) {
  final last = cha.isEmpty ? '' : cha[cha.length - 1].toUpperCase();
  return switch (last) {
    'Z' => 0,
    'N' || '1' => 1,
    'E' || '2' => 2,
    _ => 3,
  };
}

int _compareComponents(String a, String b) {
  String part(List<String> parts, int i) => i < parts.length ? parts[i] : '';
  String band(String cha) =>
      cha.isEmpty ? '' : cha.substring(0, cha.length - 1);
  final (pa, pb) = (a.split('.'), b.split('.'));
  final (ca, cb) = (part(pa, 3), part(pb, 3));
  for (final order in [
    part(pa, 0).compareTo(part(pb, 0)),
    part(pa, 2).compareTo(part(pb, 2)),
    band(ca).compareTo(band(cb)),
    _componentRank(ca) - _componentRank(cb),
  ]) {
    if (order != 0) return order;
  }
  return ca.compareTo(cb);
}

/// [rows] with the channels of one station side by side in component order
/// (Z, N or 1, E or 2). Stations keep the order they first appear in.
List<WaveRow> groupStationRows(List<WaveRow> rows) {
  if (rows.length <= 1) return rows;
  final buckets = <String, List<WaveRow>>{};
  for (final row in rows) {
    final parts = row.nslc.split('.');
    final station = parts.length > 1 && parts[1].isNotEmpty
        ? parts[1]
        : row.nslc;
    (buckets[station] ??= []).add(row);
  }
  return [
    for (final group in buckets.values)
      ...group..sort((a, b) => _compareComponents(a.nslc, b.nslc)),
  ];
}

bool _sameList(List<String> a, List<String> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i += 1) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// The actions, on the state they change.
extension WorkspaceActions on WorkspaceState {
  // ------------------------------------------------------------------ rows

  /// Adds the channels not shown yet, beside the other components of their
  /// station. Without a [kind] they take the one the rows share.
  WorkspaceState addRows(Iterable<String> nslcs, {RowKind? kind}) {
    final rowKind = kind ?? activeRowKind(rows);
    final present = {for (final row in rows) row.nslc};
    final added = [
      for (final nslc in nslcs)
        if (present.add(nslc)) WaveRow(nslc, rowKind),
    ];
    if (added.isEmpty) return this;
    final next = groupStationRows([...rows, ...added]);
    return copyWith(
      rows: next,
      selection: selection.length > 1
          ? _inRowOrder(next, selection)
          : selection,
    );
  }

  /// Removes channels, with their place in the selection.
  WorkspaceState removeRows(Iterable<String> nslcs) {
    final gone = nslcs.toSet();
    final next = [
      for (final row in rows)
        if (!gone.contains(row.nslc)) row,
    ];
    if (next.length == rows.length) return this;
    return copyWith(
      rows: next,
      selection: [
        for (final nslc in selection)
          if (!gone.contains(nslc)) nslc,
      ],
      anchor: gone.contains(anchor) ? null : anchor,
    );
  }

  /// Removes the channels when all of them are shown, else adds the missing.
  WorkspaceState toggleRows(List<String> nslcs) {
    if (nslcs.isEmpty) return this;
    final present = {for (final row in rows) row.nslc};
    return nslcs.every(present.contains) ? removeRows(nslcs) : addRows(nslcs);
  }

  /// Moves a row up (negative) or down, stopping at the ends.
  WorkspaceState moveRow(String nslc, int delta) {
    final from = _indexOf(nslc);
    return from < 0 ? this : reorderRow(nslc, from + delta);
  }

  /// Moves a row to [target], stopping at the ends.
  WorkspaceState reorderRow(String nslc, int target) {
    final from = _indexOf(nslc);
    if (from < 0) return this;
    final to = target.clamp(0, rows.length - 1);
    if (to == from) return this;
    final next = [...rows];
    next.insert(to, next.removeAt(from));
    return copyWith(rows: next, selection: _inRowOrder(next, selection));
  }

  /// Draws the named rows as [kind].
  WorkspaceState setKind(Iterable<String> nslcs, RowKind kind) {
    final targets = nslcs.toSet();
    if (!rows.any((row) => targets.contains(row.nslc) && row.kind != kind)) {
      return this;
    }
    return copyWith(
      rows: [
        for (final row in rows)
          targets.contains(row.nslc) ? row.copyWith(kind: kind) : row,
      ],
    );
  }

  /// Draws every row as [kind].
  WorkspaceState setAllKind(RowKind kind) =>
      setKind([for (final row in rows) row.nslc], kind);

  /// Replaces every row. What was selected and is still there stays selected.
  WorkspaceState setRows(List<WaveRow> next) => _withRows(next);

  /// Shows exactly [nslcs], in their order, in the view the rows share: a
  /// channel preset. The pane never mixes views because of one.
  WorkspaceState replaceRows(Iterable<String> nslcs) {
    final kind = activeRowKind(rows);
    final next = [for (final nslc in nslcs.toSet()) WaveRow(nslc, kind)];
    var same = next.length == rows.length;
    for (var i = 0; same && i < next.length; i += 1) {
      same = next[i] == rows[i];
    }
    return same ? this : _withRows(next);
  }

  /// Shows what a file or a history query brought in: its verticals, or every
  /// channel when it has none, over the whole range it covers. The left panel
  /// unfolds, and the history starts over: the windows in it belong to other
  /// data.
  WorkspaceState showLoaded(List<String> channels, {double? t0, double? t1}) {
    final verticals = [
      for (final nslc in channels)
        if (nslc.toUpperCase().endsWith('Z')) nslc,
    ];
    final kind = activeRowKind(rows);
    final next = groupStationRows([
      for (final nslc in verticals.isEmpty ? channels : verticals)
        WaveRow(nslc, kind),
    ]);
    final first = next.isEmpty ? null : next.first.nslc;
    final covered =
        t0 != null && t1 != null && t0.isFinite && t1.isFinite && t1 > t0;
    return copyWith(
      rows: next,
      selection: [?first],
      anchor: first,
      left: left.copyWith(collapsed: false),
      window: covered ? FixedWindow(t0, t1) : window,
      history: const [],
    );
  }

  // ---------------------------------------------------------------- events

  /// Shows an opened event's channels, keeping the user's own for when the
  /// event is left. They are kept once: going from one event to the next does
  /// not make the first event's channels the user's.
  WorkspaceState enterEventRows(Iterable<String> nslcs) {
    final kind = activeRowKind(rows);
    final next = groupStationRows([
      for (final nslc in nslcs.toSet()) WaveRow(nslc, kind),
    ]);
    return copyWith(
      savedRows: savedRows ?? rows,
      savedWindow: savedWindow ?? window,
    )._withRows(next);
  }

  /// Shows an opened event's time range, keeping the user's window for when the
  /// event is left.
  WorkspaceState enterEventWindow(
    TimeWindow next, {
    bool push = false,
    double? now,
  }) {
    final saved = savedWindow ?? window;
    final updated = setWindow(next, push: push, now: now);
    return updated.savedWindow == saved
        ? updated
        : updated.copyWith(savedWindow: saved);
  }

  /// Puts back the channels and window from before the event was opened.
  WorkspaceState restoreSavedRows() {
    if (savedRows == null && savedWindow == null) return this;
    return copyWith(
      savedRows: null,
      savedWindow: null,
      window: switch (savedWindow) {
        LiveWindow(:final spanS) => LiveWindow(clampSpan(spanS)),
        final FixedWindow fixed => fixed,
        null => window,
      },
    )._withRows(savedRows ?? rows);
  }

  // ------------------------------------------------------------- selection

  /// Selects a row. A row that is not shown changes nothing.
  WorkspaceState select(String nslc, [SelectMode mode = SelectMode.only]) {
    final index = _indexOf(nslc);
    if (index < 0) return this;
    switch (mode) {
      case SelectMode.only:
        return _withSelection([nslc], nslc);
      case SelectMode.toggle:
        return _withSelection(
          selection.contains(nslc)
              ? [
                  for (final item in selection)
                    if (item != nslc) item,
                ]
              : _inRowOrder(rows, [...selection, nslc]),
          nslc,
        );
      case SelectMode.range:
        final from = anchor == null ? -1 : _indexOf(anchor!);
        if (from < 0) return _withSelection([nslc], nslc);
        final (lo, hi) = (math.min(from, index), math.max(from, index));
        return _withSelection([
          for (final row in rows.sublist(lo, hi + 1)) row.nslc,
        ], anchor);
    }
  }

  /// Selects every row.
  WorkspaceState selectAll() => _withSelection([
    for (final row in rows) row.nslc,
  ], anchor ?? (rows.isEmpty ? null : rows.first.nslc));

  /// Selects nothing.
  WorkspaceState clearSelection() => _withSelection(const [], null);

  /// Selects the row above.
  WorkspaceState selectPrev() => _step(-1);

  /// Selects the row below.
  WorkspaceState selectNext() => _step(1);

  // ---------------------------------------------------------------- window

  /// Shows [next]. With [push] the window it replaces goes on the history; with
  /// [now] a fixed window is moved back so it does not end in the future.
  WorkspaceState setWindow(TimeWindow next, {bool push = false, double? now}) {
    final TimeWindow target;
    switch (next) {
      case LiveWindow(:final spanS):
        target = LiveWindow(clampSpan(spanS));
      case FixedWindow(:final t0, :final t1):
        if (!(t1 > t0)) return this;
        target = now == null ? next : fixedWindowBy(t0, t1, now);
    }
    if (window == target) return this;
    return push ? _navigate(target) : copyWith(window: target);
  }

  /// The span the user chose from the menu: a live window keeps following now,
  /// a fixed one keeps its middle.
  WorkspaceState setSpan(double span, double now) => switch (window) {
    LiveWindow() => setWindow(LiveWindow(span), push: true),
    FixedWindow(:final t0, :final t1) => setWindow(
      FixedWindow((t0 + t1) / 2 - span / 2, (t0 + t1) / 2 + span / 2),
      push: true,
      now: now,
    ),
  };

  /// The window before this one. Going back to live also leaves the event.
  WorkspaceState back() {
    if (history.isEmpty) return this;
    final previous = history.last;
    final next = copyWith(
      window: previous,
      history: history.sublist(0, history.length - 1),
    );
    if (previous is! LiveWindow) return next;
    return next.copyWith(savedWindow: null).restoreSavedRows();
  }

  /// Follows now again, with the channels and the span from before the event.
  WorkspaceState goLive() {
    final target = LiveWindow(clampSpan((savedWindow ?? window).span));
    final hadSavedWindow = savedWindow != null;
    final restored = restoreSavedRows();
    if (restored.window == target) return restored;
    return hadSavedWindow
        ? restored.copyWith(window: target)
        : restored._navigate(target);
  }

  /// Moves the window by [fraction] of its span; positive is later.
  ///
  /// A live window cannot move later. Moving it earlier fixes it.
  WorkspaceState pan(double fraction, double now) {
    if (!fraction.isFinite || fraction == 0) return this;
    if (window is LiveWindow && (fraction > 0 || !now.isFinite)) return this;
    final (:t0, :t1) = window.edges(now);
    final shift = fraction * (t1 - t0);
    return _navigate(fixedWindowBy(t0 + shift, t1 + shift, now));
  }

  /// Multiplies the span around the middle: 2 is out, 0.5 is in. Live stays
  /// live.
  WorkspaceState zoom(double factor, double now) {
    if (!(factor > 0)) return this;
    switch (window) {
      case LiveWindow(:final spanS):
        return _navigate(LiveWindow(clampSpan(spanS * factor)));
      case FixedWindow(:final t0, :final t1):
        final span = clampSpan((t1 - t0) * factor);
        final mid = (t0 + t1) / 2;
        return _navigate(fixedWindowBy(mid - span / 2, mid + span / 2, now));
    }
  }

  /// Shows `[a, b]`, in either order. Shorter than [boxMinS] does nothing.
  WorkspaceState boxZoom(double a, double b, double now) {
    if (!a.isFinite || !b.isFinite) return this;
    final t0 = math.min(a, b);
    final length = math.max(a, b) - t0;
    if (length < boxMinS) return this;
    return _navigate(fixedWindowBy(t0, t0 + clampSpan(length), now));
  }

  /// A fixed window of the same span with [t] at [at] of its width.
  WorkspaceState goTo(double t, double now, {double at = 0.5}) {
    if (!t.isFinite) return this;
    final span = clampSpan(window.span);
    final t0 = t - at * span;
    return _navigate(fixedWindowBy(t0, t0 + span, now));
  }

  /// One step of a drag: the plot shows `[t0, t0 + span]`.
  ///
  /// A live window stays live until it has moved into the past. A drag may run
  /// past now, so that the plot stays under the finger; [settleDrag] brings it
  /// back.
  WorkspaceState dragTo(
    double t0,
    double span,
    double now, {
    required bool push,
  }) {
    if (window is LiveWindow && !(t0 + span < now)) return this;
    return setWindow(FixedWindow(t0, t0 + span), push: push);
  }

  /// The finger is up: the window no longer ends in the future.
  WorkspaceState settleDrag(double now) =>
      window is FixedWindow ? setWindow(window, now: now) : this;

  // ---------------------------------------------------------------- filter

  /// Filters the waves. A filter that is not `none` is remembered.
  WorkspaceState setFilter(WaveFilter next) => filter == next
      ? this
      : copyWith(filter: next, lastFilter: next.isNone ? lastFilter : next);

  /// Off when on, else the last filter that was on.
  WorkspaceState toggleFilter() {
    if (!filter.isNone) {
      return copyWith(filter: const WaveFilter.none(), lastFilter: filter);
    }
    final next = lastFilter.isNone ? defaultLastFilter : lastFilter;
    return copyWith(filter: next, lastFilter: next);
  }

  // ---------------------------------------------------------------- panels

  /// Arms the next tap to pick [phase]; null disarms.
  WorkspaceState setArmed(PickPhase? phase) =>
      armed == phase ? this : copyWith(armed: phase);

  /// The left panel's tab or fold.
  WorkspaceState setLeft({LeftTab? tab, bool? collapsed}) {
    final next = left.copyWith(
      tab: tab ?? left.tab,
      collapsed: collapsed ?? left.collapsed,
    );
    return next == left ? this : copyWith(left: next);
  }

  /// The right column's tab, fold, or the folds of its sections.
  WorkspaceState setEventPanel({
    RightTab? tab,
    bool? collapsed,
    Map<EventSection, bool> open = const {},
  }) {
    final next = eventPanel.copyWith(
      tab: tab ?? eventPanel.tab,
      collapsed: collapsed ?? eventPanel.collapsed,
      open: {
        for (final section in EventSection.values)
          if (open[section] ?? eventPanel.open.contains(section)) section,
      },
    );
    return next == eventPanel ? this : copyWith(eventPanel: next);
  }

  /// Opens or closes the map's legend in one mode or both.
  WorkspaceState setMapLegend({bool? locate, bool? intensity}) {
    final next = mapLegend.copyWith(
      locate: locate ?? mapLegend.locate,
      intensity: intensity ?? mapLegend.intensity,
    );
    return next == mapLegend ? this : copyWith(mapLegend: next);
  }

  /// The left panel's width, within its limits.
  WorkspaceState setLeftWidth(double width) {
    final next = clampSideWidth(width, leftWidthLimits);
    return next == leftWidth ? this : copyWith(leftWidth: next);
  }

  /// The right column's width, within its limits.
  WorkspaceState setRightWidth(double width) {
    final next = clampSideWidth(width, rightWidthLimits);
    return next == rightWidth ? this : copyWith(rightWidth: next);
  }

  /// The helicorder, changed by [change].
  WorkspaceState updateHeli(HeliState Function(HeliState heli) change) {
    final next = change(heli);
    return next == heli ? this : copyWith(heli: next);
  }

  /// The crosshair; null hides it.
  WorkspaceState setCursor(Cursor? next) =>
      cursor == next ? this : copyWith(cursor: next);

  /// The selected pick; null selects none.
  WorkspaceState setSelectedPick(String? id) =>
      selectedPick == id ? this : copyWith(selectedPick: id);

  /// The log has been read up to [count] lines.
  WorkspaceState setLogSeen(int count) =>
      logSeen == count ? this : copyWith(logSeen: count);

  /// The listed automatic events have been seen.
  WorkspaceState markAutoSeen(Iterable<AutoEventItem> items) {
    final next = markSeen(autoSeen, items);
    return identical(next, autoSeen) ? this : copyWith(autoSeen: next);
  }

  // ---------------------------------------------------------------- modals

  /// Opens [next] in the one modal slot. While one is open another neither
  /// covers nor replaces it.
  WorkspaceState openModal(WorkspaceModal next) =>
      modal != null ? this : copyWith(modal: next);

  /// Closes the open modal. Response files picked meanwhile are asked about
  /// next.
  WorkspaceState closeModal() {
    if (pendingResponses.isNotEmpty) {
      return copyWith(
        modal: WorkspaceModal.responseImport(pendingResponses),
        pendingResponses: const [],
      );
    }
    return modal == null ? this : copyWith(modal: null);
  }

  /// Asks how to use response files: now, or once the open modal closes. A path
  /// asked about already is not asked about twice.
  WorkspaceState askResponses(Iterable<String> paths) {
    final fresh = [
      for (final path in paths.toSet())
        if (path.isNotEmpty) path,
    ];
    if (modal == null) {
      return fresh.isEmpty
          ? this
          : copyWith(modal: WorkspaceModal.responseImport(fresh));
    }
    final asked = switch (modal) {
      ResponseImportModal(:final paths) => paths,
      _ => const <String>[],
    };
    final queued = [
      for (final path in fresh)
        if (!asked.contains(path) && !pendingResponses.contains(path)) path,
    ];
    return queued.isEmpty
        ? this
        : copyWith(pendingResponses: [...pendingResponses, ...queued]);
  }

  // ------------------------------------------------------- one-shot requests

  /// Flies the map to a point, whichever tab is open.
  WorkspaceState focusMap(({double lat, double lon})? at) {
    if (at == null || !at.lat.isFinite || !at.lon.isFinite) return this;
    return copyWith(
      mapFocus: MapFocus.point(lat: at.lat, lon: at.lon, seq: _nextMapSeq),
    );
  }

  /// Returns the map to the active event, the latest earthquake, or all
  /// stations.
  WorkspaceState resetMapFocus() =>
      copyWith(mapFocus: MapFocus.reset(seq: _nextMapSeq));

  /// Unfolds the left panel on the map, and flies there when told where.
  WorkspaceState showOnMap([({double lat, double lon})? at]) =>
      setLeft(tab: LeftTab.map, collapsed: false).focusMap(at);

  /// Unfolds the inspector and [section], and asks it to scroll there. The
  /// other sections keep their folds.
  WorkspaceState revealSection(EventSection section) =>
      setEventPanel(collapsed: false, open: {section: true}).copyWith(
        inspectorReveal: InspectorReveal(
          section: section,
          seq: (inspectorReveal?.seq ?? 0) + 1,
        ),
      );

  /// The inspector has scrolled for request [seq].
  WorkspaceState clearReveal(int seq) =>
      inspectorReveal?.seq == seq ? copyWith(inspectorReveal: null) : this;

  /// The desk once the user starts an automatic pick: the map on the left, the
  /// location section on the right. One of the two times the page arranges
  /// itself; the other is a review hand-off.
  WorkspaceState showAutoPickLayout() => setLeft(
    tab: LeftTab.map,
    collapsed: false,
  ).revealSection(EventSection.locate);

  /// The desk when an event is handed to it: the data tab with the event's
  /// scope on the left, the inspector on the right.
  WorkspaceState showHandOffLayout() => setLeft(
    tab: LeftTab.data,
    collapsed: false,
  ).setEventPanel(collapsed: false);

  // --------------------------------------------------------------- helpers

  int get _nextMapSeq => (mapFocus?.seq ?? 0) + 1;

  int _indexOf(String nslc) => rows.indexWhere((row) => row.nslc == nslc);

  List<String> _inRowOrder(List<WaveRow> rows, Iterable<String> keys) {
    final wanted = keys.toSet();
    return [
      for (final row in rows)
        if (wanted.contains(row.nslc)) row.nslc,
    ];
  }

  WorkspaceState _withRows(List<WaveRow> next) {
    if (identical(next, rows)) return this;
    final kept = {for (final row in next) row.nslc};
    return copyWith(
      rows: next,
      selection: _inRowOrder(next, selection),
      anchor: kept.contains(anchor) ? anchor : null,
    );
  }

  WorkspaceState _withSelection(List<String> next, String? nextAnchor) =>
      _sameList(selection, next) && anchor == nextAnchor
      ? this
      : copyWith(selection: next, anchor: nextAnchor);

  WorkspaceState _navigate(TimeWindow next) {
    if (window == next) return this;
    final pushed = [...history, window];
    return copyWith(
      window: next,
      history: pushed.length > historyMax
          ? pushed.sublist(pushed.length - historyMax)
          : pushed,
    );
  }

  WorkspaceState _step(int delta) {
    if (rows.isEmpty) return this;
    final focus = anchor ?? (selection.isEmpty ? null : selection.last);
    final at = focus == null ? -1 : _indexOf(focus);
    final next = at < 0
        ? (delta > 0 ? 0 : rows.length - 1)
        : (at + delta).clamp(0, rows.length - 1);
    final nslc = rows[next].nslc;
    return _withSelection([nslc], nslc);
  }
}
