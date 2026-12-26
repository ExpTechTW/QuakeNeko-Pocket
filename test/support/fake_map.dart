/// A map without a native view: it records what the page draws and lets a test
/// touch it.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/map/map_surface.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';

/// Puts a [FakeMap] in the place of every native map until the test ends.
///
/// One is enough for a page with one map. With more, the last one made answers.
FakeMap useFakeMap() {
  final map = FakeMap();
  debugMapSurfaceBuilder = map._build;
  addTearDown(() => debugMapSurfaceBuilder = null);
  return map;
}

/// See [useFakeMap].
final class FakeMap implements MapSurfaceController {
  /// The last data of each source.
  final Map<String, Map<String, Object?>> sources = {};

  /// The sources in the order they were written.
  final List<String> writes = [];

  /// The images, by name.
  final Map<String, MapImage> images = {};

  /// Every camera asked for.
  final List<(MapCamera, Duration)> moves = [];

  /// Whether it draws.
  bool paused = false;

  MapSurfaceSpec? _spec;
  String? _style;

  /// The style it shows, decoded.
  Map<String, Object?> get style => jsonDecode(_style!) as Map<String, Object?>;

  /// The ids of the style's layers, bottom to top.
  List<String> get layers => [
    for (final layer in style['layers']! as List<Object?>)
      (layer! as Map<String, Object?>)['id']! as String,
  ];

  /// The properties of the features of the source [id].
  List<Map<String, Object?>> features(String id) => [
    for (final feature in sources[id]!['features']! as List<Object?>)
      (feature! as Map<String, Object?>)['properties']! as Map<String, Object?>,
  ];

  /// Taps the place [at]. Pump afterwards.
  void tap(LatLon at) => _spec!.onTap(at);

  /// Rests a finger on the place [at]. Pump afterwards.
  void longPress(LatLon at) => _spec!.onLongPress(at);

  /// Moves the camera as a finger does. Pump afterwards.
  void pan(MapCamera camera) => _spec!.onCamera(camera);

  Widget _build(MapSurfaceSpec spec) => _FakeSurface(this, spec);

  void _show(MapSurfaceSpec spec) {
    _spec = spec;
    if (spec.style == _style) return;
    _style = spec.style;
    sources.clear();
    images.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (identical(_spec, spec) || _spec?.style == spec.style) {
        _spec!.onStyleLoaded();
      }
    });
  }

  @override
  Future<void> setSource(String id, String geoJson) async {
    sources[id] = jsonDecode(geoJson) as Map<String, Object?>;
    writes.add(id);
  }

  @override
  Future<void> addImage(MapImage image, double devicePixelRatio) async {
    images[image.name] = image;
  }

  @override
  Future<void> moveCamera(MapCamera camera, Duration duration) async {
    moves.add((camera, duration));
    _spec?.onCamera(camera);
  }

  @override
  Future<void> setPaused({required bool paused}) async => this.paused = paused;
}

class _FakeSurface extends StatefulWidget {
  const _FakeSurface(this.map, this.spec);

  final FakeMap map;
  final MapSurfaceSpec spec;

  @override
  State<_FakeSurface> createState() => _FakeSurfaceState();
}

class _FakeSurfaceState extends State<_FakeSurface> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => widget.spec.onCreated(widget.map),
    );
    widget.map
      .._style = null
      .._show(widget.spec);
  }

  @override
  void didUpdateWidget(_FakeSurface old) {
    super.didUpdateWidget(old);
    widget.map._show(widget.spec);
  }

  @override
  Widget build(BuildContext context) =>
      ColoredBox(color: basemapSurfaces(Theme.of(context).brightness).first);
}
