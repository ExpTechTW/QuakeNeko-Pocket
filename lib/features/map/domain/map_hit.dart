/// What a finger or a mouse on the map means.
library;

import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';

/// The mark that was touched, and where it is.
sealed class MapHit {
  const MapHit(this.at);

  /// Its place.
  final LatLon at;
}

/// A station.
final class StationHit extends MapHit {
  /// The station [code] at [at].
  const StationHit(this.code, super.at);

  /// `NET.STA`.
  final String code;
}

/// An event of the workspace.
final class WorkspaceHit extends MapHit {
  /// The event [id] at [at].
  const WorkspaceHit(this.id, super.at);

  /// The event.
  final String id;
}

/// An automatic event.
final class AutoHit extends MapHit {
  /// The event [id] at [at].
  const AutoHit(this.id, super.at);

  /// The event.
  final String id;
}

/// A catalogue earthquake.
final class CatalogHit extends MapHit {
  /// The earthquake [id] at [at].
  const CatalogHit(this.id, super.at);

  /// The earthquake.
  final String id;
}

/// How far from the centre of a mark a finger may land, px.
const double touchReach = 22;

/// The mark a touch at [at] means, or null for the bare map. [distance] and
/// [reach] are in pixels.
///
/// A pointer hits what it is on; a finger hits what it is nearest to. Of marks
/// at the same distance a station comes first, then the events of the
/// workspace, the automatic ones and the catalogue, and of one kind the mark
/// that is drawn on top.
MapHit? hitTest(
  LatLon at, {
  required double Function(LatLon a, LatLon b) distance,
  double reach = touchReach,
  List<StationMark> stations = const [],
  List<WorkspaceMark> workspace = const [],
  List<AutoMark> automatic = const [],
  List<CatalogMark> catalog = const [],
}) {
  MapHit? nearest;
  var least = double.infinity;
  void look(LatLon place, double radius, MapHit Function() hit) {
    final away = distance(at, place);
    if (away >= least || away > (radius > reach ? radius : reach)) return;
    least = away;
    nearest = hit();
  }

  for (final mark in stations.reversed) {
    look(mark.at, 0, () => StationHit(mark.code, mark.at));
  }
  for (final mark in workspace.reversed) {
    look(mark.at, mark.radius, () => WorkspaceHit(mark.id, mark.at));
  }
  for (final mark in automatic.reversed) {
    look(mark.at, mark.radius, () => AutoHit(mark.id, mark.at));
  }
  for (final mark in catalog.reversed) {
    look(mark.at, mark.radius, () => CatalogHit(mark.id, mark.at));
  }
  return nearest;
}
