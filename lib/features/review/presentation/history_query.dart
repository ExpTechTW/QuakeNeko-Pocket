/// The history query of the review desk's 資料 tab: its window, its stations
/// and its fetches.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/features/review/domain/history_targets.dart';
import 'package:quakeneko_pocket/features/review/domain/history_window.dart';
import 'package:quakeneko_pocket/shared/ui/followed_draft.dart';

/// The region a list of stations is asked for without a map: Taiwan and the
/// Ryukyus.
const HistoryRegion defaultHistoryRegion = (
  minLat: 19.0,
  maxLat: 27.5,
  minLon: 118.0,
  maxLon: 126.2,
);

/// Edges of a region, degrees.
typedef HistoryRegion = ({
  double minLat,
  double maxLat,
  double minLon,
  double maxLon,
});

/// The history query of one desk.
///
/// It belongs to the desk and not to the tab that shows it: a hand-off loads,
/// and an event opens on its data, while the tab is folded or another page is
/// in front.
///
/// Start and span follow the data the desk holds until the user changes them.
/// After a hand-off they show that event's scope, and so do the stations, until
/// the user changes the time, the span or the stations.
final class HistoryQuery extends ChangeNotifier {
  /// The query of [_scope], a desk.
  HistoryQuery(this._scope) : _desk = _scope.desk! {
    final range = _desk.range;
    _start = initialDraft(
      _base.start,
      () => range == null
          ? tenSeconds(_scope.now - 900)
          : range.t0.floorToDouble(),
    );
    _span = initialDraft(
      _base.span,
      () => range == null ? 600 : rangeSpan(range.t0, range.t1),
    );
    _window = (start, span);
    _sources = [
      _desk,
      _scope.session.history,
      _scope.session.mseed,
      _scope.config,
    ];
    for (final source in _sources) {
      source.addListener(_onChange);
    }
    _notices = _scope.session.notices.listen((notice) {
      if (notice is HistoryNotice) _loader.onHistory(notice.history);
    });
    // Not here: a desk that opens on an event already has work to do, and
    // whoever made this may be in the middle of a build.
    scheduleMicrotask(_onChange);
  }

  final WindowScope _scope;
  final ReviewDesk _desk;
  late final List<Listenable> _sources;
  late final StreamSubscription<Notice> _notices;
  late final ReviewLoader _loader = ReviewLoader(open: _scope.events.open);

  late DraftState<double> _start;
  late DraftState<double> _span;
  late (double, double) _window;

  Map<String, HistorySourceCatalog> _catalogs = const {};
  Set<String>? _editedKeys;
  PickerMode? _editedMode;
  int _writes = 0;
  bool _pickerOpen = false;
  String _search = '';
  List<GlobalStationEntry> _jumpTargets = const [];
  Timer? _searchDelay;
  int _searchTurn = 0;
  int _refresh = 0;
  Object? _probeKey;
  int _probeTurn = 0;
  bool _listProbing = false;
  bool _listFailed = false;
  String? _refusal;
  bool _stepping = false;
  bool _again = false;
  bool _disposed = false;

  EngineWindow get _engine => _scope.window;

  ({double? start, double? span}) get _base {
    final mseed = _scope.session.mseed.value;
    final history = _scope.session.history.value;
    return historyQueryBase(
      mseed == null ? null : (t0: mseed.t0, t1: mseed.t1),
      history == null ? null : (t0: history.t0, t1: history.t1),
    );
  }

  // -------------------------------------------------------------- the window

  /// The window's start, epoch seconds.
  double get start => _desk.query?.start ?? _start.draft;

  /// Its length, seconds.
  double get span => _desk.query?.span ?? _span.draft;

  /// Now, whole seconds of the engine's clock.
  double get now => _scope.now.floorToDouble();

  /// What would be fetched; null when the start is not in the past.
  ({double t0, double t1})? get range {
    final from = start;
    final end = now;
    if (!from.isFinite || from >= end) return null;
    final to = from + span;
    return (t0: from, t1: to < end ? to : end);
  }

  /// The user's start: whole seconds, at least ten before now.
  void setStart(double epoch) {
    if (!epoch.isFinite) return;
    final latest = now - 10;
    final whole = epoch.floorToDouble();
    final next = whole < latest ? whole : latest;
    // The same start again is no change: a hand-off's scope goes on.
    if (_desk.query?.start == next) return;
    _endHandoff();
    _start = editDraft(_start, next);
    _onChange();
  }

  /// The user's span.
  void setSpan(double seconds) {
    if (_desk.query?.span == seconds) return;
    _endHandoff();
    _span = editDraft(_span, seconds);
    _onChange();
  }

  /// Half a window earlier or later, at least a minute.
  void step({required bool forward}) {
    final half = (span / 2).roundToDouble();
    final by = half < 60 ? 60.0 : half;
    setStart(start + (forward ? by : -by));
  }

  /// Whether a later window would still be in the past.
  bool get canStepForward => start + 10 < now - 10;

  // ------------------------------------------------------------ the stations

  /// The archives, in the user's order.
  List<HistorySourceOption> get sources => _scope.config.historySources.value;

  /// What the archives answered for this window, by source id.
  Map<String, HistorySourceCatalog> get catalogs => _catalogs;

  /// The stations the query shows and fetches, as history keys: the
  /// hand-off's, else the stored selection.
  Set<String> get keys =>
      _desk.query?.keys?.toSet() ??
      _editedKeys ??
      _scope.config.stations.value.historySelection.toSet();

  /// How many of [keys] an enabled archive has.
  int get stationCount => listedHistoryKeys(sources, keys).length;

  /// What a fetch would ask each archive for.
  List<HistoryFetchTarget> get targets =>
      buildHistoryTargets(sources, _catalogs, keys);

  /// Selects one station, or not.
  void toggleStation(String key) {
    final next = keys;
    if (!next.remove(key)) next.add(key);
    _select(next);
  }

  /// Adds stations.
  void addStations(Iterable<String> found) {
    if (found.isNotEmpty) _select(keys..addAll(found));
  }

  /// Selects every station of a source, or none when all are.
  void toggleSource(String sourceId) {
    final all = _keysOf(sourceId);
    final next = keys;
    next.containsAll(all) ? next.removeAll(all) : next.addAll(all);
    _select(next);
  }

  /// Selects every station the archives answered.
  void selectAvailable() =>
      _select(keys..addAll([for (final s in sources) ..._keysOf(s.id)]));

  /// Selects none.
  void clearStations() => _select({});

  List<String> _keysOf(String sourceId) => [
    for (final station in _catalogs[sourceId]?.stations ?? const <Station>[])
      historyStationKey(sourceId, station.code),
  ];

  /// A change of the stations is the user's: it starts from the ones on show
  /// and becomes the stored selection.
  void _select(Set<String> next) {
    _endHandoff();
    _editedKeys = next;
    _write({'history_selection': next.toList()});
  }

  /// Stores [patch]. Until the store has answered every change, what the user
  /// chose is shown: the second of two quick taps must start from the first.
  void _write(JsonMap patch) {
    _writes += 1;
    _onChange();
    unawaited(() async {
      try {
        await _scope.config.set(SectionName.stations, patch);
      } catch (error, stackTrace) {
        Log.handle(error, stackTrace, 'the station selection was not stored');
      }
      _writes -= 1;
      if (_writes > 0 || _disposed) return;
      _editedKeys = null;
      _editedMode = null;
      _onChange();
    }());
  }

  // -------------------------------------------------------------- the picker

  /// Whether the station picker is open.
  bool get pickerOpen => _pickerOpen;

  /// Opens or closes the picker.
  set pickerOpen(bool open) {
    if (_pickerOpen == open) return;
    _pickerOpen = open;
    _searchNow();
    _onChange();
  }

  /// Map or list.
  PickerMode get pickerMode =>
      _editedMode ?? _scope.config.stations.value.pickerMode;

  /// Shows the picker's map or its list, now and the next time.
  set pickerMode(PickerMode mode) {
    if (mode == pickerMode) return;
    _editedMode = mode;
    _write({'picker_mode': mode.wire});
  }

  /// What the picker's list is filtered by.
  String get search => _search;

  set search(String text) {
    if (_search == text) return;
    _search = text;
    _searchNow();
    notifyListeners();
  }

  /// Stations of the world that match [search], for the map to go to.
  List<GlobalStationEntry> get jumpTargets => _jumpTargets;

  /// Whether the archives are being asked for the list's stations.
  bool get listProbing => _listProbing;

  /// Whether no archive answered for the list's stations.
  bool get listFailed => _listFailed;

  /// Grows with every [refresh]: a map that asked for a region asks again.
  int get refreshCount => _refresh;

  /// Drops what the archives answered and asks again.
  void refresh() {
    _catalogs = const {};
    _refresh += 1;
    _onChange();
  }

  /// Asks the archives for the stations in [region] over [range] and adds them
  /// to [catalogs]. False when no archive answered, or the window has changed
  /// meanwhile: another window's stations may have no data in this one.
  Future<bool> probe(HistoryRegion region) async {
    final window = _window;
    final found = await _ask(region);
    if (found == null || _disposed || window != _window) return false;
    _merge(found);
    return true;
  }

  // --------------------------------------------------------------- the fetch

  /// Whether the engine is loading a window.
  bool get loading =>
      _scope.session.history.value?.state == HistoryState.loading;

  /// Whether 撈取 can start.
  bool get canFetch => !loading && range != null && targets.isNotEmpty;

  /// Why the engine did not take the last fetch, in its own words; null once
  /// another one started.
  String? get refusal => _refusal;

  /// Fetches the window. A hand-off's scope that was not changed is fetched as
  /// it came, and its event opens again on the data.
  void submit() {
    if (_desk.query case final query?) {
      if (!_fetchScope(query)) pickerOpen = true;
      return;
    }
    final range = this.range;
    if (range == null) return;
    if (!_fetch(range.t0, range.t1)) {
      pickerOpen = true;
      return;
    }
    // The query is the engine's now: its window, when it comes, shows here.
    _start = commitDraft(_start);
    _span = commitDraft(_span);
    _onChange();
  }

  @override
  void dispose() {
    _disposed = true;
    _searchDelay?.cancel();
    for (final source in _sources) {
      source.removeListener(_onChange);
    }
    unawaited(_notices.cancel());
    super.dispose();
  }

  // --------------------------------------------------------------- the steps

  void _onChange() {
    if (_disposed) return;
    if (_stepping) {
      _again = true;
      return;
    }
    _stepping = true;
    try {
      do {
        _again = false;
        _step();
      } while (_again);
    } finally {
      _stepping = false;
    }
    notifyListeners();
  }

  void _step() {
    final base = _base;
    _start = seeDraft(_start, base.start);
    _span = seeDraft(_span, base.span);
    _takePickTime();
    if (_scope.config.ready) {
      _openRange();
      _takeHandoff();
    }
    final window = (start, span);
    if (window != _window) {
      _window = window;
      _catalogs = const {};
    }
    _probeList();
  }

  /// A catalogue row sets the window and asks for the stations. It is the
  /// user's change, so a hand-off's scope ends.
  void _takePickTime() {
    final picked = _desk.pickTime;
    if (picked == null) return;
    _desk
      ..pickTimeDone(picked.seq)
      ..setQuery(null);
    _start = editDraft(_start, picked.t0.floorToDouble());
    _span = editDraft(_span, rangeSpan(picked.t0, picked.t1));
    _pickerOpen = true;
    _searchNow();
  }

  /// Fetches the range the desk was opened on, once; without a station the
  /// picker opens first.
  void _openRange() {
    final range = _desk.range;
    if (range == null || _desk.rangeDone) return;
    _desk.rangeFetched();
    if (!_fetch(range.t0, range.t1)) _pickerOpen = true;
  }

  /// Loads the event that was handed over: its scope is fetched, and its own
  /// picks and origin open once that has settled, because a fetch that lands
  /// replaces the workspace. The stations of its picks are asked for this once
  /// and never stored.
  void _takeHandoff() {
    final request = _desk.request;
    if (request == null) return;
    _desk.done(request.seq);
    final query = ScopeQuery.of(request.ref, archiveId: firstArchive(sources));
    _desk.setQuery(query);
    if (query != null) {
      // The scope's range stays when the scope ends.
      _start = commitDraft(editDraft(_start, query.start));
      _span = commitDraft(editDraft(_span, query.span));
      if (_fetchScope(query)) return;
    }
    // Without a time, or a station to ask for, the event opens as it is.
    unawaited(_loader.load(request.ref));
    _pickerOpen = true;
  }

  void _endHandoff() {
    final query = _desk.query;
    if (query == null) return;
    _desk.setQuery(null);
    _start = commitDraft(editDraft(_start, query.start));
    _span = commitDraft(editDraft(_span, query.span));
  }

  /// Starts a query of the user's; false without a station to ask for.
  bool _fetch(double t0, double t1) {
    final targets = this.targets;
    if (targets.isEmpty) return false;
    _desk.setScope(DeskQueryScope(t0: t0, t1: t1, stations: stationCount));
    unawaited(_settle(_send(t0, t1, targets)));
    return true;
  }

  /// Starts a hand-off's fetch and opens its event after it; false without a
  /// station to ask for.
  bool _fetchScope(ScopeQuery query) {
    final keys = query.keys?.toSet() ?? this.keys;
    // What the archives answered belongs to another window.
    final targets = buildHistoryTargets(sources, const {}, keys);
    if (targets.isEmpty) return false;
    final ScopeQuery(:ref, :t0, :t1) = query;
    _desk.setScope(
      DeskEventScope(
        kind: ref.kind,
        id: ref.id,
        t0: t0,
        t1: t1,
        stations: listedHistoryKeys(sources, keys).length,
      ),
    );
    unawaited(
      _settle(
        _loader.load(ref, (t0: t0, t1: t1, run: () => _send(t0, t1, targets))),
      ),
    );
    return true;
  }

  Future<void> _send(double t0, double t1, List<HistoryFetchTarget> targets) =>
      _engine.fetchHistory(t0, t1, [
        for (final target in targets) target.toJson(),
      ]);

  /// A fetch the engine takes reports itself by notices; one it refuses only
  /// throws.
  Future<void> _settle(Future<void> fetch) async {
    _refusal = null;
    try {
      await fetch;
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'the history fetch was refused');
      if (_disposed) return;
      _refusal = error is EngineCommandException ? error.message : '$error';
      notifyListeners();
    }
  }

  // -------------------------------------------------------------- the probes

  /// The list has no region of its own, so an empty one asks for the default
  /// region, once for each window.
  void _probeList() {
    final asks =
        _pickerOpen &&
        pickerMode == PickerMode.list &&
        range != null &&
        _catalogs.isEmpty &&
        sources.isNotEmpty;
    final key = asks
        ? (_window, sources.map((source) => source.id).join('|'), _refresh)
        : null;
    if (key == _probeKey) return;
    _probeKey = key;
    final turn = _probeTurn += 1;
    _listProbing = key != null;
    _listFailed = false;
    if (key == null) return;
    unawaited(() async {
      final found = await _ask(defaultHistoryRegion);
      if (_disposed || turn != _probeTurn) return;
      _listProbing = false;
      _listFailed = found == null;
      _catalogs = mergeCatalogs(_catalogs, found ?? const []);
      _onChange();
    }());
  }

  /// What the archives have in [region]; null when none of them answered.
  Future<List<HistorySourceCatalog>?> _ask(HistoryRegion region) async {
    final range = this.range;
    if (range == null || sources.isEmpty) return const [];
    try {
      final reply = await _engine.probeHistoryRegion(
        sourceIds: [for (final source in sources) source.id],
        minLat: region.minLat,
        maxLat: region.maxLat,
        minLon: region.minLon,
        maxLon: region.maxLon,
        t0: range.t0,
        t1: range.t1,
      );
      final found = objectsOf(reply, HistorySourceCatalog.fromJson);
      final none =
          found.isNotEmpty && found.every((catalog) => catalog.error != null);
      return none ? null : found;
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'the archives were not asked');
      return null;
    }
  }

  void _merge(List<HistorySourceCatalog> found) {
    final next = mergeCatalogs(_catalogs, found);
    if (identical(next, _catalogs)) return;
    _catalogs = next;
    _onChange();
  }

  void _searchNow() {
    _searchDelay?.cancel();
    final turn = _searchTurn += 1;
    final text = _search.trim();
    if (!_pickerOpen || text.length < 2) {
      _jumpTargets = const [];
      return;
    }
    _searchDelay = Timer(const Duration(milliseconds: 120), () async {
      List<GlobalStationEntry> found;
      try {
        final reply = await _engine.searchGlobalStations(text, limit: 12);
        found = objectsOf(reply, GlobalStationEntry.fromJson);
      } catch (error, stackTrace) {
        Log.handle(error, stackTrace, 'the station search failed');
        found = const [];
      }
      if (_disposed || turn != _searchTurn) return;
      _jumpTargets = found;
      notifyListeners();
    });
  }
}
