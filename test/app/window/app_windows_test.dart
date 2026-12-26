import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/window/app_windows.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff.dart';

import '../../core/engine/fake_engine_hub.dart';
import '../../features/events/support.dart';
import '../../features/review/review_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeEngineHub hub;
  late AppWindows windows;

  setUp(() {
    hub = FakeEngineHub();
    windows = AppWindows(
      SharedDeps(
        settings: SettingsStore.inMemory(),
        engine: const EngineInfo(bridgeVersion: '1', engineVersion: '2'),
        hub: hub,
        time: EngineTimeSource(),
      ),
      folded: false,
      showDesk: () {},
      showWall: () {},
      notifier: FakeNotifier(),
      playTone: (_) {},
    );
    addTearDown(windows.dispose);
  });

  test('what runs for a desk is its own, and ends with it', () async {
    final first = await windows.host.open();
    final second = await windows.host.open();
    final own = windows.autoLocateOf(second);
    expect(windows.autoLocateOf(first), isNotNull);
    expect(own, isNotNull);
    expect(own, isNot(same(windows.autoLocateOf(first))));
    expect(windows.autoLocateOf(windows.live), isNull);

    await windows.host.close(first);
    expect(windows.autoLocateOf(first), isNull);
    expect(windows.autoLocateOf(second), same(own));
    expect(hub.closedDesks, ['manual-1']);
  });

  test('an alert is dealt with once a desk has its event', () async {
    const event = ReviewRef(kind: ReviewKind.auto, id: 'qn1', time: 100);
    for (var i = 0; i < FakeEngineHub.maxDesks; i++) {
      await windows.host.open();
      hub.desk!.addNotice(deskNotice([deskEvent(1, dirty: true)]));
    }
    await pumpEventQueue();
    final desks = [...windows.host.desks];

    final kept = windows.reviewAlert(event);
    await pumpEventQueue();
    expect(windows.handoff.value.step, HandoffStep.choosing);
    windows.handoff.cancel();
    expect(await kept, isFalse);
    expect(windows.host.desks, desks);

    final taken = windows.reviewAlert(event);
    await pumpEventQueue();
    windows.handoff.makeRoom(desks[1]);
    await pumpEventQueue();
    windows.handoff.discard();
    expect(await taken, isTrue);
    expect(hub.closedDesks, ['manual-2']);
    expect(windows.host.desk?.window.label, 'manual-5');
  });
}
