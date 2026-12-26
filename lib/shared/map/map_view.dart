/// The map widget: a base, an overlay as data, a camera, taps, the scale and
/// who made the data.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/shared/map/map_box_select.dart';
import 'package:quakeneko_pocket/shared/map/map_geo.dart';
import 'package:quakeneko_pocket/shared/map/map_layers.dart';
import 'package:quakeneko_pocket/shared/map/map_style.dart';
import 'package:quakeneko_pocket/shared/map/map_surface.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';

export 'package:quakeneko_pocket/shared/map/map_geo.dart';
export 'package:quakeneko_pocket/shared/map/map_layers.dart';
export 'package:quakeneko_pocket/shared/map/map_style.dart';

/// Moves the camera of a [QnMap] and says where it is.
///
/// A move asked for before the map has a size or a native view waits for them,
/// and only the last one is made.
class QnMapController {
  /// The map starts at [start].
  QnMapController(MapCamera start) : _camera = ValueNotifier(start);

  final ValueNotifier<MapCamera> _camera;
  _QnMapState? _map;
  _Move? _waiting;

  /// The camera, with every step of a move.
  ValueListenable<MapCamera> get camera => _camera;

  /// The pixels of places now; null before the map has a size.
  MapProjection? get projection {
    final size = _map?._size;
    return size == null || size.isEmpty
        ? null
        : MapProjection(_camera.value, size);
  }

  /// Goes to [camera], at once without a [duration].
  void move(MapCamera camera, {Duration duration = Duration.zero}) =>
      _go((_) => camera, duration);

  /// Shows all of [bounds], no closer than [maxZoom].
  void fit(
    MapBounds bounds, {
    EdgeInsets padding = const EdgeInsets.all(28),
    double maxZoom = mapMaxZoom,
    Duration duration = Duration.zero,
  }) => _go(
    (size) => fitCamera(
      bounds,
      size: size,
      padding: padding,
      maxZoom: maxZoom,
      minZoom: mapMinZoom,
    ),
    duration,
  );

  void _go(MapCamera? Function(Size size) camera, Duration duration) {
    _waiting = (camera: camera, duration: duration);
    // The camera tells its listeners, and they cannot rebuild during a build.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback(
        (_) => _map?._moveIfReady(),
      );
    } else {
      _map?._moveIfReady();
    }
  }

  /// Lets go of its listeners.
  void dispose() => _camera.dispose();
}

typedef _Move = ({MapCamera? Function(Size size) camera, Duration duration});

/// The place that was touched, with the pixels of the map at that moment.
/// [mouse] is more exact than a finger: it means the mark it is on.
typedef MapTouch = ({LatLon at, MapProjection projection, bool mouse});

/// A map of [base] with [overlay] over it.
///
/// Keep it in the tree while its panel is hidden and set [visible] to false:
/// the native map then stops drawing, nothing is written to it, and what has
/// changed meanwhile is written once when it shows again.
class QnMap extends StatefulWidget {
  /// The map that [controller] moves.
  const QnMap({
    required this.controller,
    this.base = MapBase.standard,
    this.overlay = MapOverlay.none,
    this.visible = true,
    this.onTap,
    this.onLongPress,
    this.onHover,
    this.cursor = MouseCursor.defer,
    this.boxing = false,
    this.onBox,
    super.key,
  });

  /// Moves the camera, and has where the map starts. For one map at a time.
  final QnMapController controller;

  /// The base map.
  final MapBase base;

  /// What is drawn over it.
  final MapOverlay overlay;

  /// Whether anybody can see it.
  final bool visible;

  /// Called for a tap.
  final ValueChanged<MapTouch>? onTap;

  /// Called when a finger has rested on the map, or for the second button of a
  /// mouse.
  final ValueChanged<MapTouch>? onLongPress;

  /// Told where a mouse stands, and null when it has left.
  final ValueChanged<MapTouch?>? onHover;

  /// The shape of the pointer.
  final MouseCursor cursor;

  /// Whether a drag draws a box for [onBox] instead of moving the map.
  final bool boxing;

  /// Called with a box in the map's own pixels: while [boxing], and for a drag
  /// of a mouse with Shift. Without it such a drag zooms to the box.
  final ValueChanged<Rect>? onBox;

  @override
  State<QnMap> createState() => _QnMapState();
}

class _QnMapState extends State<QnMap> {
  late final AppLifecycleListener _lifecycle;

  late final MapCamera _start = widget.controller._camera.value;
  MapSurfaceController? _surface;
  Size _size = Size.zero;
  bool _onScreen = true;
  bool _paused = false;

  String _style = '';
  MapBase? _styleBase;
  Brightness? _styleTheme;
  MapOverlay? _styleOverlay;

  /// Whether the style that is on the map now is ready for data.
  bool _ready = false;

  /// What the style has. A new style has nothing.
  final Map<String, GeoJson> _written = {};
  final Set<MapImage> _images = {};
  bool _writing = false;

  /// Whether the press the native map tells about is a mouse's.
  bool _byMouse = false;

  /// What a mouse draws with Shift.
  final ValueNotifier<Rect?> _box = ValueNotifier(null);
  Offset _boxFrom = Offset.zero;

  /// The camera the wheel went to last. The native map answers a burst of steps
  /// with cameras that are already past.
  ({MapCamera camera, Duration at})? _wheeled;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: () => _setOnScreen(false),
      onShow: () => _setOnScreen(true),
    );
    widget.controller._map = this;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _buildStyle();
  }

  @override
  void didUpdateWidget(QnMap old) {
    super.didUpdateWidget(old);
    if (!identical(old.controller, widget.controller)) {
      if (identical(old.controller._map, this)) old.controller._map = null;
      widget.controller._map = this;
    }
    _buildStyle();
    _applyPause();
    unawaited(_write());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    if (identical(widget.controller._map, this)) widget.controller._map = null;
    _box.dispose();
    super.dispose();
  }

  bool get _seen => widget.visible && _onScreen;

  void _setOnScreen(bool onScreen) {
    _onScreen = onScreen;
    _applyPause();
    unawaited(_write());
  }

  /// The style changes with the base, the theme and the layers, and not with
  /// the data in the sources.
  void _buildStyle() {
    final theme = context.qnColors.brightness;
    final overlay = widget.overlay;
    final drawn = _styleOverlay;
    if (_styleBase == widget.base &&
        _styleTheme == theme &&
        drawn != null &&
        listEquals(drawn.layers, overlay.layers) &&
        setEquals({...drawn.sources.keys}, {...overlay.sources.keys})) {
      return;
    }
    _styleBase = widget.base;
    _styleTheme = theme;
    _styleOverlay = overlay;
    final style = jsonEncode(mapStyle(widget.base, theme, overlay: overlay));
    if (style == _style) return;
    _style = style;
    _forget();
  }

  void _forget() {
    _ready = false;
    _written.clear();
    _images.clear();
  }

  void _onCreated(MapSurfaceController surface) {
    final again = _surface != null;
    _surface = surface;
    _paused = false;
    _forget();
    _applyPause();
    // A view that had to be made again starts where the first one did.
    if (again) {
      final camera = widget.controller._camera.value;
      widget.controller._waiting ??= (
        camera: (_) => camera,
        duration: Duration.zero,
      );
    }
    _moveIfReady();
  }

  void _onStyleLoaded() {
    _forget();
    _ready = true;
    unawaited(_write());
  }

  void _onSize(Size size) {
    if (size == _size) return;
    _size = size;
    _moveIfReady();
  }

  void _applyPause() {
    final surface = _surface;
    if (surface == null || _paused == !_seen) return;
    _paused = !_seen;
    _guard(surface.setPaused(paused: _paused), 'pause the map');
  }

  void _moveIfReady() {
    final surface = _surface;
    final move = widget.controller._waiting;
    if (surface == null || move == null || _size.isEmpty) return;
    widget.controller._waiting = null;
    final camera = move.camera(_size);
    if (camera == null) return;
    _wheeled = null;
    // A paused map does not run an animation.
    final duration = _seen && !QnMotion.reduced(context)
        ? move.duration
        : Duration.zero;
    if (duration == Duration.zero) widget.controller._camera.value = camera;
    _guard(surface.moveCamera(camera, duration), 'move the map');
  }

  /// Gives the style its images and then its data, one call at a time, so that
  /// an older collection never lands after a newer one.
  Future<void> _write() async {
    if (_writing) return;
    _writing = true;
    try {
      while (mounted && _ready && _seen) {
        final surface = _surface;
        final step = surface == null ? null : _nextWrite(surface);
        if (step == null) return;
        try {
          await step();
        } on Object catch (error, stack) {
          // A style that was replaced meanwhile refuses. The new one asks for
          // everything again.
          Log.handle(error, stack, 'write to the map');
        }
      }
    } finally {
      _writing = false;
    }
  }

  Future<void> Function()? _nextWrite(MapSurfaceController surface) {
    for (final image in widget.overlay.images) {
      if (_images.contains(image)) continue;
      return () {
        _images
          ..removeWhere((old) => old.name == image.name)
          ..add(image);
        return surface.addImage(image, MediaQuery.devicePixelRatioOf(context));
      };
    }
    for (final MapEntry(key: id, value: data)
        in widget.overlay.sources.entries) {
      if (identical(_written[id], data)) continue;
      return () {
        _written[id] = data;
        return surface.setSource(id, jsonEncode(data));
      };
    }
    return null;
  }

  static void _guard(Future<void> call, String what) => unawaited(
    call.catchError(
      (Object error, StackTrace stack) => Log.handle(error, stack, what),
    ),
  );

  void _touch(ValueChanged<MapTouch>? tell, LatLon at) {
    final projection = widget.controller.projection;
    if (projection != null) {
      tell?.call((at: at, projection: projection, mouse: _byMouse));
    }
  }

  // The native map drags, taps and zooms with a mouse as with a finger, and
  // zooms with a pinch on a trackpad. It knows no wheel, no second button and
  // nothing of a pointer that only stands somewhere: those are here.

  void _hover(Offset at) {
    final tell = widget.onHover;
    final projection = widget.controller.projection;
    if (tell == null || projection == null) return;
    tell((at: projection.placeAt(at), projection: projection, mouse: true));
  }

  void _onDown(PointerDownEvent event) {
    _byMouse = event.kind == PointerDeviceKind.mouse;
    _wheeled = null;
    // A finger beside the mouse means its own place.
    if (!_byMouse) widget.onHover?.call(null);
  }

  void _onSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    GestureBinding.instance.pointerSignalResolver.register(
      event,
      (_) => _zoom(
        wheelZoomStep(event.scrollDelta.dy),
        event.localPosition,
        event.timeStamp,
      ),
    );
  }

  /// [now] is the time of the event.
  void _zoom(double by, Offset at, Duration now) {
    final surface = _surface;
    if (surface == null || _size.isEmpty || by == 0) return;
    final last = _wheeled;
    final from =
        last != null && now - last.at < const Duration(milliseconds: 200)
        ? last.camera
        : widget.controller._camera.value;
    final camera = MapProjection(
      from,
      _size,
    ).zoomedAround(at, (from.zoom + by).clamp(mapMinZoom, mapMaxZoom));
    _wheeled = (camera: camera, at: now);
    widget.controller._camera.value = camera;
    _guard(surface.moveCamera(camera, Duration.zero), 'zoom the map');
    _hover(at);
  }

  void _onMenuClick(PointerUpEvent event) {
    final projection = widget.controller.projection;
    if (projection == null) return;
    _byMouse = true;
    _touch(widget.onLongPress, projection.placeAt(event.localPosition));
  }

  void _endBox() {
    final box = _box.value;
    _box.value = null;
    if (box == null || !isMapBox(box)) return;
    if (widget.onBox case final onBox?) return onBox(box);
    final projection = widget.controller.projection;
    final bounds = projection == null
        ? null
        : MapBounds.of([
            projection.placeAt(box.topLeft),
            projection.placeAt(box.bottomRight),
          ]);
    if (bounds == null) return;
    widget.controller.fit(
      bounds,
      padding: EdgeInsets.zero,
      duration: const Duration(milliseconds: 500),
    );
  }

  Widget _pointed(Widget map) => Listener(
    onPointerDown: _onDown,
    onPointerSignal: _onSignal,
    child: MouseRegion(
      cursor: widget.boxing ? SystemMouseCursors.precise : widget.cursor,
      onHover: (event) {
        if (event.kind == PointerDeviceKind.mouse) _hover(event.localPosition);
      },
      onExit: (event) {
        if (event.kind == PointerDeviceKind.mouse) widget.onHover?.call(null);
      },
      child: RawGestureDetector(
        excludeFromSemantics: true,
        gestures: {
          _MenuClick: GestureRecognizerFactoryWithHandlers<_MenuClick>(
            () => _MenuClick(debugOwner: this),
            (recognizer) => recognizer
              ..wants = isMenuClick
              ..onUp = _onMenuClick,
          ),
          _BoxDrag: GestureRecognizerFactoryWithHandlers<_BoxDrag>(
            () => _BoxDrag(debugOwner: this),
            (recognizer) => recognizer
              ..wants = ((event) =>
                  shiftHeld && event.buttons == kPrimaryButton)
              ..onDown = ((event) => _boxFrom = event.localPosition)
              ..onMove = ((event) =>
                  _box.value = Rect.fromPoints(_boxFrom, event.localPosition))
              ..onUp = ((_) => _endBox())
              ..onCancel = (() => _box.value = null),
          ),
          TrackpadScrollRecognizer:
              GestureRecognizerFactoryWithHandlers<TrackpadScrollRecognizer>(
                () => TrackpadScrollRecognizer(debugOwner: this),
                (recognizer) => recognizer.onScroll = (event) => _zoom(
                  // Fingers push the page the other way than a wheel.
                  wheelZoomStep(-event.localPanDelta.dy, trackpad: true),
                  event.localPosition,
                  event.timeStamp,
                ),
              ),
        },
        child: map,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final controller = widget.controller;
      final size = constraints.biggest;
      if (size != _size) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _onSize(size);
        });
      }
      return Stack(
        fit: StackFit.expand,
        children: [
          _pointed(
            Stack(
              fit: StackFit.expand,
              children: [
                buildMapSurface(
                  MapSurfaceSpec(
                    style: _style,
                    initialCamera: _start,
                    onCreated: _onCreated,
                    onStyleLoaded: _onStyleLoaded,
                    onCamera: (camera) => controller._camera.value = camera,
                    onTap: (at) => _touch(widget.onTap, at),
                    onLongPress: (at) => _touch(widget.onLongPress, at),
                  ),
                ),
                if (widget.boxing)
                  MapBoxSelect(onSelect: (box) => widget.onBox?.call(box)),
                ValueListenableBuilder(
                  valueListenable: _box,
                  builder: (context, box, _) => box == null
                      ? const SizedBox.shrink()
                      : IgnorePointer(child: MapBox(box)),
                ),
              ],
            ),
          ),
          Positioned(
            right: 6,
            bottom: 4,
            left: 6,
            child: IgnorePointer(
              child: _Credits(camera: controller.camera, base: widget.base),
            ),
          ),
        ],
      );
    },
  );
}

// One detector has one recognizer of a type.
final class _MenuClick extends MousePressRecognizer {
  _MenuClick({super.debugOwner});
}

final class _BoxDrag extends MousePressRecognizer {
  _BoxDrag({super.debugOwner});
}

/// The scale, and who made the data.
class _Credits extends StatelessWidget {
  const _Credits({required this.camera, required this.base});

  final ValueListenable<MapCamera> camera;
  final MapBase base;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final halo = [Shadow(color: colors.background, blurRadius: 2)];
    final style = context.qnText.micro.copyWith(shadows: halo);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ValueListenableBuilder(
          valueListenable: camera,
          builder: (context, camera, _) {
            final bar = scaleBar(camera);
            return Container(
              key: const ValueKey('map-scale'),
              width: bar.width,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(color: colors.foreground),
                  right: BorderSide(color: colors.foreground),
                  bottom: BorderSide(color: colors.foreground),
                ),
              ),
              child: Text(bar.label, maxLines: 1, style: style),
            );
          },
        ),
        const SizedBox(height: 2),
        Text(
          mapAttribution(base),
          textAlign: TextAlign.end,
          style: context.qnText.microMuted.copyWith(shadows: halo),
        ),
      ],
    );
  }
}
