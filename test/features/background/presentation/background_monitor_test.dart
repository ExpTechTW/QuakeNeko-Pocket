import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/features/background/domain/background_service.dart';
import 'package:quakeneko_pocket/features/background/domain/background_state.dart';
import 'package:quakeneko_pocket/features/background/presentation/background_monitor.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../core/engine/fake_engine_hub.dart';
import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';

/// The service as `MonitorService.kt` answers: it comes up, or says why not,
/// after the call and not during it.
final class _FakeService implements BackgroundService {
  @override
  bool supported = true;

  /// What stands in the way.
  BackgroundObstacle? why;

  /// The notification on screen; null while there is none.
  BackgroundNotice? visible;

  /// What it was told to do, in order.
  final List<String> calls = [];

  void Function(BackgroundEvent event)? _onEvent;

  @override
  set onEvent(void Function(BackgroundEvent event)? listener) =>
      _onEvent = listener;

  bool get heard => _onEvent != null;

  void say(BackgroundEvent event) => _onEvent?.call(event);

  @override
  Future<BackgroundObstacle?> obstacle() async => why;

  @override
  Future<void> openSettings() async => calls.add('settings');

  @override
  Future<void> show(BackgroundNotice notice) async {
    calls.add('show');
    await null;
    if (why != null) return end(why);
    visible = notice;
    say(const BackgroundRunning());
  }

  @override
  Future<void> stop() async {
    calls.add('stop');
    await null;
    if (visible != null) end(null);
  }

  /// The system or the app ends it.
  void end(BackgroundObstacle? obstacle) {
    visible = null;
    say(BackgroundEnded(obstacle));
  }
}

final class _Test {
  _Test({bool? on}) {
    window.settings.put('general', {'locale': 'zh-TW'});
    settings = SettingsStore.inMemory({
      SettingKeys.language.name: 'chosen',
      SettingKeys.keepMonitoring.name: ?on,
    });
    language = LanguageSync(settings, window.scope.config);
    addTearDown(language.dispose);
  }

  final FakeWindow window = FakeWindow();
  final FakeEngineHub hub = FakeEngineHub();
  final _FakeService service = _FakeService();
  final AppLocalizations l10n = lookupAppLocalizations(AppLanguage.zhTW.locale);
  late final SettingsStore settings;
  late final LanguageSync language;
  late final BackgroundMonitor monitor;

  bool allowed = true;
  int asked = 0;

  void start() => monitor = BackgroundMonitor(
    window.scope,
    hub: hub,
    service: service,
    settings: settings,
    language: language,
    ask: () async {
      asked++;
      return allowed;
    },
  );

  void link(String phase) => window.engine.addNotice(
    notice('status', {'source': 'x', 'phase': phase, 'detail': ''}),
  );

  void report(String state, [Map<String, Object?> over = const {}]) =>
      window.engine.addNotice(
        notice('monitor', {
          'monitor': {...runningMonitor, 'state': state, ...over},
        }),
      );

  /// Every monitor command that was sent.
  List<Object?> get orders => [
    for (final (name, args) in window.engine.calls)
      if (name == 'monitor_command') (args['cmd']! as Map)['type'],
  ];
}

void main() {
  Future<_Test> open(WidgetTester tester, {bool? on = true}) async {
    final test = _Test(on: on)..start();
    await tester.pump();
    return test;
  }

  /// With the monitor and the service both running.
  Future<_Test> running(WidgetTester tester) async {
    final test = await open(tester);
    test
      ..link('connected')
      ..report('running');
    await tester.pump();
    expect(test.service.visible, isNotNull);
    return test;
  }

  testWidgets('it is off in a new store, and the monitor stops when hidden', (
    tester,
  ) async {
    final test = await open(tester, on: null);
    test
      ..link('connected')
      ..report('running');
    await tester.pump();
    expect(test.monitor.value, BackgroundState.off);
    expect(test.service.visible, isNull);
    expect(test.service.calls, isNot(contains('show')));
    expect(test.hub.keepsMonitor, isFalse);
    expect(test.asked, 0);
  });

  testWidgets('the notification is there while the engine reports a monitor', (
    tester,
  ) async {
    final test = await open(tester);
    expect(test.service.visible, isNull, reason: 'nothing reported yet');
    expect(test.hub.keepsMonitor, isNot(isTrue));

    test
      ..link('connected')
      ..report('running');
    await tester.pump();
    expect(test.service.visible?.title, test.l10n.backgroundNoticeRunning);
    expect(test.service.visible?.body, contains('12'));
    expect(test.hub.keepsMonitor, isTrue);
    expect(test.monitor.value, BackgroundState.on);

    // Whoever stopped it.
    test.report('stopped');
    await tester.pump();
    expect(test.service.visible, isNull);
    expect(test.hub.keepsMonitor, isFalse);
    expect(test.monitor.value, BackgroundState.on, reason: 'still wanted');

    test.report('no_data');
    await tester.pump();
    expect(test.service.visible?.title, test.l10n.backgroundNoticeNoData);
    expect(test.hub.keepsMonitor, isTrue);
  });

  testWidgets('it says what holds now', (tester) async {
    final test = await running(tester);
    // The engine still reports a running monitor for minutes after this.
    test.link('reconnecting');
    await tester.pump();
    expect(test.service.visible?.title, test.l10n.backgroundNoticeOffline);
    test.link('connected');
    await tester.pump();
    expect(test.service.visible?.title, test.l10n.backgroundNoticeRunning);
    test.report('error', {'error': 'model missing'});
    await tester.pump();
    expect(test.service.visible?.title, test.l10n.backgroundNoticeError);
    expect(test.service.visible?.body, 'model missing');
    expect(test.hub.keepsMonitor, isTrue);

    // Nothing new, nothing sent.
    test.report('error', {'error': 'model missing', 'lag_s': 9});
    final sent = test.service.calls.length;
    await tester.pump();
    expect(test.service.calls, hasLength(sent));

    test.window.settings.put('general', {'locale': 'en'});
    await tester.pump();
    expect(
      test.service.visible?.title,
      lookupAppLocalizations(AppLanguage.en.locale).backgroundNoticeError,
    );
  });

  testWidgets('its stop button stops the monitor, as the user does', (
    tester,
  ) async {
    final test = await running(tester);
    test.service.say(const BackgroundStopPressed());
    await tester.pump();
    expect(test.orders, ['monitor_stop']);
    // Still there: the engine has not said that it stopped.
    expect(test.service.visible, isNotNull);
    test.report('stopped');
    await tester.pump();
    expect(test.service.visible, isNull);
    expect(test.settings.getBool(SettingKeys.keepMonitoring), isTrue);

    // Refused: the monitor runs on, and so the notification stays.
    test.report('running');
    await tester.pump();
    test.window.engine.answers['monitor_command'] =
        const EngineCommandException('busy');
    test.service.say(const BackgroundStopPressed());
    await tester.pump();
    expect(test.service.visible, isNotNull);
  });

  testWidgets('a service that ends takes the promise back at once', (
    tester,
  ) async {
    final test = await running(tester);
    // The user turned the notifications off in the system's settings.
    test.service
      ..why = BackgroundObstacle.blocked
      ..end(BackgroundObstacle.blocked);
    expect(test.hub.keepsMonitor, isFalse);
    expect(test.monitor.value, BackgroundState.blocked);

    // Allowed again, and back in the app: it starts by itself.
    test.service.why = null;
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    expect(test.service.visible, isNotNull);
    expect(test.hub.keepsMonitor, isTrue);
    expect(test.monitor.value, BackgroundState.on);
  });

  testWidgets('a start that is refused promises nothing', (tester) async {
    final test = await open(tester);
    test.service.why = BackgroundObstacle.refused;
    test
      ..link('connected')
      ..report('running');
    await tester.pump();
    expect(test.service.calls, contains('show'));
    expect(test.hub.keepsMonitor, isFalse);
    expect(test.monitor.value, BackgroundState.refused);
  });

  testWidgets('a service that comes up after it was told to stop is not kept', (
    tester,
  ) async {
    final test = await running(tester);
    test.report('stopped');
    await tester.pump();
    test.service.say(const BackgroundRunning());
    expect(test.hub.keepsMonitor, isFalse);
  });

  testWidgets('an obstacle shows without a monitor that runs', (tester) async {
    final test = _Test(on: true)
      ..service.why = BackgroundObstacle.restricted
      ..start();
    await tester.pump();
    expect(test.monitor.value, BackgroundState.restricted);
  });

  testWidgets('turning it on asks, and a refusal leaves it off', (
    tester,
  ) async {
    final test = await open(tester, on: null);
    test
      ..link('connected')
      ..report('running')
      ..allowed = false;
    await tester.pump();
    expect(await test.monitor.choose(on: true), isFalse);
    expect(test.asked, 1);
    expect(test.settings.getBool(SettingKeys.keepMonitoring), isNull);
    expect(test.monitor.value, BackgroundState.off);
    expect(test.service.visible, isNull);

    test.allowed = true;
    expect(await test.monitor.choose(on: true), isTrue);
    await tester.pump();
    expect(test.settings.getBool(SettingKeys.keepMonitoring), isTrue);
    expect(test.service.visible, isNotNull);
    expect(test.hub.keepsMonitor, isTrue);

    // Off again, without a question. The monitor itself is not touched.
    expect(await test.monitor.choose(on: false), isTrue);
    await tester.pump();
    expect(test.asked, 2);
    expect(test.service.visible, isNull);
    expect(test.hub.keepsMonitor, isFalse);
    expect(test.orders, isEmpty);
  });

  testWidgets('the system page opens for what no question covers', (
    tester,
  ) async {
    final test = await open(tester, on: null);
    test
      ..link('connected')
      ..report('running');
    await tester.pump();
    expect(await test.monitor.choose(on: true), isTrue);
    expect(test.service.calls, isNot(contains('settings')));

    // The app may post, but its channel is turned off.
    test.service
      ..why = BackgroundObstacle.blocked
      ..end(BackgroundObstacle.blocked);
    expect(test.monitor.value, BackgroundState.blocked);
    expect(await test.monitor.choose(on: true), isTrue);
    expect(test.service.calls.last, 'settings');
  });

  testWidgets('it starts as soon as nothing is in the way any more', (
    tester,
  ) async {
    final test = _Test(on: true)..service.why = BackgroundObstacle.blocked;
    test
      ..start()
      ..link('connected')
      ..report('running');
    await tester.pump();
    expect(test.monitor.value, BackgroundState.blocked);

    // Allowed from this very switch, which was on all along.
    test.service.why = null;
    expect(await test.monitor.choose(on: true), isTrue);
    await tester.pump();
    expect(test.service.visible, isNotNull);
    expect(test.hub.keepsMonitor, isTrue);

    // Allowed elsewhere on the page, by the system's question over it.
    test.service
      ..why = BackgroundObstacle.blocked
      ..end(BackgroundObstacle.blocked);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    test.service.why = null;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(test.service.visible, isNotNull);
    expect(test.monitor.value, BackgroundState.on);
  });

  testWidgets('one from before a hot restart is taken over, or ended', (
    tester,
  ) async {
    final off = _Test(on: false)..start();
    await tester.pump();
    expect(off.service.calls, ['stop']);

    final kept = await open(tester);
    expect(kept.service.calls, isEmpty, reason: 'the engine said nothing yet');
    kept
      ..link('connected')
      ..report('running');
    await tester.pump();
    expect(kept.service.calls, ['show']);
    expect(kept.hub.keepsMonitor, isTrue);

    final gone = await open(tester);
    gone.report('stopped');
    await tester.pump();
    expect(gone.service.calls, ['stop']);
  });

  testWidgets('a system without one is left alone', (tester) async {
    final test = _Test(on: true)
      ..service.supported = false
      ..start();
    test
      ..link('connected')
      ..report('running');
    await tester.pump();
    expect(test.monitor.value, BackgroundState.unsupported);
    expect(test.service.calls, isEmpty);
    expect(test.service.heard, isFalse);
    expect(test.hub.keepsMonitor, isNull);
    test.window.scope.dispose();
  });

  testWidgets('it ends with the window', (tester) async {
    final test = await running(tester);
    test.window.scope.dispose();
    await tester.pump();
    expect(test.service.visible, isNull);
    expect(test.hub.keepsMonitor, isFalse);
    expect(test.service.heard, isFalse);
  });
}
