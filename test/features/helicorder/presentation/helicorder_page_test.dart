import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/helicorder/domain/helicorder.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/heli_header.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/heli_plot.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/helicorder_page.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_db_control.dart';
import 'package:quakeneko_pocket/shared/wave/wave_plot.dart';

import '../../../support/window_harness.dart';
import 'helicorder_harness.dart';

const _tablet = Size(1194, 834);

QnfrFrame? _drawn(WidgetTester tester) =>
    tester.widget<WavePlot>(find.byType(WavePlot)).frame;

/// The middle of the plot's line [line] of [lines], [fx] along it.
Offset _onLine(WidgetTester tester, int line, int lines, double fx) {
  final rect = tester.getRect(find.byType(WavePlot));
  return Offset(
    rect.left + rect.width * fx,
    rect.top + rect.height * (line + 0.5) / lines,
  );
}

void main() {
  test('the header says the amplitude, the period, the zone, the filter', () {
    final en = lookupAppLocalizations(AppLanguage.en.locale);
    expect(
      heliHeader(
        en,
        kind: RowKind.wave,
        half: 1200,
        lineS: 900,
        offsetSeconds: 8 * 3600,
        filter: 'Band-pass 1–10 Hz · O4 · 1-way',
      ),
      [
        'Amplitude ±1.2k counts per line, clipped at ±3.6k',
        '15 min per line',
        'UTC+8',
        'Band-pass 1–10 Hz · O4 · 1-way',
      ],
    );
    expect(
      heliHeader(
        lookupAppLocalizations(AppLanguage.zhTW.locale),
        kind: RowKind.spectrogram,
        half: 1,
        db: (min: -120.4, max: -20),
        lineS: 600,
        offsetSeconds: 0,
        filter: '',
      ),
      ['dB re 1 count²/Hz -120–-20 dB', '每行 10 分鐘', 'UTC'],
    );
    // Before a frame there is no amplitude to say.
    expect(
      heliHeader(
        en,
        kind: RowKind.wave,
        lineS: 300,
        offsetSeconds: 0,
        filter: 'No filter',
      ),
      ['5 min per line', 'UTC', 'No filter'],
    );
  });

  testWidgets('without a channel it asks for one, then takes the first Z', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pumpInWindow(tester, window, const HelicorderPage());
    expect(find.text(l10n.heliWaiting), findsOne);
    expect(find.text(l10n.heliChannelNone), findsOne);
    await settleSpec(tester);
    expect(window.engine.lastArgs('set_helicorder'), isNull);
    giveStations(window);
    await tester.pump();
    await tester.pump();
    await settleSpec(tester);
    expect(find.text('TW.NACB BHZ'), findsWidgets);
    expect(sentSpec(window)['nslc'], {
      'net': 'TW',
      'sta': 'NACB',
      'loc': '',
      'cha': 'BHZ',
    });
  });

  testWidgets('it asks for the desktop defaults at its own size', (
    tester,
  ) async {
    final window = FakeWindow();
    await pumpInWindow(tester, window, const HelicorderPage(channel: nacb));
    await settleSpec(tester);
    final spec = sentSpec(window);
    final width = tester.getSize(find.byType(WavePlot)).width;
    expect(spec..remove('id'), {
      'nslc': {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
      'line_s': 900.0,
      'lines': 48,
      'end': null,
      'px_width': width,
      'display': {
        'utc_offset_secs': 28800,
        'filter': {'kind': 'none'},
        'axis_px_width': width,
      },
      'kind': 'wave',
    });
    // The waves of the page under it did not move.
    expect(window.scope.workspace.isLive, isTrue);
  });

  testWidgets('it lets go of its viewport, and draws no other one', (
    tester,
  ) async {
    final window = FakeWindow();
    await pumpInWindow(tester, window, const HelicorderPage(channel: nacb));
    await settleSpec(tester);
    final first = sentSpec(window)['id'];
    final old = answerSpec(window);
    window.scope.frames.add(old);
    await tester.pump();
    expect(_drawn(tester), same(old));

    // Another channel, chosen from the stations.
    giveStations(window);
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text('TW.NACB BHZ').first);
    await tester.pump();
    await tester.tap(find.text('TW.YULB BHZ'));
    await tester.pump();
    expect(_drawn(tester), isNull);
    expect(window.engine.lastArgs('remove_viewport'), {'id': first});
    // One of the channel before that was still on its way.
    window.scope.frames.add(old);
    await tester.pump();
    expect(_drawn(tester), isNull);
    await settleSpec(tester);
    expect((sentSpec(window)['nslc']! as Map)['sta'], 'YULB');
    final second = sentSpec(window)['id'];
    expect(second, isNot(first));
    window.scope.frames.add(answerSpec(window));
    await tester.pump();
    expect(_drawn(tester), isNotNull);

    await tester.pumpWidget(const SizedBox());
    expect(window.engine.lastArgs('remove_viewport'), {'id': second});
  });

  testWidgets('the choices of the toolbar are sent and kept', (tester) async {
    final window = FakeWindow();
    final l10n = await pumpInWindow(
      tester,
      window,
      const HelicorderPage(channel: nacb),
      size: _tablet,
    );
    await tester.tap(find.text(l10n.heliMinutes(n: 15)));
    await tester.pump();
    await tester.tap(find.text(l10n.heliMinutes(n: 30)));
    await tester.pump();
    await tester.tap(find.text(l10n.heliHours(n: 12)));
    await tester.pump();
    await tester.tap(find.text(l10n.heliHours(n: 24)));
    await tester.pump();
    expect(find.byType(SpectroDbControl), findsNothing);
    await tester.tap(find.text('G'));
    await tester.pump();
    expect(find.byType(SpectroDbControl), findsOne);
    await settleSpec(tester);
    final spec = sentSpec(window);
    expect(spec['line_s'], 1800);
    expect(spec['lines'], 48);
    expect(spec['kind'], 'spectrogram');
    expect(spec['spectro_window_s'], 5);
    // One command for all of it.
    expect(
      window.engine.calls.where((call) => call.$1 == 'set_helicorder'),
      hasLength(1),
    );
    final kept = window.scope.workspace.state.heli;
    expect(
      (kept.lineS, kept.spanH, kept.kind),
      (1800, 24, RowKind.spectrogram),
    );
  });

  testWidgets('a channel has its own window and range', (tester) async {
    final window = FakeWindow(
      stored: {
        'channel_prefs': {
          nacb: {
            'spectro_window_s': 2.0,
            'spectro_db': {'mode': 'manual', 'min': 10, 'max': 40},
          },
        },
      },
    );
    window.scope.workspace.updateHeli(
      (heli) => heli.copyWith(kind: RowKind.spectrogram),
    );
    final l10n = await pumpInWindow(
      tester,
      window,
      const HelicorderPage(channel: nacb),
      size: _tablet,
    );
    await settleSpec(tester);
    expect(sentSpec(window)['spectro_window_s'], 2);
    window.scope.frames.add(answerSpec(window, lines: 8));
    await tester.pump();
    final plot = tester.widget<WavePlot>(find.byType(WavePlot));
    expect((plot.spectroDb.min, plot.spectroDb.max), (10, 40));
    expect(
      find.textContaining(l10n.waveSpectroDbRange(min: 10, max: 40)),
      findsOne,
    );
  });

  testWidgets('it scrolls by quarters and comes back to now', (tester) async {
    final window = FakeWindow();
    final key = GlobalKey<HelicorderPageState>();
    final l10n = await pumpInWindow(
      tester,
      window,
      HelicorderPage(key: key, channel: nacb),
      size: _tablet,
    );
    await settleSpec(tester);
    window.scope.frames.add(answerSpec(window));
    await tester.pump();
    expect(find.text(l10n.heliNow), findsNothing);
    // At now there is nothing later, and a long press says so.
    await tester.longPress(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle();
    expect(find.text(l10n.heliAtNow), findsOne);

    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pump();
    await settleSpec(tester);
    final end = sentSpec(window)['end']! as double;
    expect(end, closeTo(pageEnd + 450 - 12 * 3600 / 4, 60));
    expect(find.text(l10n.heliNow), findsOne);
    key.currentState!.earlier();
    await settleSpec(tester);
    expect(sentSpec(window)['end'], closeTo(end - 12 * 3600 / 4, 60));
    key.currentState!.showNow();
    await tester.pump();
    await settleSpec(tester);
    expect(sentSpec(window)['end'], isNull);
    expect(find.text(l10n.heliNow), findsNothing);
    // A page starts at now, whatever the one before looked at.
    key.currentState!.earlier();
    expect(window.scope.workspace.state.heli.end, isNull);
  });

  testWidgets('a tap marks five minutes, and the mark can be taken further', (
    tester,
  ) async {
    final window = FakeWindow();
    final went = <double>[];
    final analyzed = <(double, double)>[];
    final l10n = await pumpInWindow(
      tester,
      window,
      HelicorderPage(
        channel: nacb,
        onGoTo: went.add,
        onAnalyze: (t0, t1) => analyzed.add((t0, t1)),
      ),
      size: _tablet,
    );
    await settleSpec(tester);
    final frame = answerSpec(window);
    window.scope.frames.add(frame);
    await tester.pump();
    expect(find.text(l10n.heliClickHint), findsOne);

    await tester.tapAt(_onLine(tester, 10, 48, 0.5));
    await tester.pump();
    final time = frame.helicorder!.lines[10] + 450;
    // The mark has the tapped time, and nothing has left the page.
    final analyze = find.textContaining(
      l10n.heliAnalyzeSelection(time: '').split(' ').first,
    );
    expect(analyze, findsOne);
    expect(went, isEmpty);
    expect(analyzed, isEmpty);
    await tester.tap(analyze);
    expect(analyzed.single.$1, closeTo(time - 60, 2));
    expect(analyzed.single.$2, closeTo(time + 240, 2));
    await tester.tap(find.byIcon(Icons.show_chart));
    expect(went.single, closeTo(time, 2));

    // Closing the mark leaves the last time in the footer.
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();
    expect(analyze, findsNothing);
    expect(find.textContaining('UTC+8'), findsWidgets);
    expect(find.text(l10n.heliClickHint), findsNothing);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a second tap goes to the desk at once', (tester) async {
    final window = FakeWindow();
    final analyzed = <(double, double)>[];
    await pumpInWindow(
      tester,
      window,
      HelicorderPage(
        channel: nacb,
        onAnalyze: (t0, t1) => analyzed.add((t0, t1)),
      ),
      size: _tablet,
    );
    await settleSpec(tester);
    window.scope.frames.add(answerSpec(window));
    await tester.pump();
    final at = _onLine(tester, 3, 48, 0.25);
    await tester.tapAt(at);
    await tester.pump(const Duration(milliseconds: 100));
    expect(analyzed, isEmpty);
    await tester.tapAt(at);
    expect(analyzed, hasLength(1));
    await tester.pump(const Duration(seconds: 1));
    // Two taps with time between them are two marks.
    await tester.tapAt(at);
    await tester.pump(const Duration(seconds: 1));
    await tester.tapAt(at);
    await tester.pump(const Duration(seconds: 1));
    expect(analyzed, hasLength(1));
  });

  testWidgets('a slide reads the time and marks nothing by itself', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pumpInWindow(
      tester,
      window,
      HelicorderPage(channel: nacb, onAnalyze: (_, _) {}),
      size: _tablet,
    );
    await settleSpec(tester);
    final frame = answerSpec(window);
    window.scope.frames.add(frame);
    await tester.pump();
    final finger = await tester.startGesture(_onLine(tester, 0, 48, 0.2));
    await finger.moveTo(_onLine(tester, 5, 48, 0.4));
    await finger.moveTo(_onLine(tester, 0, 48, 0.5));
    await tester.pump();
    // The first line starts at 16:15, the day before.
    final stamp = find.text('2026-07-01 16:22:30 UTC+8');
    expect(stamp, findsOne);
    await finger.up();
    await tester.pump();
    expect(stamp, findsOne);
    final analyze = find.text(l10n.heliAnalyzeSelection(time: '16:22:30'));
    expect(analyze, findsNothing);
    // The time it found can be marked as it is.
    await tester.tap(stamp);
    await tester.pump();
    expect(analyze, findsOne);
  });

  testWidgets('a mouse reads the time it stands on, and marks as it presses', (
    tester,
  ) async {
    final window = FakeWindow();
    final analyzed = <(double, double)>[];
    final l10n = await pumpInWindow(
      tester,
      window,
      HelicorderPage(
        channel: nacb,
        onAnalyze: (t0, t1) => analyzed.add((t0, t1)),
      ),
      size: _tablet,
    );
    await settleSpec(tester);
    window.scope.frames.add(answerSpec(window));
    await tester.pump();
    final plot = tester.getRect(find.byType(WavePlot));
    final outside = Offset(plot.center.dx, plot.bottom + 40);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: outside);
    addTearDown(mouse.removePointer);
    final at = _onLine(tester, 0, 48, 0.5);
    await mouse.moveTo(at);
    await tester.pump();
    // The first line starts at 16:15, the day before.
    final stamp = find.text('2026-07-01 16:22:30 UTC+8');
    expect(stamp, findsOne);
    expect(
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
      SystemMouseCursors.precise,
    );
    final analyze = find.text(l10n.heliAnalyzeSelection(time: '16:22:30'));
    expect(analyze, findsNothing);

    await mouse.down(at);
    await tester.pump();
    expect(analyze, findsOne);
    // The time goes with it while the button is down, the mark does not.
    await mouse.moveTo(_onLine(tester, 0, 48, 0.2));
    await tester.pump();
    expect(find.text('2026-07-01 16:18:00 UTC+8'), findsOne);
    expect(analyze, findsOne);
    await mouse.up();
    await mouse.moveTo(outside);
    await tester.pump();
    expect(find.text(l10n.heliClickHint), findsOne);
    expect(analyze, findsOne);
    await tester.pump(const Duration(seconds: 1));

    expect(analyzed, isEmpty);
    for (var i = 0; i < 2; i++) {
      await mouse.down(at);
      await mouse.up();
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(analyzed, hasLength(1));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('without the desk a mark goes to the waves', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final went = <double>[];
    final l10n = await pumpInWindow(
      tester,
      window,
      HelicorderPage(channel: nacb, onGoTo: went.add),
      size: _tablet,
    );
    await settleSpec(tester);
    window.scope.frames.add(answerSpec(window));
    await tester.pump();
    await tester.tapAt(_onLine(tester, 3, 48, 0.25));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(l10n.sourcesShowChannel));
    expect(went, hasLength(1));
  });

  testWidgets('on the desk it ends where the loaded data ends', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    await pumpInWindow(tester, window, const HelicorderPage(channel: nacb));
    window.engine.addNotice(
      const EngineNotice(
        type: 'history',
        data: {
          'history': {
            'state': 'ready',
            't0': 5000.0,
            't1': 9000.0,
            'channels': <Object?>[],
            'traces': 1,
          },
        },
      ),
    );
    await tester.pump();
    await tester.pump();
    await settleSpec(tester);
    expect(sentSpec(window)['end'], 9000);
  });

  testWidgets('a page without data says so, and stopped data its age', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pumpInWindow(
      tester,
      window,
      const HelicorderPage(channel: nacb),
    );
    await settleSpec(tester);
    final empty = find.text(l10n.heliNoData(channel: 'TW.NACB BHZ'));
    window.scope.frames.add(
      answerSpec(window, coverage: CoverageState.loading),
    );
    await tester.pump();
    expect(empty, findsNothing);
    window.scope.frames.add(answerSpec(window, coverage: CoverageState.empty));
    await tester.pump();
    expect(empty, findsOne);
    window.scope.frames.add(answerSpec(window));
    await tester.pump();
    expect(empty, findsNothing);
    expect(find.byType(QnChip), findsNothing);

    // The engine's clock has moved on, and no sample came.
    window.engine.addNotice(
      const EngineNotice(type: 'stats', data: {'now': pageEnd + 900 + 600}),
    );
    await tester.pump(const Duration(seconds: 2));
    final age = l10n.waveStaleBanner(age: l10n.heliMinutes(n: 10));
    expect(find.text(age), findsOne);
  });

  testWidgets('the zone changes for the whole app', (tester) async {
    final window = FakeWindow();
    await pumpInWindow(tester, window, const HelicorderPage(channel: nacb));
    await tester.tap(find.text('UTC+8').last);
    await tester.pump();
    await tester.pump();
    expect(window.settings.section('general')['timezone'], 'utc');
    await settleSpec(tester);
    expect((sentSpec(window)['display']! as Map)['utc_offset_secs'], 0);
  });

  testWidgets('a spectrum fills the page and has no lines', (tester) async {
    final window = FakeWindow();
    window.scope.workspace.updateHeli(
      (heli) => heli.copyWith(kind: RowKind.spectra),
    );
    await pumpInWindow(tester, window, const HelicorderPage(channel: nacb));
    await settleSpec(tester);
    expect(sentSpec(window)['kind'], 'spectra');
    expect(
      tester.getSize(find.byType(WavePlot)).width,
      tester.getSize(find.byType(HeliPlot)).width,
    );
    // Lines that were asked for before are not drawn as a spectrum.
    window.scope.frames.add(answerSpec(window));
    await tester.pump();
    expect(_drawn(tester), isNull);
    expect(tester.takeException(), isNull);
  });

  test('the page keeps the tap it was opened for', () {
    expect(markTime(markOf(pageEnd)), pageEnd);
  });

  for (final (name, size) in testSizes) {
    for (final language in AppLanguage.values) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        final window = FakeWindow();
        await pumpInWindow(
          tester,
          window,
          HelicorderPage(channel: nacb, onGoTo: (_) {}, onAnalyze: (_, _) {}),
          size: size,
          language: language,
        );
        giveStations(window);
        await settleSpec(tester);
        window.scope.frames.add(answerSpec(window));
        await tester.pump();
        expect(tester.takeException(), isNull);
        final page = tester.state<HelicorderPageState>(
          find.byType(HelicorderPage),
        )..earlier();
        await tester.tapAt(_onLine(tester, 20, 48, 0.5));
        await tester.pump();
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(page.mounted, isTrue);
        // What does not fit is one tap away.
        final more = find.byIcon(Icons.more_horiz).hitTestable();
        if (more.evaluate().isNotEmpty) {
          await tester.tap(more);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
        await tester.pump(const Duration(seconds: 1));
      });
    }
  }
}
