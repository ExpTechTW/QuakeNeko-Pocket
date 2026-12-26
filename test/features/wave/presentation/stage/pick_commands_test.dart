import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/pick_commands.dart';

import '../../../../core/engine/notices.dart';
import '../../../../support/window_harness.dart';

void main() {
  List<Object?> sent(FakeWindow window) => [
    for (final (command, args) in window.engine.calls)
      if (command == 'event_command') args['cmd'],
  ];

  testWidgets('a placed pick stops the plot and disarms', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    window.scope.workspace
      ..setWindow(const LiveWindow(60))
      ..setArmed(PickPhase.p);
    PickCommands(window.scope).place('TW.NACB..BHZ', PickPhase.p, 123.5);
    await tester.pump();
    expect(window.scope.workspace.state.window, isA<FixedWindow>());
    expect(window.scope.workspace.state.armed, isNull);
    expect(sent(window), hasLength(1));
    expect('${sent(window).single}', contains('123.5'));
  });

  testWidgets('no edit while a job holds the event', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    window.engine.addNotice(
      notice('event', {
        'event': {
          'current_id': 'e1',
          'events': <Object?>[],
          'pending': 'locate',
        },
      }),
    );
    await tester.pump();
    final picks = PickCommands(window.scope);
    expect(picks.locked, isTrue);
    picks
      ..place('TW.NACB..BHZ', PickPhase.p, 1)
      ..weight('a', 2)
      ..remove('a');
    await tester.pump();
    expect(sent(window), isEmpty);
  });

  testWidgets('the monitor wall edits no pick', (tester) async {
    final window = FakeWindow();
    PickCommands(window.scope)
      ..place('TW.NACB..BHZ', PickPhase.p, 1)
      ..move('a', 2)
      ..remove('a');
    await tester.pump();
    expect(sent(window), isEmpty);
  });
}
