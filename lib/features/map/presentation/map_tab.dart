/// The map: the stations, the earthquakes and how the current one was located.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/display/station_health.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/map/domain/map_focus.dart';
import 'package:quakeneko_pocket/features/map/domain/map_hit.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';
import 'package:quakeneko_pocket/features/map/presentation/locate_overlay.dart';
import 'package:quakeneko_pocket/features/map/presentation/map_legend.dart';
import 'package:quakeneko_pocket/features/map/presentation/map_tip.dart';
import 'package:quakeneko_pocket/features/map/presentation/mark_shapes.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_mode.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/stations/station_menu.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Where the map starts: Taiwan.
const MapCamera _start = MapCamera((lat: 23.65, lon: 121), 6.5);

/// A fit goes no closer, and showing one point goes this close.
const double _fitZoom = 6.8;

const double _fitPadding = 28;
const Duration _fitTime = Duration(milliseconds: 400);
const Duration _flyTime = Duration(milliseconds: 600);

/// The day of the automatic events moves in whole minutes, and not with every
/// notice of the engine's clock.
const double _clockStep = 60;

enum _Tool { picker, base, stations, event, circles, catalog, labels, action }

/// The map of a window.
///
/// A tap on a station draws its vertical or takes it away, and one on an
/// earthquake opens it; what was touched is said beside it. A long press on a
/// station opens its menu. The map goes to an event that is opened or located,
/// and back when it is closed.
class MapTab extends StatefulWidget {
  /// The tab. [visible] is false while another tab covers it: the map is kept
  /// and left alone until it shows again.
  const MapTab({
    required this.onOpenAnalysis,
    required this.onOpenHelicorder,
    this.visible = true,
    this.intensity,
    super.key,
  });

  /// Opens the analysis of a channel.
  final ValueChanged<String> onOpenAnalysis;

  /// Opens the helicorder of a channel.
  final ValueChanged<String> onOpenHelicorder;

  /// Whether the user sees it.
  final bool visible;

  /// The intensity mode. Without one the map has the location mode alone.
  final MapModeBuilder? intensity;

  @override
  State<MapTab> createState() => _MapTabState();
}

class _MapTabState extends State<MapTab> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final bool _live = _scope.mode == WindowMode.live;
  late final _rows = _scope.workspace.slice((state) => state.rows);
  late final _legend = _scope.workspace.slice((state) => state.mapLegend);
  late final _focus = _scope.workspace.slice((state) => state.mapFocus);
  late final Listenable _content = Listenable.merge([
    _scope.session.stations,
    _scope.session.qc,
    _scope.session.liveChannels,
    _scope.session.event,
    _scope.session.catalog,
    _scope.session.autoEvents,
    _scope.session.monitorCircles,
    _scope.config.map,
    _scope.config.general,
    _rows,
    _legend,
  ]);
  late final Listenable _clock = Listenable.merge([
    _scope.session.stats,
    _scope.session.monitor,
  ]);

  final QnMapController _map = QnMapController(_start);
  final MenuController _menu = MenuController();

  double? _minute;
  MapHit? _touched;

  /// The mark under a mouse, whose tip goes before the touched one's.
  MapHit? _hovered;
  Station? _menuStation;

  /// Whether the last press of a mouse only closed the station menu.
  bool _closedMenu = false;

  FitMemo _fitMemo = fitStart;
  _Goal _goal = _Goal.none;
  int _focusSeq = 0;
  bool _placed = false;

  final _Memo<Map<String, StationHealth>> _healthMemo = _Memo();
  final _Memo<_StationView> _stationMemo = _Memo();
  final _Memo<_Drawn<CatalogMark>> _catalogMemo = _Memo();
  final _Memo<_Drawn<AutoMark>> _autoMemo = _Memo();
  final _Memo<_WorkspaceView> _workspaceMemo = _Memo();
  final _Memo<GeoJson> _circleMemo = _Memo();
  final _Memo<GeoJson> _originMemo = _Memo();
  final _Memo<List<StyleLayer>> _layerMemo = _Memo();

  SessionState get _state => _scope.session.state;

  @override
  void initState() {
    super.initState();
    _minute = _minuteNow();
    _content.addListener(_onContent);
    _clock.addListener(_onClock);
    _focus.addListener(_followFocus);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_placed) return;
    _placed = true;
    _fitToEvent();
    _followFocus();
  }

  @override
  void didUpdateWidget(MapTab old) {
    super.didUpdateWidget(old);
    if (widget.visible && !old.visible) {
      _minute = _minuteNow();
      _fitToEvent();
    }
  }

  @override
  void dispose() {
    _content.removeListener(_onContent);
    _clock.removeListener(_onClock);
    _focus.removeListener(_followFocus);
    _map.dispose();
    super.dispose();
  }

  void _onContent() {
    _fitToEvent();
    // Behind another tab nobody sees it; it is built again when it shows.
    if (widget.visible) setState(() {});
  }

  void _onClock() {
    final minute = _minuteNow();
    if (minute == _minute || !widget.visible) return;
    setState(() => _minute = minute);
  }

  /// The engine's clock, or a replay's, in whole minutes.
  double? _minuteNow() {
    final now = _state.monitor?.replay?.now ?? _state.stats.now;
    return now == null || !now.isFinite
        ? null
        : (now / _clockStep).floorToDouble() * _clockStep;
  }

  // What is drawn. Each part is made again when what it is made of changes,
  // and is the same object until then: the map writes only new ones.

  Map<String, StationHealth> get _health => _healthMemo(
    [_state.stations, if (_live) _state.liveChannels, _state.qc],
    () => healthByStation(
      _state.stations,
      HealthContext(
        liveChannels: _live ? _state.liveChannels : null,
        stationQc: _state.qc.stations,
        channelQc: _state.qc.channels,
      ),
    ),
  );

  _StationView get _stations => _stationMemo(
    [
      _state.stations,
      _rows.value,
      _state.event,
      _state.monitorCircles,
      _state.qc,
      _health,
    ],
    () {
      final located = locateStations(_state.event, _state.monitorCircles);
      final measured = magnitudeStations(_state.event, _state.monitorCircles);
      final marks = stationMarks(
        _state.stations,
        shown: shownStations(_rows.value),
        forMagnitude: measured,
        forLocation: located,
        qc: _state.qc.stations,
        health: {
          for (final MapEntry(:key, :value) in _health.entries)
            key: value.level,
        },
      );
      return (
        marks: marks,
        data: stationCollection(marks),
        codes: codeCollection(marks),
        byCode: {for (final station in _state.stations) station.code: station},
        hasEvent: located.isNotEmpty || measured.isNotEmpty,
      );
    },
  );

  _Drawn<CatalogMark> get _catalog {
    final shown = _scope.config.map.value.showCatalog;
    final loadedId = _state.event?.reference?.catalogId;
    return _catalogMemo([shown, _state.catalog, loadedId], () {
      final marks = catalogMarks(
        shown ? _state.catalog?.items ?? const [] : const [],
        loadedId: loadedId,
      );
      return (marks: marks, data: catalogCollection(marks));
    });
  }

  _Drawn<AutoMark> get _automatic {
    final openedId = _state.event?.autoId;
    return _autoMemo([_state.autoEvents, _minute, openedId], () {
      final marks = autoMarks(
        _state.autoEvents,
        now: _minute,
        openedId: openedId,
      );
      return (marks: marks, data: autoCollection(marks));
    });
  }

  _WorkspaceView get _workspaceEvents {
    final event = _state.event;
    return _workspaceMemo([event?.events, event?.currentId], () {
      final marks = workspaceMarks(
        event?.events ?? const [],
        currentId: event?.currentId,
      );
      return (
        marks: marks,
        data: workspaceCollection(marks),
        numbers: numberCollection(marks),
      );
    });
  }

  GeoJson get _circles {
    final shown = _scope.config.map.value.showCircles;
    return _circleMemo(
      [shown, _state.event, _state.monitorCircles, _state.stations],
      () => shown
          ? circleCollection(
              arrivalCircles(
                _state.event,
                _stations.byCode,
                _state.monitorCircles,
              ),
            )
          : emptyCollection,
    );
  }

  GeoJson get _origin =>
      _originMemo([_state.event], () => originCollection(_state.event));

  // Where the map goes.

  MapBounds? get _allStations =>
      MapBounds.of(_stations.marks.map((mark) => mark.at));

  static MapBounds? _around(EventFocus? focus) =>
      focus == null ? null : MapBounds.of(focusPoints(focus));

  void _fitStations() {
    final bounds = _allStations;
    if (bounds == null) return;
    // A code hangs to the right of its dot: the easternmost stays on the map.
    final codes = _scope.config.map.value.showLabels
        ? codeOffset + _widestCode()
        : 0;
    _map.fit(
      bounds,
      padding:
          const EdgeInsets.all(_fitPadding) +
          EdgeInsets.only(right: codes.toDouble()),
      maxZoom: _fitZoom,
      duration: _fitTime,
    );
  }

  double _widestCode() {
    final painter = TextPainter(
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    );
    var widest = 0.0;
    for (final mark in _stations.marks) {
      painter
        ..text = TextSpan(
          text: codeText(mark.code),
          style: context.qnText.micro,
        )
        ..layout();
      widest = math.max(widest, painter.width);
    }
    painter.dispose();
    return widest.ceilToDouble();
  }

  void _fitEvent(MapBounds bounds) => _map.fit(
    bounds,
    padding: const EdgeInsets.all(_fitPadding),
    maxZoom: _fitZoom,
    duration: _fitTime,
  );

  /// The current event, else the newest automatic one, else every station.
  void _fitAnything({required bool withCurrent}) {
    final bounds =
        (withCurrent ? _around(eventFocus(_state.event)) : null) ??
        _around(latestAutoFocus(_state.autoEvents));
    if (bounds == null) {
      _fitStations();
    } else {
      _fitEvent(bounds);
    }
  }

  /// Goes to an event that was opened or located, and back when it is closed.
  /// A hidden map waits until it shows.
  void _fitToEvent() {
    final step = fitTrigger(_fitMemo, _state.event);
    _fitMemo = step.memo;
    if (step.fit) {
      _goal = _Goal.event;
    } else if (step.exited) {
      _goal = _Goal.latest;
    }
    if (!widget.visible) return;
    switch (_goal) {
      case _Goal.none:
        return;
      case _Goal.event:
        final bounds = _around(eventFocus(_state.event));
        if (bounds == null) return;
        _goal = _Goal.none;
        _fitEvent(bounds);
      case _Goal.latest:
        if (latestAutoFocus(_state.autoEvents) == null &&
            _allStations == null) {
          return;
        }
        _goal = _Goal.none;
        _fitAnything(withCurrent: false);
    }
  }

  /// Another part of the page asked for a place.
  void _followFocus() {
    final focus = _focus.value;
    if (focus == null || focus.seq == _focusSeq) return;
    _focusSeq = focus.seq;
    // What was asked for last wins, also over a fit that waits for the map to
    // show.
    _goal = _Goal.none;
    switch (focus) {
      case MapFocusPoint(:final lat, :final lon):
        _map.move(
          MapCamera((lat: lat, lon: lon), _fitZoom),
          duration: _flyTime,
        );
      case MapFocusReset():
        _fitAnything(withCurrent: true);
    }
  }

  // Touches.

  MapHit? _hit(MapTouch touch, {bool stationsOnly = false}) => hitTest(
    touch.at,
    distance: touch.projection.distance,
    // The other mode draws the stations larger than this one's dots.
    reach: touch.mouse && !stationsOnly ? pointerReachPx : touchReach,
    stations: _stations.marks,
    workspace: stationsOnly ? const [] : _workspaceEvents.marks,
    automatic: stationsOnly ? const [] : _automatic.marks,
    catalog: stationsOnly ? const [] : _catalog.marks,
  );

  void _onTap(MapTouch touch) {
    final hit = _hit(touch);
    // A mouse has its tip already, and takes it along when it leaves.
    setState(() => _touched = touch.mouse ? null : hit);
    switch (hit) {
      case null:
        return;
      case StationHit(:final code):
        final station = _stations.byCode[code];
        if (station == null) return;
        _scope.workspace.toggleRows(stationClickChannels(station));
      case WorkspaceHit(:final id):
        // While a job runs the engine does not change the event. Opening one,
        // below, ends the job.
        final event = _state.event;
        if (id == event?.currentId || event?.pending != null) return;
        _scope.events.command(EventCommand.selectEvent(id));
      case AutoHit(:final id):
        _scope.events.open(OpenAction.autoEvent(id));
      case CatalogHit(:final id):
        _scope.events.open(OpenAction.catalogEvent(id));
    }
  }

  void _onHover(MapTouch? touch) {
    final hit = touch == null ? null : _hit(touch);
    if (hit?.at == _hovered?.at && hit.runtimeType == _hovered.runtimeType) {
      return;
    }
    setState(() => _hovered = hit);
  }

  void _onLongPress(MapTouch touch, {required bool stationsOnly}) {
    final hit = _hit(touch, stationsOnly: stationsOnly);
    if (hit is! StationHit) return;
    final station = _stations.byCode[hit.code];
    if (station == null) return;
    setState(() => _touched = _hovered = null);
    _menuStation = station;
    unawaited(Feedback.forLongPress(context));
    _menu.open(position: touch.projection.offsetOf(touch.at));
  }

  void _set(MapSettings Function(MapSettings map) change) =>
      unawaited(_scope.config.updateMap(change));

  @override
  Widget build(BuildContext context) => switch (widget.intensity) {
    final intensity? => intensity(
      context,
      map: _map,
      visible: widget.visible,
      page: _page,
    ),
    null => _page(context, null),
  };

  Widget _page(BuildContext context, MapModeView? mode) {
    final other = mode != null && mode.active ? mode : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _toolbar(context, hasModes: mode != null, other: other),
        Expanded(
          child: ClipRect(
            child: QnMenu(
              controller: _menu,
              entries: (context, _) => switch (_menuStation) {
                null => const [],
                final station => stationMenuEntries(
                  context,
                  StationMenuTarget(station),
                  onOpenAnalysis: widget.onOpenAnalysis,
                  onOpenHelicorder: widget.onOpenHelicorder,
                ),
              },
              anchor: (context, _) => _body(context, mode, other),
            ),
          ),
        ),
      ],
    );
  }

  Widget _body(BuildContext context, MapModeView? mode, MapModeView? other) {
    final tip = other == null ? _tip() : other.tip;
    return Stack(
      fit: StackFit.expand,
      children: [
        Listener(
          // The native map taps with the click that closes the menu.
          onPointerDown: (event) => _closedMenu =
              event.kind == PointerDeviceKind.mouse && _menu.isOpen,
          child: QnMap(
            controller: _map,
            base: _scope.config.map.value.base,
            visible: widget.visible,
            overlay:
                _overlay(context, only: other != null) +
                (mode?.overlay ?? MapOverlay.none),
            onTap: (touch) {
              if (!_closedMenu) (other?.onTap ?? _onTap)(touch);
            },
            onLongPress: (touch) =>
                _onLongPress(touch, stationsOnly: other != null),
            onHover: other == null ? _onHover : other.onHover,
            cursor: other == null && _hovered != null
                ? SystemMouseCursors.click
                : MouseCursor.defer,
          ),
        ),
        if (other?.caption case final caption?)
          Positioned(
            top: 6,
            left: 6,
            right: 6,
            child: IgnorePointer(
              child: Align(alignment: Alignment.topLeft, child: caption),
            ),
          ),
        Positioned.fill(
          left: 6,
          top: 6,
          right: 6,
          bottom: 6,
          child: Align(
            alignment: Alignment.bottomLeft,
            child: _legendBox(context, other),
          ),
        ),
        if (tip != null)
          Positioned.fill(
            child: MapTipFrame(controller: _map, at: tip.at, child: tip.child),
          ),
      ],
    );
  }

  /// The location mode's marks; with [only] the current event's alone, which
  /// the other mode draws under its own.
  MapOverlay _overlay(BuildContext context, {required bool only}) {
    final colors = context.qnColors;
    final text = context.qnText;
    final scaler = MediaQuery.textScalerOf(context);
    final codeSize = scaler.scale(text.micro.fontSize!);
    final numberSize = scaler.scale(text.sm.fontSize!);
    GeoJson unless(bool hidden, GeoJson Function() data) =>
        hidden ? emptyCollection : data();
    return MapOverlay(
      layers: _layerMemo(
        [colors, codeSize, numberSize],
        () => locateLayers(colors, codeSize: codeSize, numberSize: numberSize),
      ),
      sources: {
        MapSource.catalog: unless(only, () => _catalog.data),
        MapSource.automatic: unless(only, () => _automatic.data),
        MapSource.workspace: unless(only, () => _workspaceEvents.data),
        MapSource.circles: unless(only, () => _circles),
        MapSource.origin: _origin,
        MapSource.stations: unless(only, () => _stations.data),
        MapSource.codes: unless(
          only || !_scope.config.map.value.showLabels,
          () => _stations.codes,
        ),
        MapSource.numbers: unless(only, () => _workspaceEvents.numbers),
      },
      images: MarkImages.of(colors),
    );
  }

  ({LatLon at, Widget child})? _tip() {
    final hit = _hovered ?? _touched;
    if (hit == null) return null;
    final offsetSeconds = _scope.config.general.value.timezone.offsetSeconds;
    final event = _state.event;
    final child = switch (hit) {
      StationHit(:final code) => switch (_stations.byCode[code]) {
        null => null,
        final station => StationTip(
          station: station,
          qc: _state.qc.stations[code],
          use: _stations.marks.firstWhere((mark) => mark.code == code).use,
          hasEvent: _stations.hasEvent,
          health: _health[code],
        ),
      },
      WorkspaceHit(:final id) => switch (_find(
        event?.events,
        (e) => e.id == id,
      )) {
        null => null,
        final item => WorkspaceTip(
          event: item,
          current: id == event?.currentId,
          busy: event?.pending != null,
          offsetSeconds: offsetSeconds,
        ),
      },
      AutoHit(:final id) => switch (_find(
        _state.autoEvents,
        (e) => e.id == id,
      )) {
        null => null,
        final item => AutoTip(event: item, offsetSeconds: offsetSeconds),
      },
      CatalogHit(:final id) => switch (_find(
        _state.catalog?.items,
        (e) => e.id == id,
      )) {
        null => null,
        final item => CatalogTip(quake: item, offsetSeconds: offsetSeconds),
      },
    };
    return child == null ? null : (at: hit.at, child: child);
  }

  static T? _find<T>(Iterable<T>? items, bool Function(T item) test) =>
      items?.where(test).firstOrNull;

  Widget _legendBox(BuildContext context, MapModeView? other) {
    final colors = context.qnColors;
    final settings = _scope.config.map.value;
    final open = other == null ? _legend.value.locate : _legend.value.intensity;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (open)
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                color: colors.panel.withValues(alpha: 0.92),
                borderRadius: QnRadius.all,
                border: Border.all(color: colors.border),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child:
                    other?.legend ??
                    MapLegend(
                      entries: LegendEntry.of(
                        live: _live,
                        catalog: _live && settings.showCatalog,
                        circles: settings.showCircles,
                      ),
                    ),
              ),
            ),
          ),
        QnPressable(
          expanded: open,
          onPressed: () => other == null
              ? _scope.workspace.setMapLegend(locate: !open)
              : _scope.workspace.setMapLegend(intensity: !open),
          builder: (context, state) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: state.lit
                  ? colors.raised
                  : colors.panel.withValues(alpha: 0.92),
              borderRadius: QnRadius.all,
              border: Border.all(color: colors.border),
            ),
            child: Text(
              AppLocalizations.of(context).mapLegend,
              style: context.qnText.microMuted,
            ),
          ),
        ),
      ],
    );
  }

  Widget _toolbar(
    BuildContext context, {
    required bool hasModes,
    required MapModeView? other,
  }) {
    final l10n = AppLocalizations.of(context);
    final settings = _scope.config.map.value;
    final hasStations = _stations.marks.isNotEmpty;
    final event = _around(eventFocus(_state.event));

    FittingGroup<_Tool> action(
      _Tool id,
      String label, {
      required String tooltip,
      required String reason,
      required VoidCallback? onPressed,
      bool separator = false,
    }) => FittingGroup(
      id: id,
      separator: separator,
      child: QnButton(
        label: label,
        variant: QnButtonVariant.ghost,
        tooltip: tooltip,
        reason: reason,
        onPressed: onPressed,
      ),
      entries: (_) => [
        QnMenuItem(
          label: label,
          onPressed: onPressed,
          reason: onPressed == null ? reason : null,
        ),
      ],
    );

    FittingGroup<_Tool> toggle(
      _Tool id,
      String label, {
      required bool on,
      required MapSettings Function(MapSettings map, {required bool on}) change,
      bool separator = false,
    }) {
      void flip() => _set((map) => change(map, on: !on));
      return FittingGroup(
        id: id,
        separator: separator,
        child: QnButton(
          label: label,
          variant: QnButtonVariant.ghost,
          selected: on,
          onPressed: flip,
        ),
        entries: (_) => [
          QnMenuItem(
            label: label,
            checked: on,
            keepOpen: true,
            onPressed: flip,
          ),
        ],
      );
    }

    FittingGroup<_Tool> tool(_Tool id, MapTool tool) => FittingGroup(
      id: id,
      separator: false,
      child: tool.child,
      entries: tool.entries,
    );

    String baseName(MapBase base) => switch (base) {
      MapBase.standard => l10n.mapBaseStandard,
      MapBase.terrain => l10n.mapBaseTerrain,
      MapBase.streets => l10n.mapBaseStreets,
    };

    return QnBar(
      children: [
        Expanded(
          child: FittingRow<_Tool>(
            priority: const [
              _Tool.picker,
              _Tool.event,
              _Tool.stations,
              _Tool.base,
              _Tool.labels,
              _Tool.circles,
              _Tool.catalog,
              _Tool.action,
            ],
            leading: hasModes
                ? QnSegmented<MapMode>(
                    semanticLabel: l10n.mapMode,
                    value: settings.mode,
                    onSelected: (mode) {
                      setState(() => _touched = _hovered = null);
                      _set((map) => map.copyWith(mode: mode));
                    },
                    segments: [
                      QnSegment(
                        value: MapMode.locate,
                        label: l10n.mapModeLocate,
                      ),
                      QnSegment(
                        value: MapMode.intensity,
                        label: l10n.mapModeIntensity,
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
            groups: [
              if (other?.picker case final picker?) tool(_Tool.picker, picker),
              FittingGroup(
                id: _Tool.base,
                separator: hasModes,
                child: QnSegmented<MapBase>(
                  semanticLabel: l10n.mapBase,
                  value: settings.base,
                  onSelected: (base) => _set((map) => map.copyWith(base: base)),
                  segments: [
                    for (final base in MapBase.values)
                      QnSegment(value: base, label: baseName(base)),
                  ],
                ),
                entries: (_) => [
                  QnMenuHeading(l10n.mapBase),
                  for (final base in MapBase.values)
                    QnMenuItem(
                      label: baseName(base),
                      checked: base == settings.base,
                      onPressed: () => _set((map) => map.copyWith(base: base)),
                    ),
                ],
              ),
              action(
                _Tool.stations,
                l10n.mapFitStations,
                separator: true,
                tooltip: l10n.mapFitStationsTip,
                reason: l10n.mapNoStations,
                onPressed: hasStations ? _fitStations : null,
              ),
              action(
                _Tool.event,
                l10n.mapFitEvent,
                tooltip: l10n.mapFitEventTip,
                reason: l10n.mapNoEvent,
                onPressed: event == null ? null : () => _fitEvent(event),
              ),
              if (other?.action case final action?)
                tool(_Tool.action, action)
              else if (other == null) ...[
                toggle(
                  _Tool.circles,
                  l10n.mapShowCircles,
                  separator: true,
                  on: settings.showCircles,
                  change: (map, {required on}) => map.copyWith(showCircles: on),
                ),
                if (_live)
                  toggle(
                    _Tool.catalog,
                    l10n.mapShowCatalog,
                    on: settings.showCatalog,
                    change: (map, {required on}) =>
                        map.copyWith(showCatalog: on),
                  ),
                toggle(
                  _Tool.labels,
                  l10n.mapShowLabels,
                  on: settings.showLabels,
                  change: (map, {required on}) => map.copyWith(showLabels: on),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Where the map has yet to go.
enum _Goal { none, event, latest }

typedef _Drawn<T> = ({List<T> marks, GeoJson data});

typedef _WorkspaceView = ({
  List<WorkspaceMark> marks,
  GeoJson data,
  GeoJson numbers,
});

typedef _StationView = ({
  List<StationMark> marks,
  GeoJson data,
  GeoJson codes,
  Map<String, Station> byCode,
  bool hasEvent,
});

/// A value that is made again only when what it is made of has changed.
class _Memo<T> {
  List<Object?>? _from;
  late T _value;

  T call(List<Object?> from, T Function() make) {
    final old = _from;
    var same = old != null && old.length == from.length;
    for (var i = 0; same && i < from.length; i++) {
      final a = old![i];
      final b = from[i];
      // The session shares what has not changed, so an object is compared by
      // identity; only plain values are compared by content.
      same = identical(a, b) || (a is num || a is String) && a == b;
    }
    if (!same) {
      _value = make();
      _from = from;
    }
    return _value;
  }
}
