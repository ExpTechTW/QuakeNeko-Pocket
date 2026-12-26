import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

import '../../support/window_harness.dart';
import '../engine/fake_engine_hub.dart';

void main() {
  /// Lets the notices and the replies through.
  Future<void> settle() => pumpEventQueue();

  group('the monitor wall', () {
    testWidgets('opens on the span of the settings', (tester) async {
      final window = FakeWindow(
        stored: {
          'display': {'startup_span_s': 1800},
        },
      );
      await tester.pump();
      expect(window.scope.workspace.state.window, const LiveWindow(1800));
    });

    testWidgets('a window the user moved keeps its span', (tester) async {
      final engine = FakeWindow();
      engine.scope.workspace.setSpan(60);
      await tester.pump();
      expect(engine.scope.workspace.state.window, const LiveWindow(60));
    });

    testWidgets('saves its layout a second after a change', (tester) async {
      final window = FakeWindow();
      await tester.pump();
      window.scope.workspace.applyPreset(['TW.NACB..BHZ']);
      await tester.pump(const Duration(milliseconds: 500));
      expect(window.settings.section('workspace')['rows'], hasLength(8));
      await tester.pump(const Duration(seconds: 1));
      expect(window.settings.section('workspace')['rows'], [
        {'nslc': 'TW.NACB..BHZ', 'kind': 'wave'},
      ]);
    });

    testWidgets('a store without a layout leaves the folds alone', (
      tester,
    ) async {
      final fresh = FakeWindow(folded: true);
      await tester.pump(const Duration(seconds: 2));
      expect(fresh.scope.workspace.state.left.collapsed, isTrue);

      final kept = FakeWindow(
        folded: true,
        stored: {
          'workspace': {
            'left': {'tab': 'channels', 'collapsed': false},
          },
        },
      );
      await tester.pump(const Duration(seconds: 2));
      expect(kept.scope.workspace.state.left.collapsed, isFalse);
      expect(kept.scope.workspace.state.left.tab, LeftTab.channels);
    });

    testWidgets('the app clock follows the engine', (tester) async {
      final time = EngineTimeSource();
      final engine = FakeEngineWindow();
      final scope = WindowScope.live(engine, folded: false, time: time);
      addTearDown(scope.dispose);
      engine.addNotice(
        const EngineNotice(
          type: 'stats',
          data: {
            'now': 1000.0,
            'ntp': {'server': 'x', 'synced': true, 'offset_s': 0.25},
          },
        ),
      );
      await tester.pump();
      expect(time.offset, const Duration(milliseconds: 250));
      expect(time.isSynced, isTrue);
      expect(scope.now, closeTo(1000, 1));
    });
  });

  group('what was loaded', () {
    testWidgets('files and a fetch show their verticals', (tester) async {
      final window = FakeWindow(mode: WindowMode.desk);
      window.engine.addNotice(
        const EngineNotice(
          type: 'history',
          data: {
            'history': {
              'state': 'ready',
              't0': 100.0,
              't1': 280.0,
              'traces': 2,
              'channels': [
                {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
                {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHN'},
              ],
            },
          },
        ),
      );
      await tester.pump();
      final page = window.scope.workspace.state;
      expect(page.rows.map((row) => row.nslc), ['TW.NACB..BHZ']);
      expect(page.window, const FixedWindow(100, 280));
    });
  });

  group('one panel at a time', () {
    test('opening one folds the other', () {
      final page = FakeWindow().scope.workspace..onePanel = true;
      expect(page.state.left.collapsed, isFalse);
      expect(page.state.eventPanel.collapsed, isTrue);
      page.setEventPanel(collapsed: false);
      expect(page.state.left.collapsed, isTrue);
      expect(page.state.eventPanel.collapsed, isFalse);
      page.showOnMap();
      expect(page.state.left.collapsed, isFalse);
      expect(page.state.eventPanel.collapsed, isTrue);
    });

    test('a hand-off shows the data, an automatic pick the location', () {
      final page = FakeWindow(mode: WindowMode.desk).scope.workspace
        ..onePanel = true
        ..showHandOffLayout();
      expect(page.state.left.tab, LeftTab.data);
      expect(page.state.left.collapsed, isFalse);
      expect(page.state.eventPanel.collapsed, isTrue);
      page.showAutoPickLayout();
      expect(page.state.left.collapsed, isTrue);
      expect(page.state.eventPanel.collapsed, isFalse);
    });

    test('data that arrives does not cover the waves', () {
      final page = FakeWindow(mode: WindowMode.desk).scope.workspace
        ..onePanel = true
        ..setLeft(collapsed: true)
        ..showLoaded(['TW.NACB..BHZ'], t0: 0, t1: 10);
      expect(page.state.left.collapsed, isTrue);
    });

    test('side by side, both stay open', () {
      final page = FakeWindow().scope.workspace
        ..setEventPanel(collapsed: false);
      expect(page.state.left.collapsed, isFalse);
      expect(page.state.eventPanel.collapsed, isFalse);
    });
  });

  group('opening an event', () {
    testWidgets('becomes a load signal once the engine answers', (
      tester,
    ) async {
      final window = FakeWindow();
      final events = window.scope.events
        ..open(const OpenAction.autoEvent('qn1'));
      expect(window.engine.lastArgs('event_command'), {
        'cmd': const OpenAction.autoEvent('qn1').toCommand().toJson(),
      });
      window.engine.addNotice(_event(id: 'e1', autoId: 'another'));
      await tester.pump();
      expect(events.load.value, isNull);
      window.engine.addNotice(_event(id: 'e2', autoId: 'qn1'));
      await tester.pump();
      expect(events.load.value?.id, 'e2');
      expect(events.load.value?.seq, 1);
      // The same event again: the engine answers with the same view.
      events.open(const OpenAction.autoEvent('qn1'));
      window.engine.addNotice(_event(id: 'e2', autoId: 'qn1'));
      await tester.pump();
      expect(events.load.value?.seq, 2);
    });

    testWidgets('asks before it drops edits', (tester) async {
      final window = FakeWindow(mode: WindowMode.desk);
      window.engine.addNotice(_event(id: 'e1', dirty: true));
      await tester.pump();
      window.scope.events.run(const ConfirmAction.clearWorkspace());
      expect(window.scope.workspace.state.modal, isA<ConfirmModal>());
      expect(window.engine.lastArgs('event_command'), isNull);
      window.scope.events.send(const ConfirmAction.clearWorkspace());
      expect(window.engine.lastArgs('event_command'), {
        'cmd': const EventCommand.clearWorkspace().toJson(),
      });
    });

    testWidgets('going back to live keeps an edited event', (tester) async {
      final window = FakeWindow();
      window.engine.addNotice(_event(id: 'e1', autoId: 'qn1'));
      await tester.pump();
      window.scope.events.returnToLive();
      expect(window.engine.lastArgs('event_command'), {
        'cmd': const EventCommand.clearWorkspace().toJson(),
      });
      window.engine.addNotice(_event(id: 'e1', autoId: 'qn1', dirty: true));
      await tester.pump();
      window.scope.events.returnToLive();
      expect(window.engine.lastArgs('event_command'), {
        'cmd': const EventCommand.newEvent().toJson(),
      });
      expect(window.scope.workspace.isLive, isTrue);
    });
  });

  group('the desk', () {
    const event = ReviewRef(kind: ReviewKind.auto, id: 'qn1', time: 100);

    test('a hand-off opens it and reaches its state', () async {
      final hub = FakeEngineHub();
      final opened = <WindowScope>[];
      final host = DeskHost(hub, onOpen: opened.add);
      addTearDown(host.dispose);
      final desk = await host.review(event);
      expect(hub.live.lastArgs('open_manual_window'), {
        'event': event.toJson(),
      });
      expect(opened, [desk]);
      hub.desk!.addNotice(
        EngineNotice(type: 'review', data: {'event': event.toJson()}),
      );
      await settle();
      expect(desk.desk!.request?.ref.id, 'qn1');
      expect(await host.review(event), same(desk));
    });

    test('two taps open one desk', () async {
      final host = DeskHost(FakeEngineHub());
      addTearDown(host.dispose);
      final [a, b] = await Future.wait([host.open(), host.open()]);
      expect(a, same(b));
    });

    test('edits are only given up on request', () async {
      final hub = FakeEngineHub();
      final host = DeskHost(hub);
      addTearDown(host.dispose);
      final first = await host.open();
      hub.desk!.addNotice(_event(id: 'e1', dirty: true));
      await settle();
      expect(host.hasUnsaved, isTrue);
      expect(await host.open(), same(first));
      for (final lose in [
        () => host.review(event),
        () => host.openRange(0, 60),
        host.close,
      ]) {
        await expectLater(lose(), throwsA(isA<DeskUnsavedException>()));
      }
      expect(host.desk, same(first));
      final second = await host.openRange(0, 60, discard: true);
      expect(second, isNot(same(first)));
      expect(second.desk!.range, (t0: 0.0, t1: 60.0));
      await host.close();
      expect(host.desk, isNull);
      expect(hub.desk, isNull);
    });

    test('an engine that refuses leaves no desk', () async {
      final host = DeskHost(const UnavailableEngineHub());
      addTearDown(host.dispose);
      await expectLater(host.open(), throwsA(isA<EngineCommandException>()));
      expect(host.desk, isNull);
    });
  });
}

EngineNotice _event({required String id, String? autoId, bool dirty = false}) =>
    EngineNotice(
      type: 'event',
      data: {
        'event': {
          'current_id': id,
          'auto_id': autoId,
          'dirty': dirty,
          'events': [
            {'id': id, 'number': 1, 'dirty': dirty},
          ],
        },
      },
    );
