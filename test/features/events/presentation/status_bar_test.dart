import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/presentation/status_bar.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../support.dart';

void main() {
  late FakeWindow window;
  late ValueNotifier<String?> detail;
  late int logs;

  Map<String, Object?> stats({
    double? now,
    double? latency = 1.24,
    bool synced = true,
  }) => {
    'packets_per_s': 12.34,
    'median_latency_s': latency,
    'now': now ?? at + 0.2,
    'ntp': {
      'server': 'time.example.org',
      'synced': synced,
      'offset_s': synced ? 0.0123 : 0,
    },
    'latency': <Object?>[],
  };

  Future<AppLocalizations> open(
    WidgetTester tester, {
    Size size = const Size(1800, 900),
    AppLanguage language = AppLanguage.en,
    WindowMode mode = WindowMode.live,
  }) async {
    window = FakeWindow(mode: mode);
    detail = ValueNotifier(null);
    addTearDown(detail.dispose);
    logs = 0;
    final l10n = await pumpInWindow(
      tester,
      window,
      size: size,
      language: language,
      Scaffold(
        body: Column(
          children: [
            const Expanded(child: SizedBox()),
            SizedBox(
              height: 24,
              child: StatusBar(onOpenLog: () => logs++, detail: detail),
            ),
          ],
        ),
      ),
    );
    window.engine.addNotice(notice('stats', stats()));
    await tester.pump();
    await tester.pump();
    return l10n;
  }

  testWidgets('shows the link, both clocks and the open event', (tester) async {
    final l10n = await open(tester);
    expect(find.text('—'), findsOneWidget);
    expect(find.text(l10n.statusPackets(n: '12.3')), findsOneWidget);
    expect(find.text(l10n.statusLatency(t: '1.2 s')), findsOneWidget);
    expect(find.text('${l10n.clockLocal} 03:43:20'), findsOneWidget);
    expect(find.text('${l10n.clockUtc} 19:43:20'), findsOneWidget);

    window.engine
      ..addNotice(notice('stats', stats(now: at + 60, latency: null)))
      ..addNotice(
        eventNotice({
          'origin': origin(),
          'magnitudes': [
            magnitude('ML', 4.6, {
              'preferred': true,
              'warnings': [fewStations],
            }),
          ],
        }),
      );
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.statusLatency(t: '—')), findsOneWidget);
    expect(find.text('${l10n.clockUtc} 19:44:20'), findsOneWidget);
    expect(find.textContaining('23.95'), findsOneWidget);
    expect(find.byType(MagnitudeWarning), findsOneWidget);
  });

  testWidgets('one clock is enough in UTC', (tester) async {
    final l10n = await open(tester);
    window.settings.put('general', {'timezone': 'utc'});
    await tester.pump();
    await tester.pump();
    expect(find.textContaining(l10n.clockLocal), findsNothing);
    expect(find.text('${l10n.clockUtc} 19:43:20'), findsOneWidget);
  });

  testWidgets('the clock stands still while the app is hidden', (tester) async {
    final l10n = await open(tester);
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    window.engine.addNotice(notice('stats', stats(now: at + 60)));
    await tester.pump();
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    expect(find.text('${l10n.clockUtc} 19:44:20'), findsOneWidget);
  });

  testWidgets('the crosshair gives its time, row, value and S−P', (
    tester,
  ) async {
    final l10n = await open(tester);
    window.engine.addNotice(eventNotice({'picks': threePicks}));
    window.scope.workspace.setCursor(Cursor(t: at + 6, nslc: 'TW.NACB..BHN'));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('03:43:26.000'), findsOneWidget);
    expect(find.textContaining('NACB BHN'), findsOneWidget);
    expect(
      find.textContaining(l10n.statusSMinusP(s: '4.0', km: '33')),
      findsOneWidget,
    );
    // What the plot reads itself comes first.
    detail.value = '12.5 Hz  −40 dB';
    await tester.pump();
    expect(find.textContaining('12.5 Hz'), findsOneWidget);
    window.scope.workspace.setCursor(null);
    await tester.pump();
    expect(find.textContaining('12.5 Hz'), findsNothing);
  });

  testWidgets('counts every problem, and opens the log', (tester) async {
    final l10n = await open(tester);
    window.scope.workspace.setLogSeen(1);
    window.engine
      ..addNotice(notice('problem', {'message': 'one'}))
      ..addNotice(notice('problem', {'message': 'two'}));
    await tester.pump();
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('2. ${l10n.statusProblemsTip}'));
    expect(logs, 1);
    expect(window.scope.workspace.state.logSeen, 2);
  });

  testWidgets('the desk says what it has loaded', (tester) async {
    final l10n = await open(tester, mode: WindowMode.desk);
    expect(find.text(l10n.historyNoneLoaded), findsOneWidget);
    expect(find.textContaining(l10n.statusPackets(n: '12.3')), findsNothing);
    void history(Map<String, Object?> over) => window.engine.addNotice(
      notice('history', {
        'history': {'channels': <Object?>[], 't0': null, 't1': null, ...over},
      }),
    );
    history({
      'state': 'loading',
      'progress': {
        'stage': 'waveforms',
        'done': 3,
        'total': 12,
        'eta_s': 30,
        'elapsed_s': 10,
      },
    });
    await tester.pump();
    await tester.pump();
    expect(
      find.text(
        '${l10n.historyLoading} · 25% · ${l10n.historyEtaSeconds(s: 30)}',
      ),
      findsOneWidget,
    );
    history({
      'state': 'ready',
      'channels': [
        {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
      ],
      't0': at,
      't1': at + 60,
    });
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.historyLoadedSummary(channels: 1)), findsOneWidget);
    window.engine.addNotice(
      notice('mseed_loaded', {
        'mseed': {
          'files': ['a.mseed', 'b.mseed'],
          'channels': <Object?>[],
          't0': at,
          't1': at + 600,
          'traces': 3,
        },
      }),
    );
    await tester.pump();
    await tester.pump();
    expect(
      find.text(l10n.fileLoadedSummary(files: 2, channels: 0)),
      findsOneWidget,
    );
  });

  testWidgets('a phone keeps one line, and a tap shows the rest', (
    tester,
  ) async {
    final l10n = await open(tester, size: const Size(667, 375));
    final packets = find.text(l10n.statusPackets(n: '12.3'));
    expect(packets, findsNothing);
    await tester.tap(find.text('${l10n.clockLocal} 03:43:20'));
    await tester.pump();
    expect(packets, findsOneWidget);
    expect(
      find.text('${l10n.clockNtp}: ${l10n.settingsNtpSynced(ms: 12)}'),
      findsOneWidget,
    );
    expect(find.textContaining('time.example.org'), findsOneWidget);
  });

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      for (final mode in WindowMode.values) {
        testWidgets('fits $name in ${language.name}, ${mode.name}', (
          tester,
        ) async {
          await open(tester, size: size, language: language, mode: mode);
          window.engine
            ..addNotice(notice('problem', {'message': 'one'}))
            ..addNotice(
              eventNotice({
                'origin': origin(),
                'picks': threePicks,
                'magnitudes': [
                  magnitude('ML', 4.6, {
                    'preferred': true,
                    'warnings': [fewStations],
                  }),
                ],
              }),
            );
          await tester.pump();
          await tester.pump();
          expect(tester.takeException(), isNull);
          window.scope.workspace.setCursor(
            Cursor(t: at + 6, nslc: 'TW.NACB..BHN'),
          );
          await tester.pump();
          expect(tester.takeException(), isNull);
          await tester.tapAt(Offset(size.width - 12, size.height - 12));
          await tester.pump();
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
