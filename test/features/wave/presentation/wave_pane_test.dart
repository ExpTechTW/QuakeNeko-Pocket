import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/presentation/desk_empty.dart';
import 'package:quakeneko_pocket/features/wave/presentation/job_bar.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_menus.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/wave_stage.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/channel_preset_menu.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/row_height_control.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/wave_toolbar.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_pane.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_pane_controller.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/wave_plot.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../support.dart';

const _wide = Size(1700, 834);

final _links = WaveLinks(
  onOpenHelicorder: (_) {},
  onOpenChannel: (_) {},
  onOpenAnalysis: (_, _, _) {},
  onAnalyzeWindow: (_, _) {},
);

/// The event view with a second located event.
Map<String, Object?> _twoEvents([Map<String, Object?> over = const {}]) {
  final one = (eventView()['events']! as List<Object?>).first!;
  return eventView({
    'events': [
      one,
      {...one as Map<String, Object?>, 'id': 'e2', 'number': 2, 'time': 80.0},
    ],
    ...over,
  });
}

void main() {
  Future<AppLocalizations> pump(
    WidgetTester tester,
    FakeWindow window, {
    Size size = _wide,
    AppLanguage language = AppLanguage.en,
    Widget? pane,
  }) async {
    final l10n = await pumpInWindow(
      tester,
      window,
      Material(
        child: pane ?? WavePane(links: _links, onImport: () {}),
      ),
      size: size,
      language: language,
    );
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 2));
    });
    return l10n;
  }

  /// A desk over 120 s of records, with the picks of an event.
  Future<FakeWindow> desk(
    WidgetTester tester, {
    Map<String, Object?>? event,
  }) async {
    final window = FakeWindow(mode: WindowMode.desk);
    window.engine
      ..addNotice(
        notice('history', {
          'history': {
            'state': 'ready',
            't0': 0.0,
            't1': 120.0,
            'traces': 6,
            'channels': <Object>[],
          },
        }),
      )
      ..addNotice(
        notice('stations', {
          'stations': [station('TW', 'NACB'), station('TW', 'SSLB')],
        }),
      );
    await tester.pump();
    showWaves(window);
    if (event != null) {
      window.engine.addNotice(notice('event', {'event': event}));
    }
    window.scope.workspace.setWindow(const FixedWindow(0, 120));
    await tester.pump();
    return window;
  }

  List<Map<Object?, Object?>> commands(FakeWindow window) => [
    for (final (name, args) in window.engine.calls)
      if (name == 'event_command') args['cmd']! as Map<Object?, Object?>,
  ];

  Future<void> tapLabel(WidgetTester tester, Pattern label) async {
    await tester.tap(find.bySemanticsLabel(label).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('$name ${language.name} fits', (tester) async {
        final review = await desk(
          tester,
          event: _twoEvents({
            'pending': 'locating',
            'progress': {'stage': 'locating', 'done': 3, 'total': 8},
          }),
        );
        final l10n = await pump(tester, review, size: size, language: language);
        expect(find.byType(WaveStage), findsOneWidget);
        expect(find.text(l10n.jobCancel), findsOneWidget);
        await tapLabel(tester, l10n.waveToolbarMore);
        expect(find.byType(QnMenuList), findsWidgets);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 1));

        final live = FakeWindow();
        showWaves(live);
        await pump(tester, live, size: size, language: language);
        expect(find.byType(WaveToolbar), findsOneWidget);
      });

      testWidgets('$name ${language.name} fits without records', (
        tester,
      ) async {
        final window = FakeWindow(mode: WindowMode.desk);
        final l10n = await pump(tester, window, size: size, language: language);
        expect(find.text(l10n.modeManualEmptyTitle), findsOneWidget);
        window.engine.addNotice(
          notice('history', {
            'history': {'state': 'error', 'error': 'no route to host ' * 6},
          }),
        );
        await tester.pump();
        await tester.pump();
        expect(find.textContaining('no route to host'), findsOneWidget);
      });

      testWidgets('$name ${language.name} forms fit', (tester) async {
        final window = await desk(tester);
        await pump(
          tester,
          window,
          size: size,
          language: language,
          pane: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(width: 304, child: ChannelPresetEditor()),
                SizedBox(
                  width: 236,
                  child: RowHeightEditor(
                    heights: RowHeights(window.scope.config, drawn: () => 60),
                  ),
                ),
              ],
            ),
          ),
        );
      });
    }
  }

  group('a desk without records', () {
    testWidgets('offers to import, and says how far a fetch is', (
      tester,
    ) async {
      final window = FakeWindow(mode: WindowMode.desk);
      var imports = 0;
      final l10n = await pump(
        tester,
        window,
        pane: WavePane(links: _links, onImport: () => imports++),
      );
      await tester.tap(find.text(l10n.fileImport));
      expect(imports, 1);

      window.engine.addNotice(
        notice('history', {
          'history': {
            'state': 'loading',
            'progress': {
              'stage': 'fetching',
              'done': 3,
              'total': 12,
              'elapsed_s': 2.0,
              'eta_s': 8.0,
            },
          },
        }),
      );
      await tester.pump();
      await tester.pump();
      expect(find.text('3 / 12'), findsOneWidget);
      expect(find.text('25%'), findsOneWidget);
      expect(find.text(l10n.historyEtaSeconds(s: 8)), findsOneWidget);
      expect(find.text(l10n.fileImport), findsNothing);
    });

    testWidgets('shows the waves once there are some', (tester) async {
      final window = FakeWindow(mode: WindowMode.desk);
      await pump(tester, window);
      expect(find.byType(DeskEmpty), findsOneWidget);
      window.engine.addNotice(
        notice('mseed_loaded', {
          'mseed': {
            'files': ['a.mseed'],
            'channels': [
              {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
            ],
            't0': 0.0,
            't1': 120.0,
            'traces': 1,
          },
        }),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byType(DeskEmpty), findsNothing);
      expect(find.byType(WaveStage), findsOneWidget);
    });
  });

  group('the toolbar', () {
    testWidgets('moves, zooms and goes back', (tester) async {
      final window = await desk(tester);
      final l10n = await pump(tester, window);
      TimeWindow shown() => window.scope.workspace.state.window;
      await tapLabel(tester, l10n.waveZoomIn);
      expect(shown().span, 60);
      await tapLabel(tester, l10n.waveBack);
      expect(shown(), const FixedWindow(0, 120));
      await tapLabel(tester, l10n.wavePanBack);
      expect(shown(), const FixedWindow(-24, 96));
      await tapLabel(tester, l10n.fileFitRange);
      expect(shown(), const FixedWindow(0, 120));
    });

    testWidgets('has no later window while the rows follow now', (
      tester,
    ) async {
      final window = FakeWindow();
      showWaves(window);
      final l10n = await pump(tester, window);
      expect(find.text(l10n.wavesLive), findsOneWidget);
      await tapLabel(tester, l10n.wavePanForward);
      expect(window.scope.workspace.isLive, isTrue);
      await tapLabel(tester, l10n.wavePanBack);
      expect(window.scope.workspace.isLive, isFalse);
      await tapLabel(tester, l10n.wavesBackToLive);
      expect(window.scope.workspace.isLive, isTrue);
    });

    testWidgets('draws all rows, or the selected ones, in another way', (
      tester,
    ) async {
      final window = await desk(tester);
      final l10n = await pump(tester, window);
      final workspace = window.scope.workspace;
      Set<RowKind> kinds() => {
        for (final row in workspace.state.rows) row.kind,
      };
      await tapLabel(tester, l10n.waveKindSpectrogram);
      expect(kinds(), {RowKind.spectrogram});
      // Its dB scale is a tool only now.
      expect(find.bySemanticsLabel(RegExp(l10n.waveSpectroDbTip)), isNotNull);

      await tapLabel(tester, l10n.waveViewScopeAll);
      expect(workspace.state.selection, [waveRows.first]);
      await tapLabel(tester, l10n.waveKindWave);
      expect(kinds(), {RowKind.wave, RowKind.spectrogram});
      expect(workspace.state.rows.first.kind, RowKind.wave);
      await tapLabel(tester, l10n.waveViewScopeSelected(n: 1));
      expect(workspace.state.selection, isEmpty);
    });

    testWidgets('arms a phase, unless a job holds the event', (tester) async {
      final window = await desk(tester);
      await pump(tester, window);
      await tapLabel(tester, 'P');
      expect(window.scope.workspace.state.armed, PickPhase.p);
      await tapLabel(tester, 'P');
      expect(window.scope.workspace.state.armed, isNull);

      window.engine.addNotice(
        notice('event', {
          'event': eventView({'pending': 'picking'}),
        }),
      );
      await tester.pump();
      await tester.pump();
      await tapLabel(tester, 'P');
      expect(window.scope.workspace.state.armed, isNull);
    });

    testWidgets('orders the rows and keeps what is selected', (tester) async {
      final window = await desk(tester);
      final l10n = await pump(tester, window);
      final workspace = window.scope.workspace
        ..applyPreset(['TW.SSLB..BHZ', 'TW.NACB..BHE', 'TW.NACB..BHZ'])
        ..select('TW.NACB..BHE');
      await tester.pump();
      await tapLabel(tester, l10n.waveSort);
      await tapLabel(tester, l10n.waveSortStation);
      expect(workspace.state.rows.map((row) => row.nslc), [
        'TW.NACB..BHZ',
        'TW.NACB..BHE',
        'TW.SSLB..BHZ',
      ]);
      expect(workspace.state.selection, ['TW.NACB..BHE']);
    });

    testWidgets('makes the rows taller from the height they have', (
      tester,
    ) async {
      final window = await desk(tester);
      final l10n = await pump(tester, window);
      final display = window.scope.config.display;
      expect(display.value.rowHeightPx, isNull);
      await tapLabel(tester, l10n.waveRowHeightIncrease);
      final px = display.value.rowHeightPx!;
      expect(px % 16, 0);
      expect(px, greaterThan(100), reason: 'six rows share some 700 px');
      await tapLabel(tester, l10n.waveRowHeightDecrease);
      expect(display.value.rowHeightPx, px - 16);
    });

    testWidgets('shows another set of channels', (tester) async {
      final window = await desk(tester);
      final l10n = await pump(
        tester,
        window,
        pane: const Align(
          alignment: Alignment.topLeft,
          child: ChannelPresetMenu(),
        ),
      );
      List<String> shown() => [
        for (final row in window.scope.workspace.state.rows) row.nslc,
      ];
      await tapLabel(tester, l10n.waveChannelsShown(n: waveRows.length));
      await tapLabel(tester, '${l10n.wavePresetOptZ} (2)');
      expect(shown(), ['TW.NACB..BHZ', 'TW.SSLB..BHZ']);
      await tapLabel(tester, l10n.wavePresetClearShort);
      expect(shown(), isEmpty);
      await tapLabel(tester, l10n.waveAllChannels);
      expect(shown(), ['TW.NACB..BHZ', 'TW.SSLB..BHZ']);
    });

    testWidgets('keeps what does not fit in its menu', (tester) async {
      final window = await desk(tester);
      final l10n = await pump(tester, window, size: const Size(844, 390));
      await tapLabel(tester, l10n.waveToolbarMore);
      await tester.scrollUntilVisible(
        find.text(l10n.waveToolbarChannels),
        60,
        scrollable: find
            .ancestor(
              of: find.byType(QnMenuList),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(find.text(l10n.waveToolbarChannels));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
      expect(find.byType(ChannelPresetEditor), findsOneWidget);
    });
  });

  group('the job bar', () {
    testWidgets('follows the job, and stops it', (tester) async {
      final window = await desk(tester);
      var now = Duration.zero;
      final l10n = await pump(
        tester,
        window,
        pane: Column(children: [JobBar(clock: () => now)]),
      );
      expect(find.text(l10n.jobCancel), findsNothing);
      window.engine.addNotice(
        notice('event', {
          'event': eventView({
            'pending': 'picking',
            'progress': {'stage': 'picking', 'done': 2, 'total': 8},
          }),
        }),
      );
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('25%'), findsOneWidget);
      await tester.tap(find.text(l10n.jobCancel));
      expect(commands(window).last, {'type': 'cancel_job'});

      now = const Duration(seconds: 1);
      window.engine.addNotice(
        notice('event', {
          'event': eventView({
            'message': {'key': 'event.busy', 'args': <String, Object?>{}},
          }),
        }),
      );
      await tester.pump();
      await tester.pump();
      expect(find.text(l10n.eventBusy), findsOneWidget);
      now = const Duration(seconds: 5);
      await tester.pump(const Duration(seconds: 5));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text(l10n.eventBusy), findsNothing);
      expect(tester.getSize(find.byType(JobBar)).height, 0);
    });
  });

  group('the events of the desk', () {
    testWidgets('one press goes to the other event', (tester) async {
      final window = await desk(tester, event: _twoEvents());
      final l10n = await pump(tester, window);
      expect(find.text(l10n.eventsMultiCount(n: 2)), findsOneWidget);
      await tester.tap(find.textContaining('#2'));
      await tester.pump();
      expect(commands(window).last, {'type': 'select_event', 'id': 'e2'});
      // 150 s do not fit in the two minutes there are.
      expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
    });

    testWidgets('one event is no choice', (tester) async {
      final window = await desk(tester);
      final l10n = await pump(tester, window);
      expect(find.text(l10n.eventsMultiCount(n: 1)), findsNothing);
    });
  });

  group('the keys', () {
    testWidgets('act on the selected pick, in the desk alone', (tester) async {
      final window = await desk(tester);
      final keys = WavePaneController(window.scope);
      await pump(
        tester,
        window,
        pane: WavePane(links: _links, onImport: () {}, controller: keys),
      );
      expect(keys.nudgePick(0.05), isFalse, reason: 'none is selected');
      window.scope.workspace.setSelectedPick('p1');
      expect(keys.nudgePick(0.05), isTrue);
      expect(commands(window).last, {
        'type': 'move_pick',
        'id': 'p1',
        'time': 30.05,
      });
      expect(keys.setWeight(2), isTrue);
      expect(keys.setPolarity(Polarity.down), isTrue);
      expect(keys.deletePick(), isTrue);
      expect(commands(window).last, {'type': 'delete_pick', 'id': 'p1'});

      final monitor = WavePaneController(FakeWindow().scope);
      expect(monitor.deletePick(), isFalse);
      expect(monitor.placePick(PickPhase.p), isFalse);
    });

    testWidgets('act on the pick a mouse points at before the selected one', (
      tester,
    ) async {
      final window = await desk(tester);
      final keys = WavePaneController(window.scope);
      await pump(
        tester,
        window,
        pane: WavePane(links: _links, onImport: () {}, controller: keys),
      );
      final plot = tester.getRect(find.byType(WavePlot));
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: plot.center);
      addTearDown(mouse.removePointer);
      expect(keys.deletePick(), isFalse);
      // The pick is at 30 s of 120.
      await mouse.moveTo(plot.topLeft + Offset(plot.width / 4, 20));
      await tester.pump();
      expect(keys.deletePick(), isTrue);
      expect(commands(window).last, {'type': 'delete_pick', 'id': 'p1'});
    });

    testWidgets('place at the crosshair, on a row with a time axis', (
      tester,
    ) async {
      final window = await desk(tester);
      final keys = WavePaneController(window.scope);
      await pump(tester, window);
      expect(keys.placePick(PickPhase.s), isFalse);
      window.scope.workspace.setCursor(Cursor(t: 50, nslc: waveRows[4]));
      expect(keys.placePick(PickPhase.s), isFalse, reason: 'a spectrum');
      window.scope.workspace.setCursor(Cursor(t: 50, nslc: waveRows[0]));
      expect(keys.placePick(PickPhase.s), isTrue);
      expect(commands(window).last['type'], 'place_pick');
    });

    testWidgets('undo the touch in progress', (tester) async {
      final window = await desk(tester);
      final keys = WavePaneController(window.scope);
      await pump(
        tester,
        window,
        pane: WavePane(links: _links, onImport: () {}, controller: keys),
      );
      expect(keys.cancelTouch(), isFalse);
      final finger = await tester.startGesture(const Offset(600, 300));
      await finger.moveBy(const Offset(-40, 0));
      await finger.moveBy(const Offset(-40, 0));
      await tester.pump();
      expect(
        window.scope.workspace.state.window,
        isNot(const FixedWindow(0, 120)),
      );
      expect(keys.cancelTouch(), isTrue);
      expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
      await finger.up();
      expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
    });
  });

  testWidgets('the alerts stand over the live waves alone', (tester) async {
    const banner = Text('alert');
    final live = FakeWindow();
    await pump(
      tester,
      live,
      pane: WavePane(links: _links, onImport: () {}, banner: banner),
    );
    expect(find.text('alert'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    final review = await desk(tester);
    await pump(
      tester,
      review,
      pane: WavePane(links: _links, onImport: () {}, banner: banner),
    );
    expect(find.text('alert'), findsNothing);
  });
}
