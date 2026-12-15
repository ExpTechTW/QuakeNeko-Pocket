import 'dart:io';

import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr_decoder.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_layers.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_painter.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_style.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_view.dart';

void main() {
  late QnfrFrame columns;

  setUpAll(() {
    columns = decodeQnfr(
      File('test/fixtures/qnfr/columns_basic.qnfr').readAsBytesSync(),
    );
  });

  test('trace colour follows brightness', () {
    final darkTheme = ThemeData(brightness: Brightness.dark);
    final lightTheme = ThemeData(brightness: Brightness.light);
    final dark = WaveStackStyle.fromTheme(darkTheme);
    final light = WaveStackStyle.fromTheme(lightTheme);
    expect(dark.trace, const Color(0xFFCFE2F3));
    expect(light.trace, const Color(0xFF1B2A38));
    expect(dark.background, darkTheme.colorScheme.surface);
    expect(light.background, lightTheme.colorScheme.surface);
    expect(dark.coverageFailed, const Color.fromRGBO(191, 56, 46, 0.22));
    expect(light.coverageEmpty, const Color.fromRGBO(115, 115, 122, 0.16));
    expect(light.labelBackground, const Color.fromRGBO(255, 255, 255, 0.75));
    expect(dark.labelBackground, const Color.fromRGBO(0, 0, 0, 0.6));
    expect(dark, WaveStackStyle.fromTheme(darkTheme));
    expect(dark, isNot(light));
  });

  test('shouldRepaint follows the inputs', () {
    final style = WaveStackStyle.fromTheme(
      ThemeData(brightness: Brightness.dark),
    );
    final otherStyle = WaveStackStyle.fromTheme(
      ThemeData(brightness: Brightness.light),
    );
    final cache = WaveTickLabelCache();
    final elapsed = ValueNotifier<double>(0);
    final layers = WaveStackLayers.build(
      frame: columns,
      width: 200,
      height: 120,
      dpr: 2,
      style: style,
      spanS: columns.t1 - columns.t0,
      textScaler: TextScaler.noScaling,
      live: true,
      fixedT1: null,
      tickLabels: cache,
    );
    final rebuilt = WaveStackLayers.build(
      frame: null,
      width: 200,
      height: 120,
      dpr: 2,
      style: style,
      spanS: columns.t1 - columns.t0,
      textScaler: TextScaler.noScaling,
      live: false,
      fixedT1: columns.t1,
      tickLabels: cache,
    );
    addTearDown(() {
      layers.dispose();
      rebuilt.dispose();
      cache.clear();
      elapsed.dispose();
    });
    final painted = WaveStackPainter(
      layers: layers,
      style: style,
      elapsed: elapsed,
      tickLabels: cache,
    );
    expect(
      painted.shouldRepaint(
        WaveStackPainter(
          layers: layers,
          style: WaveStackStyle.fromTheme(
            ThemeData(brightness: Brightness.dark),
          ),
          elapsed: elapsed,
          tickLabels: cache,
        ),
      ),
      isFalse,
    );
    expect(
      painted.shouldRepaint(
        WaveStackPainter(
          layers: rebuilt,
          style: style,
          elapsed: elapsed,
          tickLabels: cache,
        ),
      ),
      isTrue,
    );
    expect(
      painted.shouldRepaint(
        WaveStackPainter(
          layers: layers,
          style: otherStyle,
          elapsed: elapsed,
          tickLabels: cache,
        ),
      ),
      isTrue,
    );
  });

  const sizes = <Size>[Size(844, 300), Size(1366, 600), Size(600, 900)];

  for (final size in sizes) {
    for (final live in [false, true]) {
      testWidgets('${size.width.toInt()}x${size.height.toInt()} '
          '${live ? 'live' : 'fixed'} pumps', (tester) async {
        await _show(tester, size: size, frame: columns, live: live);
        expect(tester.takeException(), isNull);
        if (live) {
          await tester.pump(const Duration(milliseconds: 32));
          expect(tester.takeException(), isNull);
        }
      });
    }
  }

  testWidgets('null frame pumps', (tester) async {
    await _show(tester, size: const Size(844, 300), frame: null, live: true);
    await tester.pump(const Duration(milliseconds: 32));
    expect(tester.takeException(), isNull);
  });

  testWidgets('live right edge advances after 500 ms', (tester) async {
    await _show(tester, size: const Size(844, 300), frame: columns, live: true);
    final before = _painter(tester).window.right;
    expect(before, columns.now);
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
    expect(_painter(tester).window.right, closeTo(before + 0.5, 1e-6));
  });

  testWidgets('fixed window does not extrapolate', (tester) async {
    await _show(
      tester,
      size: const Size(844, 300),
      frame: columns,
      live: false,
    );
    final before = _painter(tester).window.right;
    expect(before, columns.t1);
    await tester.pump(const Duration(milliseconds: 500));
    expect(_painter(tester).window.right, before);
    expect(SchedulerBinding.instance.transientCallbackCount, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('removing the view leaves no ticker', (tester) async {
    await _show(tester, size: const Size(844, 300), frame: columns, live: true);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpWidget(const SizedBox.shrink());
    expect(SchedulerBinding.instance.transientCallbackCount, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('onSize fires after the width settles', (tester) async {
    final reported = <WaveCanvasSize>[];
    await _show(
      tester,
      size: const Size(844, 300),
      frame: columns,
      live: false,
      dpr: 2,
      onSize: reported.add,
    );
    expect(reported, isEmpty);
    await tester.pump(const Duration(milliseconds: 79));
    expect(reported, isEmpty);
    await tester.pump(const Duration(milliseconds: 1));
    expect(reported, hasLength(1));
    expect(reported.single.axisPxWidth, 844);
    expect(reported.single.pxWidth, 1688);

    tester.view.physicalSize = const Size(1366 * 2, 600 * 2);
    await tester.pump();
    expect(reported, hasLength(1));
    await tester.pump(const Duration(milliseconds: 80));
    expect(tester.takeException(), isNull);
    expect(reported, hasLength(2));
    expect(reported.last.axisPxWidth, 1366);
    expect(reported.last.pxWidth, 2732);
  });

  testWidgets('live vsync keeps the same layers', (tester) async {
    await _show(tester, size: const Size(844, 300), frame: columns, live: true);
    final state = _state(tester);
    final layers = state.debugLayers;
    final painter = state.debugPainter;
    final built = state.debugLayerBuilds;
    expect(layers, isNotNull);
    expect(painter, isNotNull);
    var elapsed = state.debugElapsed.value;
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      expect(state.debugLayers, same(layers));
      expect(state.debugPainter, same(painter));
      expect(state.debugLayerBuilds, built);
      expect(state.debugElapsed.value, greaterThan(elapsed));
      elapsed = state.debugElapsed.value;
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('a new frame rebuilds layers', (tester) async {
    await _show(tester, size: const Size(844, 300), frame: columns, live: true);
    final state = _state(tester);
    final first = state.debugLayers;
    final built = state.debugLayerBuilds;
    await tester.pump(const Duration(milliseconds: 16));
    final next = decodeQnfr(
      File('test/fixtures/qnfr/columns_basic.qnfr').readAsBytesSync(),
    );
    await _show(tester, size: const Size(844, 300), frame: next, live: true);
    final after = _state(tester);
    expect(identical(after.debugLayers, first), isFalse);
    if (identical(state, after)) {
      expect(after.debugLayerBuilds, greaterThan(built));
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('a new size rebuilds layers', (tester) async {
    await _show(tester, size: const Size(844, 300), frame: columns, live: true);
    final state = _state(tester);
    final first = state.debugLayers;
    final built = state.debugLayerBuilds;
    tester.view.physicalSize = const Size(900, 320);
    await tester.pump();
    final after = _state(tester);
    expect(identical(after.debugLayers, first), isFalse);
    expect(after.debugLayerBuilds, greaterThan(built));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a muted ticker does not move the right edge', (tester) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(844, 300);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: TickerMode(
          enabled: false,
          child: WaveStackView(
            frame: columns,
            live: true,
            spanS: columns.t1 - columns.t0,
            fixedT1: columns.t1,
          ),
        ),
      ),
    );
    final before = _painter(tester).window.right;
    await tester.pump(const Duration(milliseconds: 500));
    expect(_painter(tester).window.right, before);
    expect(tester.takeException(), isNull);
  });
}

Future<void> _show(
  WidgetTester tester, {
  required Size size,
  required QnfrFrame? frame,
  required bool live,
  double dpr = 1,
  ValueChanged<WaveCanvasSize>? onSize,
}) {
  tester.view.devicePixelRatio = dpr;
  tester.view.physicalSize = Size(size.width * dpr, size.height * dpr);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  final span = frame == null ? 100.0 : frame.t1 - frame.t0;
  final fixedT1 = frame?.t1 ?? 1000.0;
  return tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WaveStackView(
        frame: frame,
        live: live,
        spanS: span,
        fixedT1: fixedT1,
        onSize: onSize,
      ),
    ),
  );
}

WaveStackViewState _state(WidgetTester tester) {
  return tester.state<WaveStackViewState>(find.byType(WaveStackView));
}

WaveStackPainter _painter(WidgetTester tester) {
  final painters = tester
      .widgetList<CustomPaint>(find.byType(CustomPaint))
      .map((widget) => widget.painter)
      .whereType<WaveStackPainter>();
  expect(painters, hasLength(1));
  return painters.single;
}
