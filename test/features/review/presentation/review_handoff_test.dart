import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff.dart';

import '../../../core/engine/fake_engine_hub.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const ref = ReviewRef(
    kind: ReviewKind.auto,
    id: 'qn-a',
    time: 1000,
    stations: ['TW.NACB'],
  );

  late FakeEngineHub hub;
  late DeskHost host;
  late ReviewHandoff handoff;
  late List<String> pages;

  Future<void> settle() => pumpEventQueue();

  setUp(() {
    hub = FakeEngineHub();
    host = DeskHost(hub);
    pages = [];
    handoff = ReviewHandoff(
      host,
      show: () => pages.add('desk'),
      hide: () => pages.add('wall'),
    );
  });
  tearDown(() {
    handoff.dispose();
    host.dispose();
  });

  /// [on]'s events by number; the ones of [dirty] have changes.
  Future<void> events(WindowScope on, Set<int> dirty, {int current = 1}) async {
    (on.window as FakeEngineWindow).addNotice(
      EngineNotice(
        type: 'event',
        data: {
          'event': {
            'current_id': 'e$current',
            'events': [
              for (final n in const [1, 2, 3])
                {'id': 'e$n', 'number': n, 'dirty': dirty.contains(n)},
            ],
          },
        },
      ),
    );
    await settle();
  }

  List<Object?> sent(WindowScope to) => [
    for (final (name, args) in (to.window as FakeEngineWindow).calls)
      if (name == 'event_command') args['cmd'],
  ];

  /// As many desks as there can be, all with changes.
  Future<List<WindowScope>> full() async {
    for (var i = 0; i < FakeEngineHub.maxDesks; i++) {
      await events(await host.open(), {1});
    }
    return [...host.desks];
  }

  test('opens a desk and shows its page', () async {
    handoff.openDesk();
    expect(handoff.value.step, HandoffStep.opening);
    await settle();
    expect(handoff.value.step, HandoffStep.idle);
    expect(host.desk, isNotNull);
    expect(pages, ['desk']);
  });

  test('every other request for a desk is a new one', () async {
    handoff.openDesk();
    await settle();
    final first = host.desk;
    handoff.openDesk();
    await settle();
    expect(host.desk, isNot(same(first)));
    handoff.openRange(0, 60);
    await settle();
    expect(host.desk?.desk?.range, (t0: 0.0, t1: 60.0));
    expect(host.desks, hasLength(3));
    expect(pages, ['desk', 'desk', 'desk']);
  });

  test('hands an event over, and shows the desk that got it', () async {
    final first = await host.open();
    final second = await host.open();
    host.show(first);
    handoff.review(ref);
    await settle();
    expect(hub.live.lastArgs('open_manual_window'), {'event': ref.toJson()});
    expect(host.desk, same(second));
    expect(pages, ['desk']);
  });

  test('a second tap while the desk opens is not a second one', () async {
    for (final ask in [handoff.openDesk, () => handoff.review(ref)]) {
      hub.live.calls.clear();
      ask();
      ask();
      await settle();
      expect(hub.live.calls, hasLength(1));
    }
    expect(pages, ['desk', 'desk']);
  });

  test('the page follows the latest request', () async {
    handoff
      ..openDesk()
      ..openRange(0, 60);
    await settle();
    expect(host.desk?.desk?.range, (t0: 0.0, t1: 60.0));
    expect(pages, ['desk']);
  });

  test('shows an open desk as it is', () async {
    final first = await host.open();
    final second = await host.open();
    await events(first, {1});
    handoff.show(first);
    expect(host.desk, same(first));
    expect(pages, ['desk']);
    // A desk that is still opening stays behind the one that was asked for.
    handoff
      ..openDesk()
      ..show(second);
    await settle();
    expect(host.desks, hasLength(3));
    expect(host.desk, same(second));
    expect(handoff.value.step, HandoffStep.idle);
    expect(pages, ['desk', 'desk']);
    // A tap that came late.
    await host.close(second);
    handoff.show(second);
    expect(host.desk, isNull);
    expect(pages, ['desk', 'desk']);
  });

  test('closes one desk and leaves its page', () async {
    final other = await host.open();
    handoff.openDesk();
    await settle();
    handoff.close(host.desk!);
    await settle();
    expect(host.desks, [other]);
    expect(host.desk, isNull);
    expect(pages, ['desk', 'wall']);
  });

  group('with unsaved changes', () {
    late WindowScope desk;

    setUp(() async {
      handoff.openDesk();
      await settle();
      pages.clear();
      desk = host.desk!;
      await events(desk, {1, 3});
    });

    test('asks before it closes', () async {
      handoff.close(desk);
      await settle();
      expect(handoff.value.step, HandoffStep.asking);
      expect(handoff.value.desk, same(desk));
      expect(handoff.value.unsaved, [1, 3]);
      handoff.cancel();
      expect(handoff.value.step, HandoffStep.idle);
      expect(host.desks, [desk]);
      expect(pages, isEmpty);
    });

    test('nothing else touches it, so nothing else asks', () async {
      for (final ask in [
        handoff.openDesk,
        () => handoff.review(ref),
        () => handoff.openRange(0, 60),
        () => handoff.show(desk),
      ]) {
        ask();
        await settle();
        expect(handoff.value.step, HandoffStep.idle);
        expect(host.desks, contains(desk));
        expect(DeskHost.hasUnsaved(desk), isTrue);
      }
      expect(sent(desk), isEmpty);
      expect(pages, ['desk', 'desk', 'desk', 'desk']);
    });

    test('discarding does it at once', () async {
      handoff.close(desk);
      await settle();
      handoff.discard();
      await settle();
      expect(host.desks, isEmpty);
      expect(pages, ['wall']);
    });

    test('saving waits until nothing is unsaved', () async {
      handoff.close(desk);
      await settle();
      handoff.saveAndContinue();
      await settle();
      expect(handoff.value.step, HandoffStep.saving);
      expect(handoff.value.unsaved, [1, 3]);
      expect(sent(desk), [
        {'type': 'save_event'},
        {'type': 'select_event', 'id': 'e3'},
        {'type': 'save_event'},
      ]);
      await events(desk, {3}, current: 3);
      expect(handoff.value.step, HandoffStep.saving);
      expect(host.desks, [desk]);
      await events(desk, {}, current: 3);
      expect(handoff.value.step, HandoffStep.idle);
      expect(host.desks, isEmpty);
      expect(pages, ['wall']);
    });

    test('cancelling a save drops what was asked for', () async {
      handoff.close(desk);
      await settle();
      handoff.saveAndContinue();
      await settle();
      handoff.cancel();
      await events(desk, {});
      expect(host.desks, [desk]);
      expect(pages, isEmpty);
    });
  });

  group('with as many desks as there can be', () {
    test('asks which one closes, and changes nothing yet', () async {
      final desks = await full();
      for (final ask in [
        handoff.openDesk,
        () => handoff.review(ref),
        () => handoff.openRange(0, 60),
      ]) {
        ask();
        await settle();
        expect(handoff.value.step, HandoffStep.choosing);
        expect(handoff.value.desk, isNull);
        handoff.cancel();
        expect(handoff.value.step, HandoffStep.idle);
      }
      expect(host.desks, desks);
      expect(hub.closedDesks, isEmpty);
      expect(pages, isEmpty);
    });

    test('a desk without changes takes an event, and none closes', () async {
      final desks = await full();
      await events(desks[1], {});
      handoff.review(ref);
      await settle();
      expect(handoff.value.step, HandoffStep.idle);
      expect(host.desk, same(desks[1]));
      expect(host.desks, desks);
    });

    test('the one that was chosen closes, then the request goes on', () async {
      final desks = await full();
      await events(desks[2], {});
      handoff.openRange(0, 60);
      await settle();
      handoff.makeRoom(desks[2]);
      await settle();
      expect(handoff.value.step, HandoffStep.idle);
      expect(hub.closedDesks, [desks[2].window.label]);
      expect(host.desks, hasLength(FakeEngineHub.maxDesks));
      expect(host.desk?.desk?.range, (t0: 0.0, t1: 60.0));
      expect(host.desk, same(host.desks.last));
      expect(pages, ['desk']);
    });

    test('its unsaved changes are asked about first', () async {
      final desks = await full();
      handoff.review(ref);
      await settle();
      handoff.makeRoom(desks.first);
      await settle();
      expect(handoff.value.step, HandoffStep.asking);
      expect(handoff.value.desk, same(desks.first));
      expect(handoff.value.unsaved, [1]);
      handoff.cancel();
      await settle();
      expect(host.desks, desks);

      handoff.review(ref);
      await settle();
      handoff.makeRoom(desks.first);
      await settle();
      handoff.saveAndContinue();
      await settle();
      expect(sent(desks.first), [
        {'type': 'save_event'},
      ]);
      expect(sent(desks.last), isEmpty);
      // Another desk's news is not what it waits for.
      await events(desks.last, {1, 2});
      expect(handoff.value.step, HandoffStep.saving);
      await events(desks.first, {});
      expect(handoff.value.step, HandoffStep.idle);
      expect(hub.closedDesks, [desks.first.window.label]);
      expect(host.desk, same(host.desks.last));
      expect(host.desks.take(3), desks.skip(1));
      expect(pages, ['desk']);
    });

    test('giving them up opens the new one at once', () async {
      final desks = await full();
      handoff.openDesk();
      await settle();
      handoff.makeRoom(desks[3]);
      await settle();
      handoff.discard();
      await settle();
      expect(host.desks.take(3), desks.take(3));
      expect(host.desk?.window.label, 'manual-5');
    });
  });

  test('a refusal can be tried again', () async {
    hub.live.answers['open_manual_window'] = const EngineCommandException(
      'the engine is busy',
    );
    handoff.review(ref);
    await settle();
    expect(handoff.value.step, HandoffStep.failed);
    expect('${handoff.value.error}', contains('busy'));
    expect(pages, isEmpty);
    hub.live.answers['open_manual_window'] = 'manual-1';
    handoff.retry();
    await settle();
    expect(handoff.value.step, HandoffStep.idle);
    expect(pages, ['desk']);
  });

  group('the event on show', () {
    late WindowScope live;

    setUp(() {
      live = WindowScope.live(hub.live, folded: true);
      addTearDown(live.dispose);
    });

    Future<void> show(Map<String, Object?> event) async {
      hub.live.addNotice(
        EngineNotice(
          type: 'event',
          data: {
            'event': {'current_id': 'e1', 'events': <Object?>[], ...event},
          },
        ),
      );
      await settle();
      handoff.reviewOpenEvent(live);
      await settle();
    }

    test('nothing before the engine sent one', () async {
      handoff.reviewOpenEvent(live);
      await settle();
      expect(host.desk, isNull);
    });

    test('is handed over when it names itself', () async {
      await show({'auto_id': 'qn-a'});
      final args = hub.live.lastArgs('open_manual_window')!;
      expect(args['event'], containsPair('id', 'qn-a'));
    });

    test('else a new desk opens on the range around it', () async {
      live.workspace.setWindow(const FixedWindow(100, 220));
      await show(const {});
      expect(hub.live.lastArgs('open_manual_window'), {'event': null});
      expect(host.desk?.desk?.range, (t0: 100.0, t1: 220.0));
    });
  });

  test('nothing is said after it ended', () async {
    final other = ReviewHandoff(
      host,
      show: () => pages.add('late'),
      hide: () {},
    )..openDesk();
    other.dispose();
    await settle();
    expect(pages, isEmpty);
  });
}
