/// The stations of the servers on a map.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Where the map starts.
const MapCamera serverMapStart = MapCamera((lat: 24, lon: 121.5), 3.5);

const _taiwan = MapBounds(south: 21, west: 118.2, north: 26.2, east: 126.2);
const _japan = MapBounds(south: 29.5, west: 128, north: 43, east: 146.5);
const _world = MapCamera((lat: 20, lon: 125), 1.4);
const _moveTime = Duration(milliseconds: 350);

/// How far from a dot a finger may land.
const double _reach = 22;

/// A dot per station: a tap chooses it or takes the choice back, and a box
/// chooses every one in it.
class ServerStationsMap extends StatefulWidget {
  /// The map of [stations].
  const ServerStationsMap({
    required this.controller,
    required this.stations,
    required this.chosen,
    required this.onToggle,
    required this.onAdd,
    super.key,
  });

  /// Keeps the camera while the list is shown instead.
  final QnMapController controller;

  /// The listed stations; one without coordinates has no dot.
  final List<AvailableServerStation> stations;

  /// The codes of the chosen ones.
  final Set<String> chosen;

  /// A dot was tapped.
  final ValueChanged<String> onToggle;

  /// A box was drawn around these.
  final ValueChanged<List<String>> onAdd;

  @override
  State<ServerStationsMap> createState() => _ServerStationsMapState();
}

class _ServerStationsMapState extends State<ServerStationsMap> {
  bool _boxing = false;

  /// The station tapped last, which the card at the bottom is about.
  AvailableServerStation? _touched;

  /// The one under a mouse, before that.
  AvailableServerStation? _hovered;

  late List<({AvailableServerStation station, LatLon at})> _dots;
  late GeoJson _available;
  late GeoJson _selected;

  @override
  void initState() {
    super.initState();
    _collect();
  }

  @override
  void didUpdateWidget(ServerStationsMap old) {
    super.didUpdateWidget(old);
    if (!identical(old.stations, widget.stations)) {
      _collect();
    } else if (!identical(old.chosen, widget.chosen)) {
      _selected = _chosenDots();
    }
  }

  void _collect() {
    _dots = [
      for (final station in widget.stations)
        if (placeOf(station.lat, station.lon) case final at?)
          (station: station, at: at),
    ];
    _available = featureCollection([
      for (final dot in _dots) pointFeature(dot.at),
    ]);
    _selected = _chosenDots();
  }

  /// A source of their own: a choice then writes these few and not the
  /// thousands under them.
  GeoJson _chosenDots() => featureCollection([
    for (final dot in _dots)
      if (widget.chosen.contains(dot.station.code)) pointFeature(dot.at),
  ]);

  AvailableServerStation? _hit(MapTouch touch) {
    AvailableServerStation? nearest;
    var distance = touch.mouse ? pointerReachPx : _reach;
    for (final dot in _dots) {
      final away = touch.projection.distance(touch.at, dot.at);
      if (away > distance) continue;
      nearest = dot.station;
      distance = away;
    }
    return nearest;
  }

  void _onTap(MapTouch touch) {
    final station = _hit(touch);
    setState(() => _touched = touch.mouse ? null : station);
    if (station != null) widget.onToggle(station.code);
  }

  void _onHover(MapTouch? touch) {
    final station = touch == null ? null : _hit(touch);
    if (station != _hovered) setState(() => _hovered = station);
  }

  void _onBox(Rect box) {
    final projection = widget.controller.projection;
    if (projection == null) return;
    final found = [
      for (final dot in _dots)
        if (box.contains(projection.offsetOf(dot.at))) dot.station.code,
    ];
    if (found.isNotEmpty) widget.onAdd(found);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final l10n = AppLocalizations.of(context);
      final wide = constraints.maxWidth >= 520;
      final hint = Text(
        l10n.sourcesBrowserMapHint(n: '${_dots.length}'),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.qnText.microMuted,
      );
      void goTo(MapBounds bounds) => widget.controller.fit(
        bounds,
        padding: const EdgeInsets.all(24),
        duration: _moveTime,
      );
      final box = QnButton(
        label: l10n.historyMapBoxSelect,
        icon: Icons.highlight_alt,
        selected: _boxing,
        onPressed: () => setState(() => _boxing = !_boxing),
      );
      final views = [
        for (final (label, onPressed) in [
          (l10n.historyMapResetView, () => goTo(_taiwan)),
          (l10n.historyMapViewJapan, () => goTo(_japan)),
          (
            l10n.sourcesBrowserFocusWorld,
            () => widget.controller.move(_world, duration: _moveTime),
          ),
        ])
          QnButton(
            label: label,
            variant: QnButtonVariant.ghost,
            onPressed: onPressed,
          ),
      ];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (wide)
            Row(
              spacing: 4,
              children: [
                box,
                Expanded(child: hint),
                ...views,
              ],
            )
          else ...[
            Wrap(spacing: 4, children: [box, ...views]),
            hint,
          ],
          const SizedBox(height: 4),
          Expanded(
            child: ClipRRect(
              borderRadius: QnRadius.all,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  QnMap(
                    controller: widget.controller,
                    overlay: _overlay(context),
                    onTap: _onTap,
                    onHover: _onHover,
                    cursor: _hovered == null
                        ? MouseCursor.defer
                        : SystemMouseCursors.click,
                    boxing: _boxing,
                    onBox: _onBox,
                  ),
                  Positioned(
                    top: 6,
                    left: 6,
                    child: IgnorePointer(child: _legend(context, l10n)),
                  ),
                  if (_hovered ?? _touched case final station?)
                    Positioned(
                      left: 6,
                      bottom: 6,
                      right: 96,
                      child: IgnorePointer(
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: _StationCard(
                            station: station,
                            chosen: widget.chosen.contains(station.code),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      );
    },
  );

  MapOverlay _overlay(BuildContext context) {
    final ink = OverlayInk(context.qnColors);
    List<Object> byZoom(double far, double middle, double near) => [
      'interpolate',
      const ['linear'],
      const ['zoom'],
      1,
      far,
      5,
      middle,
      9,
      near,
    ];
    return MapOverlay(
      layers: [
        {
          'id': 'server-stations',
          'type': 'circle',
          'source': 'server-stations',
          'paint': {
            'circle-radius': byZoom(3, 5, 7),
            'circle-color': ink.ok,
            'circle-opacity': 0.9,
            'circle-stroke-width': 1,
            'circle-stroke-color': ink.background,
          },
        },
        {
          'id': 'server-stations-chosen',
          'type': 'circle',
          'source': 'server-stations-chosen',
          'paint': {
            'circle-radius': byZoom(5, 7, 8.5),
            'circle-color': ink.accent,
            'circle-stroke-width': 1.8,
            'circle-stroke-color': ink.foreground,
          },
        },
      ],
      sources: {
        'server-stations': _available,
        'server-stations-chosen': _selected,
      },
    );
  }

  Widget _legend(BuildContext context, AppLocalizations l10n) {
    final colors = context.qnColors;
    return _Card(
      child: Wrap(
        spacing: 10,
        children: [
          for (final (color, label) in [
            (colors.accent, l10n.sourcesBrowserSubscribed),
            (colors.ok, l10n.sourcesBrowserAvailable),
          ])
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                  ),
                ),
                Text(label, style: context.qnText.microMuted),
              ],
            ),
        ],
      ),
    );
  }
}

class _StationCard extends StatelessWidget {
  const _StationCard({required this.station, required this.chosen});

  final AvailableServerStation station;
  final bool chosen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    return _Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(station.code, style: text.monoSm),
              Text(
                l10n.sourcesBrowserChannelCount(
                  n: '${station.channels.length}',
                ),
                style: text.monoMicroMuted,
              ),
              if (chosen)
                Text(
                  l10n.sourcesBrowserSubscribed,
                  style: text.micro.copyWith(color: context.qnColors.accent),
                ),
            ],
          ),
          if (station.name.isNotEmpty)
            Text(
              station.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.microMuted,
            ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: context.qnColors.panel.withValues(alpha: 0.92),
      borderRadius: QnRadius.all,
      border: Border.all(color: context.qnColors.border),
    ),
    child: child,
  );
}
