/// The native map behind a small interface, so that everything above it runs
/// without one.
library;

import 'dart:async';
import 'dart:math' show Point;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/shared/map/map_geo.dart';
import 'package:quakeneko_pocket/shared/map/map_layers.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';

/// Drives one native map.
abstract interface class MapSurfaceController {
  /// Gives the source [id] of the style its data, encoded GeoJSON.
  Future<void> setSource(String id, String geoJson);

  /// Adds or replaces [image] in the style, for a screen of
  /// [devicePixelRatio].
  Future<void> addImage(MapImage image, double devicePixelRatio);

  /// Moves the camera, at once without a [duration].
  Future<void> moveCamera(MapCamera camera, Duration duration);

  /// Stops or starts drawing. A paused map keeps everything it has.
  Future<void> setPaused({required bool paused});
}

/// What a surface shows, and whom it tells.
@immutable
class MapSurfaceSpec {
  /// A map with [style], a style in JSON, that starts at [initialCamera].
  const MapSurfaceSpec({
    required this.style,
    required this.initialCamera,
    required this.onCreated,
    required this.onStyleLoaded,
    required this.onCamera,
    required this.onTap,
    required this.onLongPress,
  });

  /// The style in JSON. Another one replaces the whole style.
  final String style;

  /// Where the map starts.
  final MapCamera initialCamera;

  /// Called once the map can be driven, again when it had to be made anew.
  final ValueChanged<MapSurfaceController> onCreated;

  /// Called when a style is ready. It has no image, and no data in its
  /// GeoJSON sources.
  final VoidCallback onStyleLoaded;

  /// Called with each camera of a move, and with its last.
  final ValueChanged<MapCamera> onCamera;

  /// Called for a tap.
  final ValueChanged<LatLon> onTap;

  /// Called when a finger has rested on the map.
  final ValueChanged<LatLon> onLongPress;
}

/// Makes the native map of a [MapSurfaceSpec].
typedef MapSurfaceBuilder = Widget Function(MapSurfaceSpec spec);

/// Replaces the native map in a widget test, where a platform view cannot run.
@visibleForTesting
MapSurfaceBuilder? debugMapSurfaceBuilder;

/// The map of [spec].
Widget buildMapSurface(MapSurfaceSpec spec) =>
    (debugMapSurfaceBuilder ?? _MapLibreSurface.new)(spec);

/// How far in and out the map goes. The vector tiles end at 9 and the streets
/// at 14; MapLibre stretches the last ones beyond.
const double mapMinZoom = 1;

/// See [mapMinZoom].
const double mapMaxZoom = 18;

class _MapLibreSurface extends StatefulWidget {
  const _MapLibreSurface(this.spec);

  final MapSurfaceSpec spec;

  @override
  State<_MapLibreSurface> createState() => _MapLibreSurfaceState();
}

class _MapLibreSurfaceState extends State<_MapLibreSurface> {
  /// After an iOS hot restart the engine can still own the platform view that
  /// had the first id, and the new one is never made. A new key asks for
  /// another id. Two tries are enough; a third would hide a real fault.
  static const _patience = Duration(seconds: 4);
  static const _tries = 3;

  int _attempt = 0;
  int _missed = 0;
  bool _created = false;
  Timer? _overdue;
  MapLibreMapController? _map;

  @override
  void initState() {
    super.initState();
    _watch();
  }

  @override
  void dispose() {
    _overdue?.cancel();
    super.dispose();
  }

  void _watch() {
    _overdue = Timer(_patience, () {
      if (!mounted || _created) return;
      if (++_missed >= _tries) {
        Log.warning('the map view did not start in $_tries tries');
        return;
      }
      setState(() => _attempt++);
      _watch();
    });
  }

  void _onCreated(int attempt, MapLibreMapController map) {
    if (attempt != _attempt || !mounted) return;
    _created = true;
    _missed = 0;
    _overdue?.cancel();
    _map = map;
    widget.spec.onCreated(
      _MapLibreController(map, onStuck: () => _remake(attempt)),
    );
  }

  /// A view that iOS kept without a window can fail to draw again. Only a new
  /// one helps then.
  void _remake(int attempt) {
    if (attempt != _attempt || !mounted) return;
    Log.warning('the map view did not draw again and is made anew');
    _created = false;
    _map = null;
    setState(() => _attempt++);
    _watch();
  }

  void _camera(CameraPosition? position) {
    if (position == null) return;
    widget.spec.onCamera(
      MapCamera((
        lat: position.target.latitude,
        lon: position.target.longitude,
      ), position.zoom),
    );
  }

  static LatLon _place(LatLng at) => (lat: at.latitude, lon: at.longitude);

  @override
  Widget build(BuildContext context) {
    final attempt = _attempt;
    final start = widget.spec.initialCamera;
    return MapLibreMap(
      key: ValueKey(attempt),
      styleString: widget.spec.style,
      initialCameraPosition: CameraPosition(
        target: LatLng(start.center.lat, start.center.lon),
        zoom: start.zoom,
      ),
      minMaxZoomPreference: const MinMaxZoomPreference(mapMinZoom, mapMaxZoom),
      trackCameraPosition: true,
      rotateGesturesEnabled: false,
      tiltGesturesEnabled: false,
      compassEnabled: false,
      dragEnabled: false,
      // Nothing uses the plugin's own annotations: without them a new style is
      // ready sooner.
      annotationOrder: const [],
      // The map writes who made its data itself, where it is always read. The
      // plugin cannot switch its button off, so it goes past the edge.
      attributionButtonPosition: AttributionButtonPosition.bottomRight,
      attributionButtonMargins: const Point(-4000, -4000),
      attributionButtonColor: Colors.transparent,
      // The panel around the map scrolls and slides; the map takes its drags.
      gestureRecognizers: const {
        Factory<OneSequenceGestureRecognizer>(_NativePointers.new),
      },
      onMapCreated: (map) => _onCreated(attempt, map),
      onStyleLoadedCallback: () {
        if (attempt == _attempt && mounted) widget.spec.onStyleLoaded();
      },
      onMapClick: (_, at) => widget.spec.onTap(_place(at)),
      onMapLongClick: (_, at) => widget.spec.onLongPress(_place(at)),
      onCameraMove: _camera,
      onCameraIdle: () => _camera(_map?.cameraPosition),
    );
  }
}

/// What the native map gets: everything but what the map widget does itself with a
/// mouse, the second button and a drag with Shift.
final class _NativePointers extends EagerGestureRecognizer {
  @override
  bool isPointerAllowed(PointerDownEvent event) =>
      super.isPointerAllowed(event) &&
      (event.kind != PointerDeviceKind.mouse ||
          !isMenuClick(event) && !shiftHeld);
}

final class _MapLibreController implements MapSurfaceController {
  _MapLibreController(this._map, {required this.onStuck});

  final MapLibreMapController _map;

  /// Called when the view cannot draw again.
  final VoidCallback onStuck;

  @override
  Future<void> setSource(String id, String geoJson) =>
      _map.setGeoJsonSourceEncoded(id, geoJson);

  @override
  Future<void> addImage(MapImage image, double devicePixelRatio) async {
    final png = await image.encode(devicePixelRatio);
    await _map.addImage(image.name, png);
  }

  @override
  Future<void> moveCamera(MapCamera camera, Duration duration) {
    final update = CameraUpdate.newLatLngZoom(
      LatLng(camera.center.lat, camera.center.lon),
      camera.zoom,
    );
    return duration == Duration.zero
        ? _map.moveCamera(update)
        : _map.animateCamera(update, duration: duration);
  }

  @override
  Future<void> setPaused({required bool paused}) async {
    try {
      await _map.setRenderPaused(paused);
    } on PlatformException catch (error) {
      if (error.code != 'map_resume_timeout') rethrow;
      // Without a window there is nothing to draw on, and nothing is wrong.
      final details = error.details;
      if (details is Map && details['window'] == false) return;
      onStuck();
    }
  }
}
