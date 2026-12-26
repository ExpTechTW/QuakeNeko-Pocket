import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

import '../../support/window_harness.dart';
import '../engine/notices.dart';

const String _nacb = 'TW.NACB..BHZ';
const String _sslb = 'TW.SSLB..BHZ';

EngineNotice _event(
  String id, {
  String? autoId = 'qn1',
  List<String> channels = const [_nacb, _sslb],
  double t0 = 100,
}) => notice('event', {
  'event': eventView({
    'current_id': id,
    'auto_id': autoId,
    'scope': {'t0': t0, 't1': t0 + 180, 'channels': channels},
  }),
});

void main() {
  late FakeWindow window;
  WorkspaceState page() => window.scope.workspace.state;
  List<String> rows() => [for (final row in page().rows) row.nslc];

  // In the test's own zone, so that a pump lets its notices through.
  void open() {
    window = FakeWindow();
    window.scope.workspace.applyPreset(['TW.YULB..BHZ']);
  }

  testWidgets('an answered open shows the event, and leaving it goes back', (
    tester,
  ) async {
    open();
    final before = page().window;
    window.scope.events.open(const OpenAction.autoEvent('qn1'));
    await tester.pump();
    expect(rows(), ['TW.YULB..BHZ']);
    window.engine.addNotice(_event('e1'));
    await tester.pump();
    expect(rows(), ['TW.NACB..BHZ', 'TW.SSLB..BHZ']);
    expect(page().window, const FixedWindow(100, 280));
    window.scope.events.returnToLive();
    expect(rows(), ['TW.YULB..BHZ']);
    expect(page().window, before);
  });

  testWidgets('an event nobody opened moves nothing', (tester) async {
    open();
    window.engine.addNotice(_event('e1'));
    await tester.pump();
    expect(rows(), ['TW.YULB..BHZ']);
    expect(page().window, isA<LiveWindow>());
  });

  testWidgets('a later change of the event leaves the rows alone', (
    tester,
  ) async {
    open();
    window.scope.events.open(const OpenAction.autoEvent('qn1'));
    window.engine.addNotice(_event('e1'));
    await tester.pump();
    window.scope.workspace.removeRows(['TW.SSLB..BHZ']);
    window.engine.addNotice(_event('e1', t0: 500));
    await tester.pump();
    expect(rows(), ['TW.NACB..BHZ']);
    expect(page().window, const FixedWindow(100, 280));
  });

  testWidgets('rows follow once the engine knows the channels', (tester) async {
    open();
    window.scope.events.open(const OpenAction.autoEvent('qn1'));
    window.engine.addNotice(_event('e1', channels: const []));
    await tester.pump();
    expect(rows(), ['TW.YULB..BHZ']);
    expect(page().window, const FixedWindow(100, 280));
    window.engine.addNotice(_event('e1'));
    await tester.pump();
    expect(rows(), ['TW.NACB..BHZ', 'TW.SSLB..BHZ']);
  });

  testWidgets('another event in between ends the wait', (tester) async {
    open();
    window.scope.events.open(const OpenAction.autoEvent('qn1'));
    window.engine.addNotice(_event('e1', channels: const []));
    window.engine.addNotice(_event('e2', autoId: null, channels: const []));
    window.engine.addNotice(_event('e1'));
    await tester.pump();
    expect(rows(), ['TW.YULB..BHZ']);
  });
}
