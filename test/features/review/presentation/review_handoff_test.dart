import 'dart:async';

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

  /// The desk's events by number; the ones of [dirty] have changes.
  Future<void> events(Set<int> dirty, {int current = 1}) async {
    hub.desk!.addNotice(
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

  List<Object?> sent() => [
    for (final (name, args) in hub.desk!.calls)
      if (name == 'event_command') args['cmd'],
  ];

  test('opens the desk and shows its page', () async {
    handoff.openDesk();
    expect(handoff.value.step, HandoffStep.opening);
    await settle();
    expect(handoff.value.step, HandoffStep.idle);
    expect(host.desk, isNotNull);
    expect(pages, ['desk']);
  });

  test('hands an event over', () async {
    handoff.review(ref);
    await settle();
    expect(hub.live.lastArgs('open_manual_window'), {'event': ref.toJson()});
    expect(pages, ['desk']);
  });

  test('a second tap while the desk opens is not a second load', () async {
    handoff
      ..review(ref)
      ..review(ref);
    await settle();
    expect(hub.live.calls, hasLength(1));
    expect(pages, ['desk']);
  });

  test('the latest request wins', () async {
    handoff
      ..openDesk()
      ..openRange(0, 60);
    await settle();
    expect(host.desk?.desk?.range, (t0: 0.0, t1: 60.0));
    expect(pages, ['desk']);
  });

  test('closes the desk and leaves its page', () async {
    handoff.openDesk();
    await settle();
    handoff.close();
    await settle();
    expect(host.desk, isNull);
    expect(pages, ['desk', 'wall']);
  });

  group('with unsaved changes', () {
    setUp(() async {
      handoff.openDesk();
      await settle();
      pages.clear();
      await events({1, 3});
    });

    test('asks before another event, a range and closing', () async {
      final desk = host.desk;
      for (final ask in [
        () => handoff.review(ref),
        () => handoff.openRange(0, 60),
        handoff.close,
      ]) {
        ask();
        await settle();
        expect(handoff.value.step, HandoffStep.asking);
        expect(handoff.value.unsaved, [1, 3]);
        handoff.cancel();
        expect(handoff.value.step, HandoffStep.idle);
      }
      expect(host.desk, same(desk));
      expect(pages, isEmpty);
    });

    test('showing the desk loses nothing and does not ask', () async {
      handoff.openDesk();
      await settle();
      expect(handoff.value.step, HandoffStep.idle);
      expect(pages, ['desk']);
    });

    test('discarding does it at once', () async {
      handoff.close();
      await settle();
      handoff.discard();
      await settle();
      expect(host.desk, isNull);
      expect(pages, ['wall']);
    });

    test('saving waits until nothing is unsaved', () async {
      handoff.review(ref);
      await settle();
      handoff.saveAndContinue();
      await settle();
      expect(handoff.value.step, HandoffStep.saving);
      expect(handoff.value.unsaved, [1, 3]);
      expect(sent(), [
        {'type': 'save_event'},
        {'type': 'select_event', 'id': 'e3'},
        {'type': 'save_event'},
      ]);
      await events({3}, current: 3);
      expect(handoff.value.step, HandoffStep.saving);
      expect(hub.live.lastArgs('open_manual_window'), isNull);
      await events({}, current: 3);
      expect(handoff.value.step, HandoffStep.idle);
      expect(hub.live.lastArgs('open_manual_window'), isNotNull);
      expect(pages, ['desk']);
    });

    test('cancelling a save drops what was asked for', () async {
      handoff.close();
      await settle();
      handoff.saveAndContinue();
      await settle();
      handoff.cancel();
      await events({});
      expect(host.desk, isNotNull);
      expect(pages, isEmpty);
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

    test('else the desk opens on the range around it', () async {
      live.workspace.setWindow(const FixedWindow(100, 220));
      await show(const {});
      expect(hub.live.lastArgs('open_manual_window'), isNull);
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
    unawaited(host.close());
  });
}
