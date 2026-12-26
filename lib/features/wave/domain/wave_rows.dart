/// The rows of the wave pane: their height, their order and their captions.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// Rows share the height of the pane but never get shorter than this.
const double rowMinPx = 48;

/// The tallest a row can be set to.
const double rowMaxPx = 360;

/// How much the buttons change the height.
const double rowStepPx = 16;

/// The heights to choose from.
const List<int> rowHeightPresets = [48, 64, 96, 128, 180, 240, 320];

/// A height the pane accepts.
int clampRowHeightPx(double px) =>
    px.isFinite ? px.clamp(rowMinPx, rowMaxPx).round() : rowMinPx.toInt();

/// The height of one row, and of all of them.
typedef RowLayout = ({double rowPx, double contentPx, bool scrolls});

/// Rows split [viewportPx] evenly unless a height is [fixedPx]. Below [minPx]
/// the pane scrolls.
RowLayout rowLayout(
  int count,
  double viewportPx, {
  double minPx = rowMinPx,
  int? fixedPx,
}) {
  final fixed = fixedPx == null
      ? null
      : clampRowHeightPx(fixedPx.toDouble()).toDouble();
  if (count <= 0 || !(viewportPx > 0)) {
    return (rowPx: fixed ?? minPx, contentPx: 0, scrolls: false);
  }
  if (fixed == null && viewportPx / count >= minPx) {
    return (rowPx: viewportPx / count, contentPx: viewportPx, scrolls: false);
  }
  final rowPx = fixed ?? minPx;
  final contentPx = rowPx * count;
  return (rowPx: rowPx, contentPx: contentPx, scrolls: contentPx > viewportPx);
}

/// The row at [y] from the top of the first one, or null.
int? rowAtY(double y, double rowPx, int count) {
  if (!(rowPx > 0) || !y.isFinite || y < 0) return null;
  final index = (y / rowPx).floor();
  return index < count ? index : null;
}

/// The kind the selected rows share: null when nothing is selected or they
/// differ, which [mixed] tells apart.
({RowKind? kind, bool mixed}) commonKind(
  Iterable<WaveRow> rows,
  Iterable<String> selection,
) {
  final chosen = selection.toSet();
  final kinds = {
    for (final row in rows)
      if (chosen.contains(row.nslc)) row.kind,
  };
  return (
    kind: kinds.length == 1 ? kinds.single : null,
    mixed: kinds.length > 1,
  );
}

/// What the rows can be ordered by.
enum SortOrder {
  /// Station code.
  station,

  /// Distance from the epicentre.
  distance,

  /// The station's first P pick.
  pTime,
}

/// The located epicentre, else the catalogue's, else null.
LatLon? epicentreOf(EventView event) =>
    _latLon(event.origin?.lat, event.origin?.lon) ??
    _latLon(event.reference?.lat, event.reference?.lon);

LatLon? _latLon(double? lat, double? lon) =>
    lat != null && lon != null && lat.isFinite && lon.isFinite
    ? (lat: lat, lon: lon)
    : null;

/// Z first, then N or 1, then E or 2, then anything else.
int componentRank(String cha) =>
    switch (cha.isEmpty ? '' : cha[cha.length - 1].toUpperCase()) {
      'Z' => 0,
      'N' || '1' => 1,
      'E' || '2' => 2,
      _ => 3,
    };

/// Station, network, location, band, component.
int _codeOrder(String a, String b) {
  List<String> parts(String key) => [...key.split('.'), '', '', '', ''];
  String band(String cha) =>
      cha.isEmpty ? '' : cha.substring(0, cha.length - 1);
  final [na, sa, la, ca, ...] = parts(a);
  final [nb, sb, lb, cb, ...] = parts(b);
  for (final order in [
    sa.compareTo(sb),
    na.compareTo(nb),
    la.compareTo(lb),
    band(ca).compareTo(band(cb)),
    componentRank(ca) - componentRank(cb),
  ]) {
    if (order != 0) return order;
  }
  return ca.compareTo(cb);
}

/// The rows in a new order. Components of one station stay together, and rows
/// without a distance or a P pick go last.
List<WaveRow> sortRows(
  List<WaveRow> rows,
  SortOrder order, {
  required Iterable<Station> stations,
  required LatLon? epicentre,
  required Iterable<({String nslc, String phase, double time})> picks,
}) {
  final keys = switch (order) {
    SortOrder.station => const <String, double>{},
    SortOrder.distance => {
      if (epicentre != null)
        for (final station in stations)
          if (latLonOf(station) case final at?)
            netStaKey(station.net, station.sta): distanceKm(epicentre, at),
    },
    SortOrder.pTime => _firstP(picks),
  };
  return [...rows]..sort((a, b) {
    final ka = keys[stationOf(a.nslc)];
    final kb = keys[stationOf(b.nslc)];
    if (ka != null && kb != null && ka != kb) return ka.compareTo(kb);
    if ((ka == null) != (kb == null)) return ka == null ? 1 : -1;
    return _codeOrder(a.nslc, b.nslc);
  });
}

Map<String, double> _firstP(
  Iterable<({String nslc, String phase, double time})> picks,
) {
  final first = <String, double>{};
  for (final pick in picks) {
    if (pick.phase != 'P' || !pick.time.isFinite) continue;
    first.update(
      stationOf(pick.nslc),
      (known) => math.min(known, pick.time),
      ifAbsent: () => pick.time,
    );
  }
  return first;
}

/// What a stretch without samples is called on the plot. In the order of how
/// much it matters.
enum CoverageCaption {
  /// Being fetched.
  loading,

  /// Fetched, and there is nothing.
  empty,

  /// The fetch failed.
  failed;

  /// The caption of [state]; samples that are here, and live ones that have not
  /// come yet, have none.
  static CoverageCaption? of(CoverageState state) => switch (state) {
    CoverageState.loading => loading,
    CoverageState.empty => empty,
    CoverageState.failed => failed,
    CoverageState.held ||
    CoverageState.awaiting ||
    CoverageState.unknown => null,
  };
}

/// The caption that goes on the label: the one that matters most of those that
/// did not fit their stretch in the plot.
CoverageCaption? labelCaption(
  Iterable<({CoverageCaption caption, bool fits})> captions,
) {
  CoverageCaption? best;
  for (final item in captions) {
    if (item.fits) continue;
    if (best == null || item.caption.index > best.index) best = item.caption;
  }
  return best;
}
