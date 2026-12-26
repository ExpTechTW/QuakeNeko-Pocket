import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/app.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/app/window/app_windows.dart';
import 'package:quakeneko_pocket/app/window/open_alert.dart';
import 'package:quakeneko_pocket/app/window/window_page.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/presentation/alert_banner.dart';
import 'package:quakeneko_pocket/features/events/presentation/auto_events_list.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../core/engine/fake_engine_hub.dart';
import '../../core/engine/notices.dart';
import '../../features/events/support.dart' as events;
import '../../support/fake_map.dart';
import '../../support/fake_settings.dart';

final _l10n = AppLocalizationsEn();

/// The app over a fake engine that has said nothing about its events.
final class _App {
  final FakeEngineHub hub = FakeEngineHub();
  final events.FakeNotifier notifier = events.FakeNotifier();
  final GoRouter router = createRouter();
  late final AppWindows windows;

  FakeEngineWindow get engine => hub.live;
  WorkspaceState get wall => windows.live.workspace.state;
  String get at => router.state.uri.path;

  /// The events the live engine was asked to open.
  List<Object?> get opened => [
    for (final (name, args) in engine.calls)
      if (name == 'event_command')
        if (args['cmd'] case {'type': 'open_auto_event', 'id': final id}) id,
  ];

  Future<void> start(WidgetTester tester, {String? launch}) async {
    // Wide, so that the list of events is beside the waves.
    tester.view.physicalSize = const Size(1194, 834);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(router.dispose);
    useFakeMap();
    notifier.launch = launch;
    final settings = SettingsStore.inMemory();
    await settings.setString(SettingKeys.language, 'chosen');
    final store = FakeSettings(engine)..put('general', {'locale': 'en'});
    await tester.pumpWidget(
      QnpApp(
        router: router,
        notifier: notifier,
        deps: SharedDeps(
          settings: settings,
          engine: const EngineInfo(bridgeVersion: '1', engineVersion: '2'),
          hub: hub,
          time: EngineTimeSource(),
        ),
      ),
    );
    store.notify();
    windows = tester.element(find.byType(WindowPage)).read<AppWindows>();
    await settle(tester);
  }

  /// The monitor runs and lists [ids], in the order a late listener hears it.
  Future<void> list(WidgetTester tester, List<String> ids) async {
    engine
      ..addNotice(notice('monitor', {'monitor': runningMonitor}))
      ..addNotice(
        events.autoNotice([for (final id in ids) events.autoJson(id)]),
      );
    await settle(tester);
  }

  /// The engine has opened [id], or [refused] to.
  Future<void> answer(
    WidgetTester tester,
    String id, {
    bool refused = false,
  }) async {
    engine.addNotice(
      notice('event', {
        'event': eventView({
          'dirty': false,
          'auto_id': refused ? null : id,
          'scope': {
            't0': events.at - 10,
            't1': events.at + 110,
            'channels': ['TW.NACB..BHZ'],
          },
          'message': {
            'key': refused ? 'event.open_failed' : 'event.opened',
            'args': {'name': id, 'text': 'no automatic event $id'},
          },
        }),
      }),
    );
    await settle(tester);
  }

  /// A desk with edits, in front.
  Future<void> openDirtyDesk(WidgetTester tester) async {
    windows.handoff.openDesk();
    await settle(tester);
    hub.desk!.addNotice(notice('event', {'event': eventView()}));
    await settle(tester);
    expect(at, AppRoutes.desk);
    expect(DeskHost.hasUnsaved(windows.host.desk!), isTrue);
  }

  static Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
}

void main() {
  /// What the wall shows of an event opened by [open].
  Future<(Object?, Object?, Object?, Object?)> shown(
    WidgetTester tester,
    Future<void> Function(_App app) open,
  ) async {
    await tester.pumpWidget(const SizedBox());
    final app = _App();
    await app.start(tester);
    await app.list(tester, ['qn2', 'qn1']);
    app.engine.addNotice(events.alertNotice('qn1'));
    await _App.settle(tester);
    await open(app);
    await _App.settle(tester);
    expect(app.opened, ['qn1']);
    await app.answer(tester, 'qn1');
    expect(find.byType(AlertBanner), findsOneWidget);
    return (
      app.wall.window,
      app.wall.rows.map((row) => row.nslc).toList().toString(),
      app.wall.mapFocus?.toString(),
      [for (final item in app.windows.alerts.queue) item.id].toString(),
    );
  }

  testWidgets('a tap does what a tap on the row of the event does', (
    tester,
  ) async {
    final byRow = await shown(tester, (app) async {
      if (app.wall.eventPanel.collapsed) {
        app.windows.live.workspace.setEventPanel(collapsed: false);
        await _App.settle(tester);
      }
      await tester.tap(
        find.byWidgetPredicate(
          (widget) => widget is AutoEventRow && widget.item.id == 'qn1',
        ),
      );
    });
    final byTap = await shown(tester, (app) async => app.notifier.tap!('qn1'));
    expect(byTap, byRow);
    expect(byTap.$1, isA<FixedWindow>());
    expect(byTap.$3, isNotNull);
    // The alert is dealt with by a review or by the user.
    expect(byTap.$4, '[qn1]');
  });

  testWidgets('the pages and dialogs over the wall are closed', (tester) async {
    final app = _App();
    await app.start(tester);
    await app.list(tester, ['qn1']);
    app.windows.live.workspace.openModal(const WorkspaceModal.deleteAuto('x'));
    app.router.push<void>(AppRoutes.settings(WindowMode.live)).ignore();
    await _App.settle(tester);
    showQnModal<void>(
      tester.element(find.byType(SettingsPage)),
      builder: (_, _) => const Text('over the settings'),
    ).ignore();
    await _App.settle(tester);
    expect(find.text('over the settings'), findsOneWidget);

    app.notifier.tap!('qn1');
    await _App.settle(tester);
    expect(app.at, AppRoutes.wall);
    expect(find.text('over the settings'), findsNothing);
    expect(find.byType(SettingsPage), findsNothing);
    expect(app.wall.modal, isNull);
    expect(app.opened, ['qn1']);

    // A dialog over the wall itself is no page's to take along.
    showQnModal<void>(
      tester.element(find.byType(WindowPage)),
      builder: (_, _) => const Text('over the wall'),
    ).ignore();
    await _App.settle(tester);
    expect(find.text('over the wall'), findsOneWidget);
    app.notifier.tap!('qn1');
    await _App.settle(tester);
    expect(find.text('over the wall'), findsNothing);

    // The router still knows its way.
    app.router.push<void>(AppRoutes.settings(WindowMode.live)).ignore();
    await _App.settle(tester);
    expect(find.byType(SettingsPage), findsOneWidget);
    app.router.pop();
    await _App.settle(tester);
    expect(app.at, AppRoutes.wall);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a desk is left as it is, with its edits', (tester) async {
    final app = _App();
    await app.start(tester);
    await app.list(tester, ['qn1']);
    await app.openDirtyDesk(tester);
    final desk = app.hub.desk!;
    app.router.push<void>(AppRoutes.log(WindowMode.desk)).ignore();
    await _App.settle(tester);
    desk.calls.clear();

    app.notifier.tap!('qn1');
    await _App.settle(tester);
    expect(app.at, AppRoutes.wall);
    expect(app.opened, ['qn1']);
    expect(app.hub.desk, same(desk));
    expect(DeskHost.hasUnsaved(app.windows.host.desk!), isTrue);
    expect([
      for (final (name, _) in desk.calls)
        if (name == 'event_command') name,
    ], isEmpty);
  });

  testWidgets('the question of the desk stays in front', (tester) async {
    final app = _App();
    await app.start(tester);
    await app.list(tester, ['qn1']);
    await app.openDirtyDesk(tester);
    app.windows.handoff.close(app.windows.host.desk!);
    await _App.settle(tester);
    expect(find.text(_l10n.reviewDeskUnsavedClose), findsOneWidget);

    app.notifier.tap!('qn1');
    await _App.settle(tester);
    expect(app.at, AppRoutes.desk);
    expect(find.text(_l10n.reviewDeskUnsavedClose), findsOneWidget);
    expect(app.opened, ['qn1']);
    await app.answer(tester, 'qn1');
    app.windows.handoff.cancel();
    app.router.go(AppRoutes.wall);
    await _App.settle(tester);
    expect(app.wall.window, isA<FixedWindow>());
  });

  for (final (name, modal) in [
    (
      'losing edits',
      const WorkspaceModal.confirm(ConfirmAction.clearWorkspace()),
    ),
    (
      'clearing picks made by hand',
      const WorkspaceModal.confirmAutopick(
        manualCount: 2,
        command: EventCommand.clearWorkspace(),
      ),
    ),
  ]) {
    testWidgets('the page asking about $name stays in front', (tester) async {
      final app = _App();
      await app.start(tester);
      await app.list(tester, ['qn1']);
      await app.openDirtyDesk(tester);
      final desk = app.windows.host.desk!.workspace..openModal(modal);
      await _App.settle(tester);
      app.notifier.tap!('qn1');
      await _App.settle(tester);
      expect(app.at, AppRoutes.desk);
      expect(desk.state.modal, modal);
      expect(app.opened, ['qn1']);

      // Left open on a desk that is not in front, it holds nobody up.
      app.router.go(AppRoutes.wall);
      await _App.settle(tester);
      app.router.push<void>(AppRoutes.log(WindowMode.live)).ignore();
      await _App.settle(tester);
      app.notifier.tap!('qn1');
      await _App.settle(tester);
      expect(app.at, AppRoutes.wall);
      expect(desk.state.modal, modal);
    });
  }

  testWidgets('a tap that starts the app waits for the list of events', (
    tester,
  ) async {
    final app = _App();
    await app.start(tester, launch: 'qn1');
    expect(app.opened, isEmpty);
    // The engine's state comes before its list.
    app.engine.addNotice(notice('monitor', {'monitor': runningMonitor}));
    await _App.settle(tester);
    expect(app.opened, isEmpty);
    await app.list(tester, ['qn1']);
    expect(app.opened, ['qn1']);
    await app.list(tester, ['qn2', 'qn1']);
    expect(app.opened, ['qn1']);
    await app.answer(tester, 'qn1');
    expect(app.wall.window, isA<FixedWindow>());

    await tester.pump(openAlertPatience);
    expect(find.text(_l10n.notifyOpenFailed), findsNothing);
  });

  testWidgets('an app that was hidden shows the event when it is back', (
    tester,
  ) async {
    final app = _App();
    await app.start(tester);
    await app.list(tester, ['qn1']);
    app.router.push<void>(AppRoutes.log(WindowMode.live)).ignore();
    await _App.settle(tester);
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    app.notifier.tap!('qn1');
    await tester.pump();
    expect(app.opened, ['qn1']);
    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await app.answer(tester, 'qn1');
    expect(app.at, AppRoutes.wall);
    expect(app.wall.window, isA<FixedWindow>());
  });

  testWidgets('an event that is gone is said to be gone', (tester) async {
    final app = _App();
    await app.start(tester, launch: 'gone');
    await app.list(tester, ['qn1']);
    // The engine is asked all the same: the list may be a replay's.
    expect(app.opened, ['gone']);
    await app.answer(tester, 'gone', refused: true);
    expect(find.text(_l10n.notifyOpenFailed), findsOneWidget);
    expect(find.text(_l10n.notifyGone), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close).hitTestable().last);
    await _App.settle(tester);
    expect(find.text(_l10n.notifyGone), findsNothing);
    await tester.pump(openAlertPatience);
    expect(find.text(_l10n.notifyOpenFailed), findsNothing);
  });

  testWidgets('an engine that does not answer is said not to', (tester) async {
    final app = _App();
    await app.start(tester, launch: 'qn1');
    await tester.pump(openAlertPatience);
    await _App.settle(tester);
    expect(find.text(_l10n.notifyNoAnswer), findsOneWidget);
    // Too late: the user has been told.
    await app.list(tester, ['qn1']);
    expect(app.opened, isEmpty);
  });

  testWidgets('of two taps the later one opens', (tester) async {
    final app = _App();
    await app.start(tester, launch: 'qn1');
    app.notifier.tap!('qn2');
    await app.list(tester, ['qn2', 'qn1']);
    expect(app.opened, ['qn2']);
    await app.answer(tester, 'qn2');
    expect(find.text(_l10n.notifyOpenFailed), findsNothing);
  });
}
