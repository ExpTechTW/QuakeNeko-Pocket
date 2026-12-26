/// The history query's stations on a map.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/review/domain/history_targets.dart';
import 'package:quakeneko_pocket/features/review/domain/picker_stations.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_query.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

const _taiwan = MapBounds(south: 21, west: 118.2, north: 26.2, east: 126.2);
const _japan = MapBounds(south: 29.5, west: 128, north: 43, east: 146.5);

/// How close the map starts, where it has the room.
const double _startZoom = 5.8;

/// Farther out the archives are not asked: the area has more stations than
/// they answer for.
const double _minProbeZoom = 3.2;

/// How close a jump to a station goes, when the map is not closer already.
const double _jumpZoom = 6.2;

/// How long the camera rests before the archives are asked.
const Duration _settle = Duration(milliseconds: 320);
const Duration _moveTime = Duration(milliseconds: 380);

const EdgeInsets _padding = EdgeInsets.all(8);

/// How far from a mark a finger may land.
const double _reach = 22;

const String _available = 'picker-available';
const String _selected = 'picker-selected';

/// The box of places a map shows. [HistoryRegion.minLon] is the larger one
/// where the map crosses the date line, which the engine reads that way.
HistoryRegion visibleRegion(MapProjection projection) {
  final from = projection.placeAt(Offset.zero);
  final to = projection.placeAt(projection.size.bottomRight(Offset.zero));
  final whole = to.lon - from.lon >= 359.5;
  double wrap(double lon) => (lon + 180) % 360 - 180;
  return (
    minLat: to.lat,
    maxLat: from.lat,
    minLon: whole ? -180 : wrap(from.lon),
    maxLon: whole ? 180 : wrap(to.lon),
  );
}

/// The picker's map: a `HistoryMapBuilder`.
///
/// It asks the archives what they have in the area it shows once the camera
/// rests, and draws only stations with data in the query's window. A tap
/// selects one or takes it back.
class HistoryStationMap extends StatefulWidget {
  /// The map of [query].
  const HistoryStationMap({required this.query, super.key});

  /// The query it selects for.
  final HistoryQuery query;

  @override
  State<HistoryStationMap> createState() => _HistoryStationMapState();
}

class _HistoryStationMapState extends State<HistoryStationMap> {
  /// Made with the size of the map: the first camera depends on it.
  QnMapController? _controller;
  Size _size = Size.zero;

  // ------------------------------------------------------------- the marks

  List<HistorySourceOption> _sources = const [];
  Map<String, HistorySourceCatalog> _catalogs = const {};
  Set<String> _keys = const {};
  String _search = '';
  List<PickerStation> _stations = const [];
  GeoJson _availableDots = emptyCollection;
  GeoJson _selectedDots = emptyCollection;
  List<StyleLayer> _layers = const [];

  /// The station tapped last, which the card at the bottom is about.
  String? _touched;

  /// The one under a mouse, before that.
  String? _hovered;
  bool _boxing = false;

  // ------------------------------------------------------------ the probes

  Timer? _rest;
  Object? _scope;

  /// The areas the archives answered for in [_scope].
  final Set<HistoryRegion> _answered = {};
  HistoryRegion? _asking;
  bool _tooWide = false;
  bool _asked = false;
  bool _failed = false;

  HistoryQuery get _query => widget.query;

  @override
  void initState() {
    super.initState();
    _scope = _scopeOf(_query);
    _collect();
    _query.addListener(_onQuery);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _layers = _layersOf(OverlayInk(context.qnColors));
  }

  @override
  void didUpdateWidget(HistoryStationMap old) {
    super.didUpdateWidget(old);
    if (identical(old.query, _query)) return;
    old.query.removeListener(_onQuery);
    _query.addListener(_onQuery);
    _collect();
    _rescope();
  }

  @override
  void dispose() {
    _rest?.cancel();
    _query.removeListener(_onQuery);
    _controller?.dispose();
    super.dispose();
  }

  static Object _scopeOf(HistoryQuery query) => (
    query.start,
    query.span,
    query.refreshCount,
    query.sources.map((source) => source.id).join('|'),
  );

  void _onQuery() {
    if (_scopeOf(_query) != _scope) _rescope();
    if (_collect()) setState(() {});
  }

  /// Another window, or a refresh: nothing that was answered holds.
  void _rescope() {
    setState(() {
      _scope = _scopeOf(_query);
      _answered.clear();
      _asking = null;
      _asked = _failed = false;
    });
    _askSoon();
  }

  /// The controller of a map of [size]. Another size shows another area, so
  /// the archives are asked again.
  QnMapController _controllerFor(Size size) {
    if (size != _size) {
      _size = size;
      _askSoon();
    }
    if (_controller case final controller?) return controller;
    // All of Taiwan, also on a map as low as a phone's.
    final camera = fitCamera(
      _taiwan,
      size: size,
      padding: _padding,
      maxZoom: _startZoom,
    );
    final controller = _controller = QnMapController(
      camera ?? const MapCamera((lat: 23.8, lon: 122), _startZoom),
    );
    controller.camera.addListener(_onCamera);
    return controller;
  }

  void _onCamera() {
    final tooWide = _controller!.camera.value.zoom < _minProbeZoom;
    if (tooWide != _tooWide) setState(() => _tooWide = tooWide);
    _askSoon();
  }

  void _askSoon() {
    _rest?.cancel();
    _rest = Timer(_settle, () => unawaited(_ask()));
  }

  Future<void> _ask() async {
    final projection = _controller?.projection;
    if (projection == null || _tooWide || _query.range == null) return;
    // The keyboard leaves a strip of the map, and goes again.
    if (MediaQuery.viewInsetsOf(context).bottom > 0) return;
    final region = visibleRegion(projection);
    double tenth(double degrees) => (degrees * 10).roundToDouble() / 10;
    final area = (
      minLat: tenth(region.minLat),
      maxLat: tenth(region.maxLat),
      minLon: tenth(region.minLon),
      maxLon: tenth(region.maxLon),
    );
    if (area == _asking) return;
    if (_answered.contains(area)) {
      setState(() {
        _asking = null;
        _failed = false;
      });
      return;
    }
    final scope = _scope;
    setState(() {
      _asking = area;
      _failed = false;
    });
    final answered = await _query.probe(region);
    if (!mounted || scope != _scope) return;
    if (answered) _answered.add(area);
    // The camera went on meanwhile: the area it rests on now has its own turn.
    if (_asking != area) return;
    setState(() {
      _asking = null;
      _asked = true;
      _failed = !answered;
    });
  }

  // --------------------------------------------------------------- choosing

  /// Reads the stations again; false when none of them changed.
  bool _collect() {
    final keys = _query.keys;
    if (identical(_catalogs, _query.catalogs) &&
        _search == _query.search &&
        setEquals(_keys, keys) &&
        listEquals(_sources, _query.sources)) {
      return false;
    }
    _catalogs = _query.catalogs;
    _search = _query.search;
    _keys = keys;
    _sources = _query.sources;
    _stations = pickerStations(
      sources: _sources,
      catalogs: _catalogs,
      keys: _keys,
      search: _search,
    );
    GeoJson dots({required bool selected}) => featureCollection([
      for (final station in _stations)
        if (station.selected == selected)
          pointFeature(station.at, {'sta': station.station.sta}),
    ]);
    _availableDots = dots(selected: false);
    _selectedDots = dots(selected: true);
    return true;
  }

  /// [at] on the copy of the world the camera looks at.
  static LatLon _near(LatLon at, MapProjection projection) {
    final turns = (projection.camera.center.lon - at.lon) / 360;
    return (lat: at.lat, lon: at.lon + 360 * turns.round());
  }

  List<String> _inside(Rect box) {
    final projection = _controller?.projection;
    if (projection == null) return const [];
    return [
      for (final station in _stations)
        if (box.contains(projection.offsetOf(_near(station.at, projection))))
          station.key,
    ];
  }

  PickerStation? _hit(MapTouch touch) {
    final projection = touch.projection;
    final finger = _near(touch.at, projection);
    PickerStation? nearest;
    var distance = touch.mouse ? pointerReachPx : _reach;
    for (final station in _stations) {
      final away = projection.distance(finger, _near(station.at, projection));
      if (away > distance) continue;
      nearest = station;
      distance = away;
    }
    return nearest;
  }

  void _onTap(MapTouch touch) {
    final station = _hit(touch);
    setState(() => _touched = touch.mouse ? null : station?.key);
    if (station != null) _query.toggleStation(station.key);
  }

  void _onHover(MapTouch? touch) {
    final key = touch == null ? null : _hit(touch)?.key;
    if (key != _hovered) setState(() => _hovered = key);
  }

  void _selectShown() {
    final size = _controller?.projection?.size;
    _query.addStations(
      size == null
          ? [for (final station in _stations) station.key]
          : _inside(Offset.zero & size),
    );
  }

  void _show(MapBounds bounds) {
    final camera = fitCamera(bounds, size: _size, padding: _padding);
    if (camera == null) return;
    // On a small map all of Japan is farther out than the archives are asked
    // for, and a button that goes there has to show stations.
    _controller?.move(
      MapCamera(camera.center, math.max(camera.zoom, _minProbeZoom)),
      duration: _moveTime,
    );
  }

  void _jumpTo(LatLon at) {
    final controller = _controller;
    controller?.move(
      MapCamera(at, math.max(controller.camera.value.zoom, _jumpZoom)),
      duration: _moveTime,
    );
  }

  // --------------------------------------------------------------- drawing

  static List<StyleLayer> _layersOf(OverlayInk ink) => [
    {
      'id': _available,
      'type': 'circle',
      'source': _available,
      'paint': {
        'circle-radius': 6,
        'circle-color': ink.foreground,
        'circle-opacity': 0.55,
        'circle-stroke-width': 1.5,
        'circle-stroke-color': ink.background,
      },
    },
    {
      'id': _selected,
      'type': 'circle',
      'source': _selected,
      'paint': {
        'circle-radius': 7.5,
        'circle-color': ink.accent,
        'circle-stroke-width': 2,
        'circle-stroke-color': ink.foreground,
      },
    },
    {
      'id': 'picker-names',
      'type': 'symbol',
      'source': _selected,
      'layout': {
        'text-field': const ['get', 'sta'],
        'text-font': mapFont,
        'text-size': 11,
        'text-anchor': 'left',
        'text-offset': const [1, 0],
      },
      'paint': {
        'text-color': ink.accent,
        'text-halo-color': ink.background,
        'text-halo-width': 1.4,
      },
    },
  ];

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final map = _map(context);
      // A phone in landscape has width to spare and no height.
      if (constraints.maxWidth >= 480 &&
          constraints.maxHeight < constraints.maxWidth * 0.6) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            Expanded(child: map),
            SizedBox(
              width: 176,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 2,
                  children: [
                    ..._controls(context, fill: true),
                    Wrap(spacing: 4, runSpacing: 2, children: _chosen()),
                  ],
                ),
              ),
            ),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          Wrap(spacing: 4, children: _controls(context, fill: false)),
          Expanded(child: map),
          if (_keys.isNotEmpty)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(spacing: 4, children: _chosen()),
            ),
        ],
      );
    },
  );

  List<Widget> _controls(BuildContext context, {required bool fill}) {
    final l10n = AppLocalizations.of(context);
    final jump = _query.jumpTargets.firstOrNull;
    final views = [
      for (final (label, bounds) in [
        (l10n.historyMapResetView, _taiwan),
        (l10n.historyMapViewJapan, _japan),
      ])
        QnButton(
          label: label,
          variant: QnButtonVariant.ghost,
          fill: fill,
          onPressed: () => _show(bounds),
        ),
    ];
    return [
      if (_stations.isNotEmpty)
        QnButton(
          label: l10n.historyMapSelectAvailable(n: '${_stations.length}'),
          icon: Icons.check_circle_outline,
          fill: fill,
          onPressed: _selectShown,
        ),
      QnButton(
        label: l10n.historyMapBoxSelect,
        icon: Icons.highlight_alt,
        selected: _boxing,
        fill: fill,
        onPressed: () => setState(() => _boxing = !_boxing),
      ),
      if (jump != null)
        QnButton(
          label: jump.name.isEmpty
              ? '${jump.net}.${jump.sta}'
              : '${jump.net}.${jump.sta} · ${jump.name}',
          icon: Icons.my_location,
          fill: fill,
          onPressed: () => _jumpTo((lat: jump.lat, lon: jump.lon)),
        ),
      if (fill)
        Row(
          spacing: 2,
          children: [for (final view in views) Expanded(child: view)],
        )
      else
        ...views,
    ];
  }

  /// Every selected station, also those outside the map; a tap takes one back.
  List<Widget> _chosen() => [
    for (final key in _keys)
      QnChip(
        key: ValueKey(key),
        label: historyKeyStation(key),
        icon: Icons.close,
        mono: true,
        onPressed: () => _query.toggleStation(key),
      ),
  ];

  Widget _map(BuildContext context) => ClipRRect(
    borderRadius: QnRadius.all,
    child: Stack(
      fit: StackFit.expand,
      children: [
        LayoutBuilder(
          builder: (context, constraints) => QnMap(
            controller: _controllerFor(constraints.biggest),
            overlay: MapOverlay(
              layers: _layers,
              sources: {_available: _availableDots, _selected: _selectedDots},
            ),
            onTap: _onTap,
            onHover: _onHover,
            cursor: _hovered == null
                ? MouseCursor.defer
                : SystemMouseCursors.click,
            boxing: _boxing,
            onBox: (box) => _query.addStations(_inside(box)),
          ),
        ),
        Positioned(
          top: 6,
          left: 6,
          right: 6,
          child: IgnorePointer(
            child: Align(alignment: Alignment.topLeft, child: _legend(context)),
          ),
        ),
        Positioned(
          left: 6,
          bottom: 6,
          // The scale and the credits have the other corner.
          right: 110,
          child: IgnorePointer(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: _hint(context),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _legend(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    Widget entry(Color fill, Color ring, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: fill,
            border: Border.all(color: ring, width: 1.5),
          ),
        ),
        Flexible(child: Text(label, style: text.micro)),
      ],
    );
    return _Card(
      child: Wrap(
        spacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          entry(
            colors.accent,
            colors.foreground,
            l10n.historyMapLegendSelected,
          ),
          entry(
            colors.foreground.withValues(alpha: 0.55),
            colors.background,
            l10n.historyMapLegendVerified(n: '${_stations.length}'),
          ),
          if (_asking != null)
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                QnSpinner(color: colors.mutedForeground),
                Text(l10n.historyMapScanning, style: text.microMuted),
              ],
            ),
        ],
      ),
    );
  }

  Widget _hint(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    PickerStation? touched;
    for (final station in _stations) {
      if (station.key == (_hovered ?? _touched)) touched = station;
    }
    if (touched != null) {
      final PickerStation(:station, :at, :sourceName) = touched;
      return _Card(
        child: Text.rich(
          TextSpan(
            text: station.code,
            style: text.monoMicro.copyWith(fontWeight: FontWeight.w600),
            children: [
              TextSpan(
                text:
                    '  ${[if (station.name.isNotEmpty) station.name, sourceName, latLonText(at.lat, at.lon)].join(' · ')}',
                style: text.microMuted,
              ),
            ],
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      );
    }
    final problem = _tooWide
        ? l10n.historyMapZoomInHint
        : _failed
        ? l10n.reviewDeskProbeFailed
        : _asked && _asking == null && _stations.isEmpty
        ? l10n.historyMapScanNone
        : null;
    final message =
        problem ?? (_boxing ? l10n.historyMapHintBox : l10n.reviewDeskMapHint);
    return _Card(
      child: Text(
        message,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: problem != null
            ? text.micro.copyWith(color: context.qnColors.warn)
            : text.microMuted,
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: context.qnColors.panel.withValues(alpha: 0.9),
      borderRadius: QnRadius.allSmall,
      border: Border.all(color: context.qnColors.border),
    ),
    child: child,
  );
}
