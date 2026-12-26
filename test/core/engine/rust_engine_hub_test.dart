import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/bridge/api/hub.dart';
import 'package:quakeneko_pocket/core/engine/bridge/frb_generated.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/rust_engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';

/// The Rust side of the bridge, played by the test.
final _rust = _FakeRust();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => RustLib.initMock(api: _rust));
  setUp(_rust.reset);

  group('notices', () {
    test(
      'a late listener gets the retained ones in order, then the rest',
      () async {
        final window = RustEngineWindow('main');
        final early = <String>[];
        window.notices.listen((notice) => early.add(notice.type));
        _rust.notice('main', {'type': 'status', 'phase': 'connecting'});
        _rust.notice('main', {'type': 'config', 'config': 1});
        _rust.notice('main', {'type': 'problem', 'message': 'news'});
        _rust.notice('main', {'type': 'status', 'phase': 'connected'});
        await _settle();
        expect(early, ['status', 'config', 'problem', 'status']);

        final late = <EngineNotice>[];
        window.notices.listen(late.add);
        _rust.notice('main', {'type': 'stats', 'now': 2.0});
        await _settle();
        // `problem` was heard; the latest `status` is the one that is kept.
        expect(late.map((notice) => notice.type), [
          'config',
          'status',
          'stats',
        ]);
        expect(late[1].data, {'phase': 'connected'});
        expect(early.last, 'stats');
      },
    );

    test('what came before anybody listened waits for the first', () async {
      final window = RustEngineWindow('manual-1');
      _rust.notice('manual-1', {'type': 'review', 'event': 'a'});
      _rust.notice('manual-1', {'type': 'problem', 'message': 'first'});
      _rust.notice('manual-1', {'type': 'problem', 'message': 'second'});
      _rust.notice('manual-1', {'type': 'monitor_alert'});
      await _settle();

      Future<List<Object?>> heard() async {
        final got = <Object?>[];
        final sub = window.notices.listen((n) => got.add([n.type, n.data]));
        await _settle();
        await sub.cancel();
        return got;
      }

      expect(await heard(), [
        [
          'problem',
          {'message': 'second'},
        ],
        [
          'review',
          {'event': 'a'},
        ],
      ]);
      expect(await heard(), isEmpty, reason: 'both are news once');
    });

    test('a hand-off from before the desk had a session is not lost', () async {
      Map<String, Object?> review(String id) => {
        'type': 'review',
        'event': {
          'kind': 'catalog',
          'id': id,
          'time': 10.0,
          'stations': ['TW.NACB'],
        },
      };
      _rust.answer = (_) => const EngineReply.json('"1.2.3"');
      final window = RustEngineWindow('manual-1');
      _rust.notice('manual-1', {'type': 'status', 'phase': 'disconnected'});
      _rust.notice('manual-1', review('early'));
      await _settle();

      // The session first: the hand-off goes to the first listener only.
      final session = EngineSession(
        notices: window.notices,
        invoke: window.invoke,
      );
      final mirror = ConfigMirror(
        notices: window.notices,
        invoke: window.invoke,
      );
      addTearDown(session.dispose);
      addTearDown(mirror.dispose);
      await _settle();
      // The route that loads the event comes later still.
      final ids = <String>[];
      session.reviews.listen((event) => ids.add(event.id));
      await _settle();
      expect(ids, ['early']);
      expect(session.version.value, '1.2.3');

      _rust.notice('manual-1', review('later'));
      await _settle();
      expect(ids, ['early', 'later']);
    });

    test('a payload that is no notice is dropped', () async {
      final window = RustEngineWindow('main');
      final got = <String>[];
      window.notices.listen((notice) => got.add(notice.type));
      _rust.send('main', const EngineMessage.notice('not json'));
      _rust.send('main', const EngineMessage.notice('{"no": "type"}'));
      _rust.notice('main', {'type': 'stats'});
      await _settle();
      expect(got, ['stats']);
    });
  });

  test('frames reach every listener as they come', () async {
    final window = RustEngineWindow('main');
    final a = <Uint8List>[];
    final b = <Uint8List>[];
    window.frames.listen(a.add);
    window.frames.listen(b.add);
    final frame = Uint8List.fromList([1, 2, 3]);
    _rust.send('main', EngineMessage.frame(frame));
    await _settle();
    expect(a.single, same(frame));
    expect(b.single, same(frame));
  });

  group('commands', () {
    test('a result is decoded, an error is thrown with its text', () async {
      final window = RustEngineWindow('main');
      _rust.answer = (command) => switch (command) {
        'config_command' => EngineReply.json('{"revision": 4}'),
        'render_report_png' => EngineReply.bytes(Uint8List.fromList([137])),
        'remove_viewport' => const EngineReply.json('null'),
        _ => EngineReply.failed('unknown command $command'),
      };

      expect(await window.config({'type': 'get'}), {'revision': 4});
      expect(await window.renderReportPng('dark', 28800), [137]);
      await window.removeViewport('main');
      await expectLater(
        window.invoke('make_coffee'),
        throwsA(
          isA<EngineCommandException>().having(
            (error) => error.message,
            'message',
            'unknown command make_coffee',
          ),
        ),
      );
      // Asked for in the wrong way.
      await expectLater(
        window.invokeBytes('config_command'),
        throwsA(isA<EngineCommandException>()),
      );
      await expectLater(
        window.invoke('render_report_png'),
        throwsA(isA<EngineCommandException>()),
      );

      expect(_rust.begun.take(4), [
        ('main', 'config_command', '{"cmd":{"type":"get"}}'),
        (
          'main',
          'render_report_png',
          '{"theme":"dark","tz_offset_secs":28800}',
        ),
        ('main', 'remove_viewport', '{"id":"main"}'),
        ('main', 'make_coffee', ''),
      ]);
    });

    test('calls are in line before anything is awaited', () async {
      final window = RustEngineWindow('main');
      final calls = [
        window.setViewport({'id': 'a'}),
        window.removeViewport('a'),
        window.setViewport({'id': 'b'}),
      ];
      expect(
        [for (final (_, command, _) in _rust.begun) command],
        ['set_viewport', 'remove_viewport', 'set_viewport'],
      );
      await Future.wait(calls);
    });

    test('a closed window refuses commands and ends its streams', () async {
      final window = RustEngineWindow('main');
      final ended = Future.wait([
        window.frames.drain<void>(),
        window.notices.drain<void>(),
      ]);
      await _settle();
      await window.close();
      await ended;
      await expectLater(
        window.invoke('engine_info'),
        throwsA(isA<EngineCommandException>()),
      );
      expect(_rust.begun, isEmpty);
      await expectLater(window.notices, emitsDone);
    });
  });

  group('desks', () {
    test('each has its label, and a closed one is gone', () async {
      final hub = await _open();
      addTearDown(hub.dispose);
      expect(hub.live.label, 'main');
      expect(hub.desks, isEmpty);

      final both = await Future.wait([hub.openDesk(), hub.openDesk()]);
      expect(both.map((desk) => desk.label), ['manual-1', 'manual-2']);
      expect(hub.desks, both);
      expect(_rust.begun, [
        ('main', 'open_manual_window', '{"event":null}'),
        ('main', 'open_manual_window', '{"event":null}'),
      ]);

      final heard = <String>[];
      both.last.notices.listen((notice) => heard.add(notice.type));
      final ended = both.first.notices.drain<void>();
      await hub.closeDesk('manual-1');
      await ended;
      expect(hub.desks, [both.last]);
      expect(_rust.closedDesks, ['manual-1']);
      await hub.closeDesk('manual-1');
      expect(_rust.closedDesks, ['manual-1']);
      _rust.notice('manual-2', {'type': 'stats'});
      await _settle();
      expect(heard, ['stats']);
      expect((await hub.openDesk()).label, 'manual-3');
    });

    test('an event may go to one that is open', () async {
      final hub = await _open();
      addTearDown(hub.dispose);
      final desk = await hub.openDesk();
      _rust.answer = (_) => const EngineReply.json('"manual-1"');
      expect(await hub.openDesk(event: {'id': 'us1'}), same(desk));
      expect(_rust.begun.last, (
        'main',
        'open_manual_window',
        '{"event":{"id":"us1"}}',
      ));
      expect(hub.desks, [desk]);
    });

    test('closed while it opens, it does not stay open', () async {
      final hub = await _open();
      addTearDown(hub.dispose);
      final opening = hub.openDesk();
      await hub.closeDesk('manual-1');
      await opening;
      expect(hub.desks, isEmpty);
      expect(_rust.closedDesks, ['manual-1']);
    });

    test('the limit has an exception of its own', () async {
      final hub = await _open();
      addTearDown(hub.dispose);
      _rust.answer = (_) => const EngineReply.failed('desk_limit');
      await expectLater(hub.openDesk(), throwsA(isA<DeskLimitException>()));
      expect(hub.desks, isEmpty);
    });

    test('a failure to open leaves the next call free to try', () async {
      final hub = await _open();
      addTearDown(hub.dispose);
      _rust.answer = (_) => const EngineReply.failed('no engine');
      await expectLater(hub.openDesk(), throwsA(isA<EngineCommandException>()));
      _rust.answer = null;
      expect((await hub.openDesk()).label, 'manual-1');
    });
  });

  group('lifecycle', () {
    testWidgets('the engine hears of leaving and coming back, in order', (
      tester,
    ) async {
      final hub = await _open();
      // The first call is slow: the second must still come after it.
      _rust.suspendTakes = Completer<void>();
      void go(List<AppLifecycleState> states) =>
          states.forEach(tester.binding.handleAppLifecycleStateChanged);

      go([AppLifecycleState.inactive]);
      await tester.pump();
      expect(_rust.lifecycle, isEmpty, reason: 'still on screen');
      go([AppLifecycleState.hidden, AppLifecycleState.paused]);
      await tester.pump();
      go([AppLifecycleState.hidden, AppLifecycleState.inactive]);
      go([AppLifecycleState.resumed]);
      await tester.pump();
      expect(_rust.lifecycle, ['suspend']);
      _rust.suspendTakes!.complete();
      await tester.pump();
      expect(_rust.lifecycle, ['suspend', 'resume']);

      go([
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.detached,
      ]);
      await tester.pump();
      expect(_rust.lifecycle, containsAllInOrder(['suspend', 'close']));
      await hub.dispose();
      expect(_rust.lifecycle.where((call) => call == 'close'), hasLength(1));
      await expectLater(hub.openDesk(), throwsA(isA<EngineCommandException>()));
      go([AppLifecycleState.resumed]);
    });

    testWidgets('the engine hears whether the monitor goes on', (tester) async {
      final hub = await _open();
      addTearDown(hub.dispose);
      void go(List<AppLifecycleState> states) =>
          states.forEach(tester.binding.handleAppLifecycleStateChanged);
      void leave() => go([
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]);
      void comeBack() => go([
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]);

      hub.keepMonitor(outOfSight: true);
      await tester.pump();
      expect(_rust.lifecycle, isEmpty, reason: 'on screen it changes nothing');
      leave();
      await tester.pump();
      expect(_rust.lifecycle, ['suspend, monitor kept']);

      // What kept it ended, and came back, before the return.
      hub
        ..keepMonitor(outOfSight: false)
        ..keepMonitor(outOfSight: false);
      await tester.pump();
      hub.keepMonitor(outOfSight: true);
      await tester.pump();
      expect(_rust.lifecycle.skip(1), ['suspend', 'suspend, monitor kept']);

      comeBack();
      await tester.pump();
      _rust.lifecycle.clear();
      hub.keepMonitor(outOfSight: false);
      leave();
      await tester.pump();
      expect(_rust.lifecycle, ['suspend']);
      comeBack();
    });
  });

  test('a hub that did not start says so and refuses every command', () async {
    const hub = UnavailableEngineHub();
    final notices = await hub.live.notices.take(2).toList();
    expect(notices.map((notice) => notice.type), ['status', 'problem']);
    expect(notices.first.data['phase'], 'error');
    expect(hub.desks, isEmpty);
    await expectLater(
      hub.live.engineInfo(),
      throwsA(isA<EngineCommandException>()),
    );
    await expectLater(hub.openDesk(), throwsA(isA<EngineCommandException>()));
    await hub.closeDesk('manual-1');
    hub.keepMonitor(outOfSight: true);
    await hub.dispose();
  });
}

Future<void> _settle() => Future<void>.delayed(Duration.zero);

Future<RustEngineHub> _open() => RustEngineHub.open(
  dataDir: 'd',
  cacheDir: 'c',
  eventsDir: 'e',
  logDir: 'l',
);

final class _FakeRust implements RustLibApi {
  /// The number the page under test gets.
  static const _page = 3;

  final Map<String, StreamController<EngineMessage>> _windows = {};

  /// Window, command and the arguments' JSON text of every call.
  final List<(String, String, String)> begun = [];
  final List<String> closedDesks = [];
  final List<String> lifecycle = [];

  /// Unless a test answers itself, every `open_manual_window` opens a desk.
  EngineReply Function(String command)? answer;
  Completer<void>? suspendTakes;
  int _desks = 0;

  void reset() {
    _windows.clear();
    begun.clear();
    closedDesks.clear();
    lifecycle.clear();
    answer = null;
    suspendTakes = null;
    _desks = 0;
  }

  void send(String window, EngineMessage message) =>
      _windows[window]!.add(message);

  void notice(String window, Map<String, Object?> json) =>
      send(window, EngineMessage.notice(jsonEncode(json)));

  @override
  String crateApiHubLiveWindow() => 'main';

  @override
  List<String> crateApiHubRetainedNoticeKinds() => [
    'config',
    'status',
    'stats',
  ];

  @override
  Future<int> crateApiHubHubOpen({
    required String dataDir,
    required String cacheDir,
    required String eventsDir,
    required String logDir,
  }) async => _page;

  /// Not `expect`, which must not run while a test pumps.
  void _check(int page) {
    if (page != _page) throw ArgumentError.value(page, 'page');
  }

  @override
  Future<void> crateApiHubHubClose({required int page}) async {
    _check(page);
    lifecycle.add('close');
  }

  @override
  Future<void> crateApiHubHubSuspend({
    required int page,
    required bool keepMonitor,
  }) async {
    _check(page);
    lifecycle.add(keepMonitor ? 'suspend, monitor kept' : 'suspend');
    await suspendTakes?.future;
  }

  @override
  Future<void> crateApiHubHubResume({required int page}) async {
    _check(page);
    lifecycle.add('resume');
  }

  @override
  Future<void> crateApiHubDeskClose({required String window}) async =>
      closedDesks.add(window);

  @override
  Stream<EngineMessage> crateApiHubWindowMessages({required String window}) {
    // As the bridge's own stream: one listener, and what comes before it
    // listens is kept.
    return (_windows[window] = StreamController<EngineMessage>()).stream;
  }

  @override
  int crateApiHubCommandBegin({
    required String window,
    required String command,
    required String argsJson,
  }) {
    begun.add((window, command, argsJson));
    return begun.length - 1;
  }

  @override
  Future<EngineReply> crateApiHubCommandFinish({required int ticket}) async {
    final (_, command, _) = begun[ticket];
    if (answer case final answer?) return answer(command);
    return EngineReply.json(
      command == 'open_manual_window' ? '"manual-${++_desks}"' : 'null',
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
