import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_channel_panel.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_plot_panel.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_status_chip.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../fake_engine_client.dart';
import '../fake_wave_feed.dart';

void main() {
  const locale = Locale('zh', 'TW');

  testWidgets('an empty plot says it is connecting and is not live', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    await _show(tester, harness.controller);
    final l10n = await AppLocalizations.delegate.load(locale);

    expect(find.text(l10n.wavePhaseConnecting), findsWidgets);
    expect(find.text(l10n.waveLive), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a connected frame shows the live badge', (tester) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    await _show(tester, harness.controller);
    await harness.fresh(tester);
    final l10n = await AppLocalizations.delegate.load(locale);

    expect(find.text(l10n.waveLive), findsOneWidget);
    expect(find.text(l10n.wavePhaseConnecting), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a stale frame drops the live badge and shows the banner', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    await _show(tester, harness.controller);
    await harness.fresh(tester);
    harness.clock.elapsed = const Duration(seconds: 4);
    await tester.pump(const Duration(seconds: 1));
    final l10n = await AppLocalizations.delegate.load(locale);

    expect(
      find.text(l10n.waveStaleBanner(l10n.waveSeconds('4'))),
      findsOneWidget,
    );
    expect(find.text(l10n.waveLive), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a drag leaves live mode and the button returns', (tester) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    await _show(tester, harness.controller);
    await harness.fresh(tester);
    final l10n = await AppLocalizations.delegate.load(locale);

    await tester.drag(find.byType(WavePlotPanel), const Offset(180, 0));
    await tester.pump();

    expect(harness.controller.live, isFalse);
    expect(find.text(l10n.waveGoLive), findsOneWidget);
    expect(find.text(l10n.waveLive), findsNothing);

    await tester.tap(find.text(l10n.waveGoLive));
    await tester.pump();

    expect(harness.controller.live, isTrue);
    expect(find.text(l10n.waveGoLive), findsNothing);
    expect(find.text(l10n.waveLive), findsOneWidget);
    // The double-tap recognizer keeps a short timer after the drag.
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
  });

  testWidgets('the filter menu calls setFilter', (tester) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    await _show(tester, harness.controller);
    final l10n = await AppLocalizations.delegate.load(locale);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(l10n.waveFilterHighpass(1)));
    await tester.pump();

    expect(harness.controller.filter, const HighpassFilter(1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('hiding a channel unsubscribes and the last box stays', (
    tester,
  ) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    await _show(tester, harness.controller);
    final kept = defaultChannels.last;

    await tester.tap(find.text(defaultChannels.first.sta));
    await tester.pump();

    expect(harness.engine.unsubscribed, [defaultChannels.first.code]);

    for (final nslc in defaultChannels.skip(1)) {
      if (nslc == kept) continue;
      await tester.scrollUntilVisible(
        find.text(nslc.sta),
        80,
        scrollable: find.byType(Scrollable),
      );
      await tester.tap(find.text(nslc.sta));
      await tester.pump();
    }

    await tester.scrollUntilVisible(
      find.text(kept.sta),
      80,
      scrollable: find.byType(Scrollable),
    );
    final tile = find.ancestor(
      of: find.text(kept.sta),
      matching: find.byType(ListTile),
    );
    final box = tester.widget<Checkbox>(
      find.descendant(of: tile, matching: find.byType(Checkbox)),
    );
    expect(box.value, isTrue);
    expect(box.onChanged, isNull);
    expect(harness.controller.visible, {kept});
    expect(tester.takeException(), isNull);
  });

  testWidgets('an error phase is named in the status chip', (tester) async {
    final harness = _Harness();
    addTearDown(harness.dispose);
    await _show(tester, harness.controller);
    harness.engine.addNotice(
      const EngineNotice(
        type: 'status',
        data: {'phase': 'error', 'detail': 'socket lost'},
      ),
    );
    await tester.pump();
    final l10n = await AppLocalizations.delegate.load(locale);

    expect(find.text(l10n.wavePhaseError), findsWidgets);
    expect(find.text('socket lost'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

final class _Harness {
  _Harness() : engine = FakeEngineClient(), clock = _ManualClock() {
    final repo = WaveRepository(engine);
    controller = WaveController(
      FakeWaveFeed(repo),
      EngineTimeSource(),
      stopwatch: () => clock,
    );
  }

  final FakeEngineClient engine;
  final _ManualClock clock;
  late final WaveController controller;

  void dispose() => controller.dispose();

  Future<void> fresh(WidgetTester tester) async {
    engine.addNotice(
      const EngineNotice(
        type: 'status',
        data: {'phase': 'connected', 'detail': ''},
      ),
    );
    engine.addFrame(_frameBytes());
    await tester.pump();
  }
}

final class _ManualClock extends Stopwatch {
  Duration _elapsed = Duration.zero;

  @override
  Duration get elapsed => _elapsed;

  set elapsed(Duration value) => _elapsed = value;

  @override
  void start() {
    _elapsed = Duration.zero;
    super.start();
  }
}

Uint8List _frameBytes() {
  return Uint8List.fromList(
    File('test/fixtures/qnfr/columns_basic.qnfr').readAsBytesSync(),
  );
}

Future<void> _show(WidgetTester tester, WaveController controller) {
  tester.view.physicalSize = const Size(844, 390);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  return tester.pumpWidget(
    ChangeNotifierProvider<WaveController>.value(
      value: controller,
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: Locale('zh', 'TW'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Column(
            children: [
              SizedBox(height: 48, child: WaveStatusChip()),
              SizedBox(height: 220, child: WaveChannelPanel()),
              Expanded(child: WavePlotPanel()),
            ],
          ),
        ),
      ),
    ),
  );
}
