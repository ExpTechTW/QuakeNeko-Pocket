import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/window/follow_location.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

import '../../core/engine/notices.dart';
import '../../support/window_harness.dart';

void main() {
  late FakeWindow desk;

  Map<String, Object?> origin([Map<String, Object?> over = const {}]) => {
    ...eventView()['origin']! as Map<String, Object?>,
    ...over,
  };

  Future<void> push(Map<String, Object?> over) async {
    desk.engine.addNotice(notice('event', {'event': eventView(over)}));
    await pumpEventQueue();
  }

  int? seq() => switch (desk.scope.workspace.state.mapFocus) {
    MapFocusPoint(:final seq) => seq,
    _ => null,
  };

  setUp(() {
    desk = FakeWindow(mode: WindowMode.desk);
    desk.scope.attach(followLocation(desk.scope));
  });

  test('moves the camera to a new location, once', () async {
    await push({'origin': null});
    expect(seq(), isNull);

    await push({});
    final focus = desk.scope.workspace.state.mapFocus! as MapFocusPoint;
    expect((focus.lat, focus.lon), (23.9, 121.6));

    // The same place with another magnitude is not a new location.
    final first = seq();
    await push({'revision': 4});
    expect(seq(), first);

    await push({
      'revision': 5,
      'origin': origin({'lat': 24.1}),
    });
    expect(seq(), isNot(first));
  });

  test('waits for the job that may still change it', () async {
    await push({'pending': 'locate'});
    expect(seq(), isNull);
    await push({'revision': 4});
    expect(seq(), isNotNull);
  });

  test('shows a place again after the location was cleared', () async {
    await push({});
    final first = seq();
    await push({'revision': 4, 'origin': null});
    await push({'revision': 5});
    expect(seq(), isNot(first));
  });

  test('leaves the tabs alone', () async {
    final before = desk.scope.workspace.state.left;
    await push({});
    expect(desk.scope.workspace.state.left, before);
  });
}
