import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/pick_bar.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/row_label.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_menus.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/wave_stage.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/wave/filter_text.dart';

import '../../../../core/engine/notices.dart';
import '../../../../support/frames.dart';
import '../../../../support/window_harness.dart';
import '../../support.dart';

/// What the stage called on the way out.
final class _Out {
  final List<String> calls = [];

  late final WaveLinks links = WaveLinks(
    onOpenHelicorder: (nslc) => calls.add('heli $nslc'),
    onOpenChannel: (nslc) => calls.add('channel $nslc'),
    onOpenAnalysis: (nslc, t0, t1) => calls.add('analysis $nslc $t0 $t1'),
    onAnalyzeWindow: (t0, t1) => calls.add('window $t0 $t1'),
  );
}

void main() {
  late _Out out;

  setUp(() => out = _Out());

  /// The stage over 120 s of `waveFrame`, 844 by 390: labels 112 wide, so the
  /// plot is 732 wide, and six rows of some 59 each.
  Future<AppLocalizations> pump(
    WidgetTester tester,
    FakeWindow window, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
    ValueChanged<String?>? onReadout,
  }) async {
    final l10n = await pumpInWindow(
      tester,
      window,
      Material(
        child: WaveStage(links: out.links, onReadout: onReadout),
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

  FakeWindow desk() {
    final window = FakeWindow(mode: WindowMode.desk);
    showWaves(window);
    window.scope.workspace.setWindow(const FixedWindow(0, 120));
    return window;
  }

  /// Where [time] is on the row [index].
  Offset at(double time, int index) =>
      Offset(112 + time / 120 * 732, (index + 0.5) * 59);

  List<Map<Object?, Object?>> commands(FakeWindow window) => [
    for (final (name, args) in window.engine.calls)
      if (name == 'event_command') args['cmd']! as Map<Object?, Object?>,
  ];

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      for (final mode in WindowMode.values) {
        testWidgets('$name ${language.name} ${mode.name} fits', (tester) async {
          final window = FakeWindow(mode: mode);
          showWaves(window);
          await pump(tester, window, size: size, language: language);
          expect(find.byType(RowLabel), findsWidgets);
          window.scope.workspace.setSelectedPick('p1');
          await tester.pump();
          expect(find.byType(PickBar), findsOneWidget);
          window.scope.workspace.setArmed(PickPhase.p);
          await tester.pump();
        });
      }
    }
  }

  testWidgets('no rows, and rows without data yet', (tester) async {
    final window = FakeWindow();
    window.scope.workspace.applyPreset(const []);
    final l10n = await pump(tester, window);
    expect(find.text(l10n.wavesEmpty), findsOneWidget);
    window.scope.workspace.applyPreset(waveRows);
    await tester.pump();
    expect(find.text(l10n.waveWaiting), findsOneWidget);
    window.scope.frames.add(waveFrame());
    await tester.pump();
    expect(find.text(l10n.waveWaiting), findsNothing);
    expect(find.text('NACB'), findsNWidgets(3));
  });

  testWidgets('a filter in force is written on the plot, and nothing else', (
    tester,
  ) async {
    final window = desk();
    final l10n = await pump(tester, window);
    final size = tester.getSize(find.byType(ListView));
    expect(size.height, greaterThan(300));
    expect(find.text(l10n.filterNone), findsNothing);
    const band = WaveFilter.bandpass(lowHz: 1, highHz: 10);
    window.scope.workspace.setFilter(band);
    await tester.pump();
    final text = filterChipText(band, l10n, allowZeroPhase: true);
    expect(find.text(text), findsOneWidget);
    expect(tester.getSize(find.byType(ListView)), size);
    // A spectrum on top writes its filter itself.
    window.scope.frames.add(
      frameOf(waveFrame().rows.reversed.toList(), t0: 0, t1: 120),
    );
    await tester.pump();
    expect(find.text(text), findsNothing);
  });

  testWidgets('a label is built again only when it says something else', (
    tester,
  ) async {
    final window = desk();
    await pump(tester, window);
    final before = tester.widget(find.byType(RowLabel).first);
    window.scope.frames.add(waveFrame());
    await tester.pump();
    expect(tester.widget(find.byType(RowLabel).first), same(before));
    window.scope.workspace.select(waveRows.first);
    await tester.pump();
    expect(tester.widget(find.byType(RowLabel).first), isNot(same(before)));
  });

  testWidgets('a tap on the plot selects that row and leaves the crosshair', (
    tester,
  ) async {
    final window = desk();
    final readouts = <String?>[];
    await pump(tester, window, onReadout: readouts.add);
    final workspace = window.scope.workspace..select(waveRows[3]);
    await tester.tapAt(at(60, 0));
    await tester.pump();
    expect(workspace.state.selection, [waveRows[0]]);
    expect(workspace.state.cursor!.t, closeTo(60, 0.01));
    expect(workspace.state.cursor!.nslc, waveRows[0]);
    expect(workspace.state.selectedPick, isNull);
    // A spectrogram row says what is under the crosshair.
    await tester.tapAt(at(60, 3));
    await tester.pump();
    expect(readouts.last, contains('Hz'));
    expect(readouts.last, contains('dB'));
    // An XY row has no time.
    await tester.tapAt(at(60, 5));
    await tester.pump();
    expect(workspace.state.cursor!.t, isNaN);
    expect(workspace.state.cursor!.nslc, waveRows[5]);
  });

  testWidgets('a tap near a marker selects its pick', (tester) async {
    final window = desk();
    final l10n = await pump(tester, window);
    // 20 px beside the P of NACB at 30 s, on another of its channels.
    await tester.tapAt(at(30, 1) + const Offset(-20, 0));
    await tester.pump();
    expect(window.scope.workspace.state.selectedPick, 'p1');
    expect(window.scope.workspace.state.selection, [waveRows[1]]);
    expect(find.byType(PickBar), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(l10n.pickbarDeselect));
    await tester.pump();
    expect(window.scope.workspace.state.selectedPick, isNull);
    expect(find.byType(PickBar), findsNothing);
  });

  testWidgets('labels toggle, and a double tap opens the helicorder', (
    tester,
  ) async {
    final window = desk();
    await pump(tester, window);
    final workspace = window.scope.workspace..clearSelection();
    await tester.tapAt(const Offset(50, 30));
    await tester.tapAt(const Offset(50, 90));
    await tester.pump(const Duration(milliseconds: 400));
    expect(workspace.state.selection, [waveRows[0], waveRows[1]]);
    await tester.tapAt(const Offset(50, 90));
    expect(workspace.state.selection, [waveRows[0]]);
    await tester.tapAt(const Offset(50, 90));
    expect(out.calls, ['heli ${waveRows[1]}']);
    // Both taps of a double one cancel out.
    expect(workspace.state.selection, [waveRows[0], waveRows[1]]);
  });

  testWidgets('one finger sideways moves the time with it', (tester) async {
    final window = desk();
    await pump(tester, window);
    final workspace = window.scope.workspace;
    final entries = workspace.state.history.length;
    final gesture = await tester.startGesture(at(60, 0));
    await gesture.moveBy(const Offset(12, 0));
    await tester.pump();
    for (var i = 0; i < 5; i++) {
      await gesture.moveBy(const Offset(20, 0));
      await tester.pump();
    }
    await gesture.up();
    await tester.pump();
    final FixedWindow(:t0, :t1) = workspace.state.window as FixedWindow;
    expect(t1 - t0, closeTo(120, 1e-6));
    expect(t0, closeTo(-100 / 732 * 120, 0.01));
    expect(workspace.state.history, hasLength(entries + 1));
    // The crosshair is not a pan's business.
    expect(workspace.state.cursor, isNull);
  });

  testWidgets('one finger up scrolls the rows and not the time', (
    tester,
  ) async {
    final window = FakeWindow(
      mode: WindowMode.desk,
      stored: {
        'display': {'row_height_px': 180},
      },
    );
    showWaves(window);
    window.scope.workspace.setWindow(const FixedWindow(0, 120));
    await pump(tester, window);
    await tester.dragFrom(const Offset(500, 250), const Offset(8, -150));
    await tester.pump();
    final list = tester.state<ScrollableState>(find.byType(Scrollable).first);
    expect(list.position.pixels, greaterThan(100));
    expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
    // The plot is measured where it is scrolled to.
    await tester.tapAt(const Offset(500, 10));
    final row = (list.position.pixels + 10) ~/ 180;
    expect(window.scope.workspace.state.selection, [waveRows[row]]);
  });

  testWidgets('two fingers zoom around the time between them', (tester) async {
    final window = desk();
    await pump(tester, window);
    final a = await tester.startGesture(at(50, 0), pointer: 1);
    final b = await tester.startGesture(at(70, 2), pointer: 2);
    await tester.pump();
    // Twice as far apart, about the same middle.
    final way = at(70, 2) - at(50, 0);
    await a.moveBy(-way / 2);
    await b.moveBy(way / 2);
    await tester.pump();
    var window_ = window.scope.workspace.state.window as FixedWindow;
    expect(window_.t1 - window_.t0, closeTo(60, 0.1));
    expect((window_.t0 + window_.t1) / 2, closeTo(60, 0.2));
    // The finger that stays goes on moving the plot.
    await b.up();
    await a.moveBy(const Offset(73.2, 0));
    await tester.pump();
    window_ = window.scope.workspace.state.window as FixedWindow;
    expect(window_.t0, closeTo(30 - 6, 0.2));
    await a.up();
  });

  testWidgets('a long press and a drag zoom to what they cover', (
    tester,
  ) async {
    final window = desk();
    await pump(tester, window);
    final gesture = await tester.startGesture(at(24, 0));
    await tester.pump(const Duration(milliseconds: 500));
    await gesture.moveTo(at(48, 1));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    final FixedWindow(:t0, :t1) =
        window.scope.workspace.state.window as FixedWindow;
    expect(t0, closeTo(24, 0.05));
    expect(t1, closeTo(48, 0.05));
    window.scope.workspace.back();
    expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
  });

  testWidgets('a held finger reads the time, which stays when it leaves', (
    tester,
  ) async {
    final window = desk();
    await pump(tester, window);
    final gesture = await tester.startGesture(at(60, 0));
    await tester.pump(const Duration(milliseconds: 150));
    expect(find.textContaining(':01:00.0'), findsOneWidget);
    await gesture.moveBy(const Offset(0, 5));
    await gesture.up();
    await tester.pump();
    expect(find.textContaining(':01:00.0'), findsNothing);
    expect(window.scope.workspace.state.cursor!.t, closeTo(60, 0.01));
  });

  group('menus', () {
    testWidgets('close at a touch beside them, which does nothing else', (
      tester,
    ) async {
      final window = desk();
      await pump(tester, window);
      await tester.longPressAt(at(60, 1));
      await tester.pumpAndSettle();
      expect(find.text('NACB BHN'), findsOneWidget);
      final before = window.scope.workspace.state;
      await tester.tapAt(at(100, 0));
      await tester.pumpAndSettle();
      expect(find.text('NACB BHN'), findsNothing);
      expect(window.scope.workspace.state, before);
      await tester.tapAt(at(100, 0));
      await tester.pumpAndSettle();
      expect(window.scope.workspace.state.cursor!.t, closeTo(100, 0.01));
    });

    testWidgets('of a row, with where it leads', (tester) async {
      final window = desk();
      final l10n = await pump(tester, window);
      await tester.longPressAt(at(60, 1));
      await tester.pumpAndSettle();
      expect(find.text('NACB BHN'), findsOneWidget);
      expect(find.text(l10n.wavePlaceP), findsOneWidget);
      expect(find.text(l10n.modeAnalyzeWindowManual), findsNothing);
      await tester.tap(find.text(l10n.wavePlaceP));
      await tester.pumpAndSettle();
      final command = commands(window).single;
      expect(command['type'], 'place_pick');
      expect(command['time'], closeTo(60, 0.01));

      await tester.longPressAt(const Offset(50, 30));
      await tester.pumpAndSettle();
      // From the label there is no time to place a pick at.
      await tester.tap(find.text(l10n.wavePlaceS));
      await tester.pumpAndSettle();
      expect(commands(window), hasLength(1));
      await tester.ensureVisible(find.text(l10n.waveOpenAnalysis));
      await tester.tap(find.text(l10n.waveOpenAnalysis));
      await tester.pumpAndSettle();
      expect(out.calls, ['analysis ${waveRows[0]} 0.0 120.0']);
    });

    testWidgets('of a row on the monitor wall leads to the desk', (
      tester,
    ) async {
      final window = FakeWindow();
      showWaves(window);
      window.scope.workspace.setWindow(const FixedWindow(0, 120));
      final l10n = await pump(tester, window);
      // Also on a marker: its pick is edited on a desk.
      await tester.longPressAt(at(30, 0));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wavePlaceP), findsNothing);
      await tester.tap(find.text(l10n.modeAnalyzeWindowManual));
      await tester.pumpAndSettle();
      expect(out.calls, ['window 0.0 300.0']);
    });

    testWidgets('of a pick', (tester) async {
      final window = desk();
      final l10n = await pump(tester, window);
      await tester.longPressAt(at(30, 0));
      await tester.pumpAndSettle();
      expect(window.scope.workspace.state.selectedPick, 'p1');
      await tester.tap(find.text(l10n.waveWeight));
      await tester.pumpAndSettle();
      await tester.tap(find.text('3').last);
      await tester.pumpAndSettle();
      expect(commands(window).single, {
        'type': 'set_weight',
        'id': 'p1',
        'weight': 3,
      });
    });
  });

  testWidgets('the selected marker goes with the finger', (tester) async {
    final window = desk();
    await pump(tester, window);
    // Not selected: the same drag moves the time.
    await tester.dragFrom(at(30, 0), const Offset(40, 0));
    await tester.pump();
    expect(commands(window), isEmpty);
    expect(
      window.scope.workspace.state.window,
      isNot(const FixedWindow(0, 120)),
    );
    window.scope.workspace
      ..back()
      ..setSelectedPick('p1');
    await tester.pump();
    final gesture = await tester.startGesture(at(30, 0) + const Offset(5, 0));
    await gesture.moveBy(const Offset(61, 0));
    await tester.pump();
    expect(find.byType(RawMagnifier), findsOneWidget);
    expect(find.text('+10.00 s'), findsOneWidget);
    await gesture.up();
    await tester.pump();
    final command = commands(window).single;
    expect(command['type'], 'move_pick');
    expect(command['time'], closeTo(40, 0.01));
    expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
  });

  testWidgets('an armed phase is placed where the finger lets go', (
    tester,
  ) async {
    final window = desk();
    final l10n = await pump(tester, window);
    final workspace = window.scope.workspace..setArmed(PickPhase.s);
    await tester.pump();
    expect(find.text(l10n.armHint(phase: 'S')), findsOneWidget);
    // Not on a row without time.
    await tester.tapAt(at(50, 5));
    await tester.pump();
    expect(commands(window), isEmpty);
    expect(workspace.state.armed, PickPhase.s);
    // Nor beside the plot.
    final away = await tester.startGesture(at(50, 0));
    await away.moveTo(const Offset(40, 30));
    await away.up();
    expect(commands(window), isEmpty);
    final gesture = await tester.startGesture(at(50, 0));
    await tester.pump();
    expect(find.text(l10n.armRelease(phase: 'S')), findsOneWidget);
    await gesture.moveTo(at(54, 0));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    final command = commands(window).single;
    expect(command['type'], 'place_pick');
    expect(command['phase'], 'S');
    expect(command['time'], closeTo(54, 0.01));
    expect(workspace.state.armed, isNull);
  });

  testWidgets('a row goes with the finger after a long press', (tester) async {
    final window = desk();
    await pump(tester, window);
    final gesture = await tester.startGesture(const Offset(50, 30));
    await tester.pump(const Duration(milliseconds: 600));
    await gesture.moveTo(const Offset(50, 150));
    await tester.pump();
    await gesture.up();
    await tester.pump();
    expect(
      [for (final row in window.scope.workspace.state.rows) row.nslc].take(3),
      [waveRows[1], waveRows[2], waveRows[0]],
    );
  });

  testWidgets('two fingers on the labels set the row height once', (
    tester,
  ) async {
    final window = desk();
    await pump(tester, window);
    final a = await tester.startGesture(const Offset(50, 100), pointer: 1);
    final b = await tester.startGesture(const Offset(50, 200), pointer: 2);
    for (var i = 0; i < 4; i++) {
      await b.moveBy(const Offset(0, 25));
      await tester.pump();
    }
    expect(window.scope.config.display.value.rowHeightPx, isNull);
    await a.up();
    await b.up();
    await tester.pump();
    await tester.pump();
    final height = window.scope.config.display.value.rowHeightPx;
    expect(height, inInclusiveRange(114, 120));
    expect(window.scope.workspace.state.window, const FixedWindow(0, 120));
    expect(window.scope.workspace.state.selection, isEmpty);
  });

  testWidgets('a live plot without data says so and stands still', (
    tester,
  ) async {
    final window = FakeWindow();
    window.engine.addNotice(
      notice('status', {'source': 'a', 'phase': 'connected', 'detail': ''}),
    );
    showWaves(window);
    window.scope.workspace.setWindow(const LiveWindow(120));
    final l10n = await pump(tester, window);
    final banner = l10n.waveStaleBanner(age: '');
    expect(find.textContaining(banner.split(':').first), findsNothing);
    window.engine.addNotice(
      notice('status', {'source': 'a', 'phase': 'error', 'detail': 'refused'}),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 5));
    expect(find.textContaining('refused'), findsOneWidget);
    expect(find.textContaining(banner.split(':').first), findsOneWidget);
  });
}
