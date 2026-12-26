import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/features/map/domain/map_hit.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';

import '../map_fixtures.dart';

void main() {
  // A degree of latitude is 100 px: the marks below lie on one meridian.
  double distance(LatLon a, LatLon b) => (a.lat - b.lat).abs() * 100;

  final stations = stationMarks([
    stationWith('AAA', 24),
    stationWith('BBB', 24.3),
  ]);

  MapHit? touch(
    double lat, {
    List<WorkspaceMark> workspace = const [],
    List<AutoMark> automatic = const [],
    List<CatalogMark> catalog = const [],
  }) => hitTest(
    (lat: lat, lon: 121.6),
    distance: distance,
    stations: stations,
    workspace: workspace,
    automatic: automatic,
    catalog: catalog,
  );

  test('a finger means the nearest station within its reach', () {
    expect((touch(24.1)! as StationHit).code, 'TW.AAA');
    expect((touch(24.2)! as StationHit).code, 'TW.BBB');
    expect(touch(24.3 + 0.21), isA<StationHit>());
    expect(touch(24.3 + 0.23), isNull);
  });

  test('a big circle is hit all over, and gives way to a nearer mark', () {
    final big = [
      (id: 'q', at: (lat: 23.7, lon: 121.6), radius: 30.0, loaded: false),
    ];
    expect((touch(23.42, catalog: big)! as CatalogHit).id, 'q');
    expect(touch(23.39, catalog: big), isNull);
    expect(touch(23.84, catalog: big), isA<CatalogHit>());
    expect(touch(23.86, catalog: big), isA<StationHit>());
  });

  test('of marks at one place the one on top wins', () {
    final workspace = workspaceMarks([
      workspaceEvent('w1', 1, lat: 24, lon: 121.6),
      workspaceEvent('w2', 2, lat: 23, lon: 121.6),
      workspaceEvent('w3', 3, lat: 23, lon: 121.6),
    ], currentId: null);
    final catalog = catalogMarks([quake('q', lat: 23, lon: 121.6)]);
    expect(touch(24, workspace: workspace), isA<StationHit>());
    final hit = touch(23, workspace: workspace, catalog: catalog);
    expect((hit! as WorkspaceHit).id, workspace.last.id);
    expect(hit.at, (lat: 23.0, lon: 121.6));
  });
}
