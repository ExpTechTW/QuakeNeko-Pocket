/// A second mode for a page's map, made by another feature.
library;

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/menu.dart';

/// One control of a toolbar: on the line, and as entries of its menu.
@immutable
class MapTool {
  /// The control [child], and the same thing as [entries].
  const MapTool({required this.child, required this.entries});

  /// On the line.
  final Widget child;

  /// In the menu, when the line is too short.
  final List<QnMenuEntry> Function(BuildContext context) entries;
}

/// What a mode puts on and around the map of the page that owns it.
@immutable
class MapModeView {
  /// The mode, drawn while it is [active].
  const MapModeView({
    required this.active,
    required this.overlay,
    required this.onTap,
    this.onHover,
    this.picker,
    this.action,
    this.tip,
    this.caption,
    this.legend,
  });

  /// Whether the map is in this mode. The page's own marks are then gone, but
  /// for the current event.
  final bool active;

  /// Drawn over the page's own layers. Its layers are the same in both modes:
  /// another set would build the map's style again.
  final MapOverlay overlay;

  /// A touch of the map while [active].
  final ValueChanged<MapTouch> onTap;

  /// Where a mouse stands while [active]; null when it has left the map.
  final ValueChanged<MapTouch?>? onHover;

  /// What the mode shows, first in the toolbar.
  final MapTool? picker;

  /// What can be done with it, last in the toolbar.
  final MapTool? action;

  /// What the touched mark is.
  final ({LatLon at, Widget child})? tip;

  /// What is drawn, for the upper left corner.
  final Widget? caption;

  /// The legend's content.
  final Widget? legend;
}

/// Builds a page around a mode of the map that [map] moves. The page keeps its
/// one map in both modes, and nothing is read while it is not [visible].
typedef MapModeBuilder = Widget Function(
  BuildContext context, {
  required QnMapController map,
  required bool visible,
  required Widget Function(BuildContext context, MapModeView mode) page,
});
