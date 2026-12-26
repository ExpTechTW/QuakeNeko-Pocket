import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/features/events/presentation/window_top_bar.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/shell/top_bar.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../support.dart';

final class _Bar {
  _Bar(this.window);

  final FakeWindow window;
  final MenuController gotoTime = MenuController();
  final List<String> opened = [];

  /// The settings commands sent, by their tag.
  List<Object?> get configured => [
    for (final (name, args) in window.engine.calls)
      if (name == 'config_command') (args['cmd']! as Map)['type'],
  ];
}

Map<String, Object?> _link(String id, [Map<String, Object?> over = const {}]) =>
    {
      'id': id,
      'name': id,
      'protocol': 'seedlink',
      'endpoint': 'example.org:18000',
      'phase': 'connected',
      'detail': '',
      'channels': 6,
      'streams': ['TW.NACB..BHZ', 'TW.SSLB..BHZ'],
      ...over,
    };

Map<String, Object?> _source(String id) => {
  'id': id,
  'name': id,
  'protocol': 'seedlink',
  'enabled': true,
  'endpoint': 'example.org:18000',
};

void main() {
  Future<(_Bar, AppLocalizations)> open(
    WidgetTester tester, {
    // Wide enough for every group: the test font is twice as wide as a real
    // one.
    Size size = const Size(1800, 900),
    AppLanguage language = AppLanguage.en,
    WindowMode mode = WindowMode.live,
    bool desks = false,
  }) async {
    final bar = _Bar(FakeWindow(mode: mode));
    bar.window.settings.put('sources', {
      'sources': [_source('geofon'), _source('earthscope')],
    });
    void log() => bar.opened.add('log');
    void settings() => bar.opened.add('settings');
    final l10n = await pumpInWindow(
      tester,
      bar.window,
      size: size,
      language: language,
      Scaffold(
        body: Column(
          children: [
            SizedBox(
              height: 38,
              child: mode == WindowMode.live
                  ? LiveTopBar(
                      role: const QnChip(label: 'Live'),
                      onOpenReview: () => bar.opened.add('review'),
                      desks: desks
                          ? (_) => [
                              for (final desk in const ['#1', '#2'])
                                QnMenuItem(
                                  label: desk,
                                  onPressed: () => bar.opened.add(desk),
                                ),
                            ]
                          : null,
                      onManageSources: () => bar.opened.add('sources'),
                      onOpenLog: log,
                      onOpenSettings: settings,
                      gotoTime: bar.gotoTime,
                    )
                  : WindowTopBar(
                      role: const QnChip(label: 'Review'),
                      data: FittingGroup(
                        id: TopBarGroup.data,
                        child: const Text('scope'),
                        entries: (_) => const [],
                      ),
                      actions: FittingGroup(
                        id: TopBarGroup.actions,
                        child: const Text('save'),
                        entries: (_) => const [],
                      ),
                      onOpenLog: log,
                      onOpenSettings: settings,
                      gotoTime: bar.gotoTime,
                    ),
            ),
            const Expanded(child: SizedBox()),
          ],
        ),
      ),
    );
    bar.window.engine
      ..addNotice(notice('monitor', {'monitor': runningMonitor}))
      ..addNotice(
        notice('status', {
          'source': 'geofon + earthscope',
          'phase': 'connected',
          'detail': '',
        }),
      )
      ..addNotice(
        notice('sources', {
          'sources': [
            _link('geofon'),
            _link('earthscope', {
              'phase': 'error',
              'detail': 'connection refused',
              'channels': 0,
              'streams': <Object?>[],
            }),
          ],
        }),
      )
      ..addNotice(
        notice('stats', {
          'packets_per_s': 12.3,
          'median_latency_s': 1.2,
          'now': at + 3600,
          'ntp': {'server': 'time.example.org', 'synced': true, 'offset_s': 0},
          'latency': <Object?>[],
        }),
      );
    await tester.pump();
    await tester.pump();
    return (bar, l10n);
  }

  testWidgets('the monitor shows its state and starts and stops', (
    tester,
  ) async {
    final (bar, l10n) = await open(tester);
    await tester.tap(
      find.bySemanticsLabel(
        '${l10n.monitorLabel} · ${l10n.monitorStateRunning}',
      ),
    );
    await tester.pump();
    expect(find.text('12 / 18'), findsOneWidget);
    expect(find.text('820 ms'), findsOneWidget);
    await tester.tap(find.text(l10n.monitorStop));
    expect([
      for (final (name, _) in bar.window.engine.calls) name,
    ], contains('monitor_command'));

    // The popover is the page's own: it follows the engine while it is open.
    bar.window.engine.addNotice(
      notice('monitor', {
        'monitor': {
          ...runningMonitor,
          'state': 'error',
          'error': 'model missing',
          'replay': {'t0': at - 600, 't1': at, 'now': at - 60},
        },
      }),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('model missing'), findsOneWidget);
    expect(find.text('03:42:20'), findsOneWidget);
    expect(find.text('03:33:20–03:43:20'), findsOneWidget);
  });

  testWidgets('the monitor says a dash before the engine reported it', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pumpInWindow(
      tester,
      window,
      size: const Size(1800, 900),
      LiveTopBar(
        role: const SizedBox(),
        onOpenReview: () {},
        onManageSources: () {},
        onOpenLog: () {},
        onOpenSettings: () {},
      ),
    );
    await tester.tap(find.bySemanticsLabel('${l10n.monitorLabel} · —'));
    await tester.pump();
    expect(find.text(l10n.monitorNotReported), findsOneWidget);
    expect(find.text(l10n.monitorStart), findsOneWidget);
  });

  testWidgets('each source is connected and disconnected on its own', (
    tester,
  ) async {
    final (bar, l10n) = await open(tester);
    await tester.tap(
      find.bySemanticsLabel('geofon + earthscope, ${l10n.sourceConnected}'),
    );
    await tester.pump();
    expect(
      find.text(
        'SeedLink · '
        '${l10n.sourcesSubscribedSummary(stations: 2, channels: 6)}',
      ),
      findsOneWidget,
    );
    expect(find.text('connection refused'), findsOneWidget);
    // Both links are up or trying, so there is nothing to connect.
    expect(find.text(l10n.sourcesConnectAll), findsNothing);
    bar.window.engine.calls.clear();
    await tester.tap(
      find.bySemanticsLabel('${l10n.sourcesDisconnectOne} geofon'),
    );
    expect(bar.configured, ['source_disconnect']);

    bar.window.engine.addNotice(
      notice('sources', {
        'sources': [
          _link('geofon', {'phase': 'disconnected'}),
        ],
      }),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.sourcesConnectAll), findsOneWidget);
    expect(find.text(l10n.sourcesDisconnectAll), findsNothing);
    await tester.tap(find.text(l10n.sourcesManage));
    await tester.pump();
    expect(bar.opened, ['sources']);
  });

  testWidgets('problems show until the log was opened from here', (
    tester,
  ) async {
    final (bar, l10n) = await open(tester);
    expect(find.byType(ProblemCount), findsNothing);
    bar.window.engine
      ..addNotice(notice('problem', {'message': 'one'}))
      ..addNotice(notice('problem', {'message': 'two'}));
    await tester.pump();
    await tester.pump();
    expect(find.bySemanticsLabel(l10n.a11yUnread(n: 2)), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(l10n.topProblems(n: 2)));
    await tester.pump();
    expect(bar.opened, ['log']);
    expect(bar.window.scope.workspace.state.logSeen, 2);
    expect(find.byType(ProblemCount), findsNothing);
  });

  testWidgets('a time leaves live follow, and now goes back to it', (
    tester,
  ) async {
    final (bar, l10n) = await open(tester);
    final page = bar.window.scope.workspace;
    await tester.tap(find.text(l10n.topGoto));
    await tester.pump();
    await tester.pump();
    await tester.enterText(find.byType(TextField), '2026-11-10 03:43:20');
    await tester.tap(find.text(l10n.topGotoApply));
    await tester.pump();
    final window = page.state.window as FixedWindow;
    expect((window.t0 + window.t1) / 2, closeTo(at, 1e-3));
    expect(find.byType(TextField), findsNothing);

    // The shortcut opens the same panel.
    bar.gotoTime.open();
    await tester.pump();
    await tester.pump();
    expect(find.text('2026-11-10 03:43:20'), findsOneWidget);
    // A time that has not come is refused in words, and the panel stays.
    await tester.enterText(find.byType(TextField), '2030-01-01 00:00:00');
    await tester.tap(find.text(l10n.topGotoApply));
    await tester.pump();
    expect(find.text(l10n.topGotoFuture), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'now');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(page.state.window, isA<LiveWindow>());
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('the desk offers the ends and the middle of its data', (
    tester,
  ) async {
    final (bar, l10n) = await open(tester, mode: WindowMode.desk);
    bar.window.engine.addNotice(
      notice('mseed_loaded', {
        'mseed': {
          'files': ['a.mseed'],
          'channels': <Object?>[],
          't0': at,
          't1': at + 600,
          'traces': 3,
        },
      }),
    );
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text(l10n.topGoto));
    await tester.pump();
    expect(find.text(l10n.topGotoRange), findsOneWidget);
    // Outside the data: refused, with the nearest time to take instead.
    await tester.enterText(find.byType(TextField), '2026-11-10 05:00:00');
    await tester.tap(find.text(l10n.topGotoApply));
    await tester.pump();
    expect(find.text(l10n.topGotoOutOfRange), findsOneWidget);
    await tester.tap(find.text(l10n.topGotoEnd));
    await tester.pump();
    final window = bar.window.scope.workspace.state.window as FixedWindow;
    expect((window.t0 + window.t1) / 2, closeTo(at + 600, 1e-3));
  });

  testWidgets('the way to a desk is a menu once one is open', (tester) async {
    for (final (size, folded) in const [
      (Size(1800, 900), false),
      (Size(320, 568), true),
    ]) {
      for (final desks in [false, true]) {
        final (bar, l10n) = await open(tester, size: size, desks: desks);
        if (folded) {
          await tester.tap(find.bySemanticsLabel(l10n.waveToolbarMore));
          await tester.pump();
        }
        await tester.tap(
          find.text(l10n.liveShellOpenReview).hitTestable().last,
        );
        await tester.pump();
        await tester.pump();
        if (!desks) {
          expect(bar.opened, ['review']);
        } else {
          expect(bar.opened, isEmpty);
          await tester.tap(find.text('#2').hitTestable());
          await tester.pump();
          expect(bar.opened, ['#2']);
        }
        await tester.pumpWidget(const SizedBox());
      }
    }
  });

  testWidgets('what does not fit works from the overflow menu', (tester) async {
    final (bar, l10n) = await open(tester, size: const Size(667, 375));
    await tester.tap(find.bySemanticsLabel(l10n.waveToolbarMore));
    await tester.pump();
    // The menu lies over the bar, where the same words are laid out unseen.
    Finder entry(String text) =>
        find.descendant(of: find.byType(QnMenuList), matching: find.text(text));
    await tester.tap(entry(l10n.monitorLabel));
    await tester.pump();
    expect(find.text('12 / 18'), findsOneWidget);
    await tester.tap(entry(l10n.monitorLabel).first);
    await tester.pump();
    await tester.tap(entry(l10n.actionSettings));
    await tester.pump();
    expect(bar.opened, ['settings']);
  });

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        final (bar, l10n) = await open(tester, size: size, language: language);
        bar.window.engine
          ..addNotice(notice('problem', {'message': 'one'}))
          ..addNotice(
            notice('status', {
              'source': 'geofon + earthscope + a third one',
              'phase': 'error',
              'detail': 'connection refused by the server at example.org',
            }),
          );
        await tester.pump();
        await tester.pump();
        expect(tester.takeException(), isNull);
        bar.gotoTime.open();
        await tester.pump();
        await tester.pump();
        expect(find.byType(TextField), findsOneWidget);
        expect(tester.takeException(), isNull);
        bar.gotoTime.close();
        await tester.pump();
        // Every group that waits in the menu opens there without overflowing.
        for (final entry in [
          l10n.topGoto,
          l10n.monitorLabel,
          'geofon + earthscope + a third one',
        ]) {
          final more = find.bySemanticsLabel(l10n.waveToolbarMore);
          if (more.evaluate().isEmpty) return;
          await tester.tap(more);
          await tester.pump();
          final row = find.descendant(
            of: find.byType(QnMenuList),
            matching: find.text(entry),
          );
          if (row.evaluate().isNotEmpty) {
            await tester.tap(row);
            await tester.pump();
          }
          expect(tester.takeException(), isNull);
          await tester.tapAt(Offset(size.width / 2, size.height - 4));
          await tester.pump();
        }
      });
    }
  }
}
