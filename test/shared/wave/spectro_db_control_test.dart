import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_db_control.dart';

import '../../support/frames.dart';
import '../../support/spectro_frames.dart';
import '../../support/window_harness.dart';

const _nacb = 'TW.NACB..BHZ';
const _yulb = 'TW.YULB..BHZ';

Widget _page(Widget child) => Scaffold(
  body: Align(alignment: Alignment.topLeft, child: child),
);

/// A window that shows NACB as a spectrogram, with a range from the engine.
FakeWindow _window({Map<String, Map<String, Object?>> stored = const {}}) {
  final window = FakeWindow(stored: stored);
  window.scope.workspace.update(
    (state) => state.copyWith(
      rows: const [WaveRow(_nacb, RowKind.spectrogram), WaveRow(_yulb)],
    ),
  );
  window.scope.frames.add(
    frameOf([spectroRow(_nacb, dbMin: -12.5, dbMax: 88.2)]),
  );
  return window;
}

Finder _field(int index) => find.byType(TextField).at(index);

String _text(WidgetTester tester, int index) =>
    tester.widget<TextField>(_field(index)).controller!.text;

void main() {
  testWidgets('the button says what is set', (tester) async {
    final window = _window();
    final l10n = await pumpInWindow(
      tester,
      window,
      _page(const SpectroDbControl()),
    );
    expect(find.text('${l10n.waveSpectroDbButtonAuto} · 5s'), findsOne);
    window.settings.put('display', {
      'spectro_db': {'mode': 'manual', 'min': -20, 'max': 60},
      'spectro_window_s': 2,
    });
    await tester.pump();
    await tester.pump();
    expect(find.text('-20–60 dB · 2s'), findsOne);
    window.settings.put('channel_prefs', {
      _nacb: {'spectro_window_s': 1.0},
      'TW.SSLB..BHZ': {
        'spectro_db': {'mode': 'manual', 'min': 0, 'max': 10},
      },
    });
    await tester.pump();
    await tester.pump();
    expect(find.text('-20–60 dB · 2s (2)'), findsOne);
  });

  testWidgets('a manual range starts from the one on screen', (tester) async {
    final window = _window();
    final l10n = await pumpInWindow(
      tester,
      window,
      _page(const SizedBox(width: 340, child: SpectroDbEditor())),
      size: const Size(1194, 834),
    );
    expect(find.text('-13 dB'), findsOne);
    expect(find.text('89 dB'), findsOne);
    await tester.tap(find.text(l10n.waveSpectroDbManual));
    await tester.pump();
    await tester.pump();
    expect(window.settings.section('display')['spectro_db'], {
      'mode': 'manual',
      'min': -13.0,
      'max': 89.0,
    });
    // Back to automatic keeps the bounds for the next time.
    await tester.tap(find.text(l10n.waveSpectroDbAuto));
    await tester.pump();
    await tester.pump();
    expect(window.settings.section('display')['spectro_db'], {
      'mode': 'auto',
      'min': -13.0,
      'max': 89.0,
    });
  });

  testWidgets('a typed bound applies at once, and pushes the other', (
    tester,
  ) async {
    final window = _window();
    await pumpInWindow(
      tester,
      window,
      _page(const SizedBox(width: 340, child: SpectroDbEditor())),
      size: const Size(1194, 834),
    );
    // The window's length, the lower bound, the upper bound.
    expect([for (var i = 0; i < 3; i++) _text(tester, i)], ['5', '-13', '89']);
    await tester.enterText(_field(1), '-');
    await tester.pump();
    expect(window.settings.section('display')['spectro_db'], isNot(isNull));
    expect(window.scope.config.view.display.spectroDb.mode, SpectroDbMode.auto);
    await tester.enterText(_field(1), '95');
    await tester.pump();
    await tester.pump();
    expect(
      window.scope.config.view.display.spectroDb,
      const SpectroDbRange(mode: SpectroDbMode.manual, min: 95, max: 96),
    );
    expect(_text(tester, 1), '95');
    expect(_text(tester, 2), '96');
    // Text that is no number is dropped when the field is left.
    await tester.enterText(_field(1), 'x');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(_text(tester, 1), '95');
  });

  testWidgets('a slider makes the range manual', (tester) async {
    final window = _window();
    await pumpInWindow(
      tester,
      window,
      _page(const SizedBox(width: 340, child: SpectroDbEditor())),
      size: const Size(1194, 834),
    );
    final slider = find.byType(Slider).last;
    await tester.tapAt(tester.getTopRight(slider) + const Offset(-1, 18));
    await tester.pump();
    await tester.pump();
    final range = window.scope.config.view.display.spectroDb;
    expect(range.mode, SpectroDbMode.manual);
    expect((range.min, range.max), (-13, 180));
  });

  testWidgets('the window has presets and any length between', (tester) async {
    final window = _window();
    await pumpInWindow(
      tester,
      window,
      _page(const SizedBox(width: 340, child: SpectroDbEditor())),
      size: const Size(1194, 834),
    );
    double windowS() => window.scope.config.view.display.spectroWindowS;
    await tester.tap(find.text('0.5s'));
    await tester.pump();
    await tester.pump();
    expect(windowS(), 0.5);
    expect(_text(tester, 0), '0.5');
    await tester.enterText(_field(0), '3,25');
    await tester.pump();
    await tester.pump();
    expect(windowS(), 3.25);
    // Too long while typing: nothing. Leaving takes the longest there is.
    await tester.enterText(_field(0), '100');
    await tester.pump();
    expect(windowS(), 3.25);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.pump();
    expect(windowS(), 64);
  });

  testWidgets('a channel can have its own', (tester) async {
    final window = _window(
      stored: {
        'channel_prefs': {
          'TW.SSLB..BHZ': {'spectro_window_s': 1.0},
        },
      },
    );
    final l10n = await pumpInWindow(
      tester,
      window,
      _page(const SizedBox(width: 340, child: SpectroDbEditor())),
      size: const Size(1194, 1000),
    );
    expect(find.text(l10n.waveSpectroDbCustomCount(n: 1)), findsOne);
    await tester.tap(find.text('${l10n.waveSpectroDbSolo} (1)'));
    await tester.pump();
    // The spectrogram on screen, then the one with settings that is not. A
    // row that is a waveform is neither.
    expect(find.text('NACB BHZ'), findsOne);
    expect(find.text('SSLB BHZ'), findsNWidgets(2));
    expect(find.text('YULB BHZ'), findsNothing);
    expect(find.text(l10n.waveSpectroDbOffscreen), findsOne);

    Object? sent() => window.engine.lastArgs('config_command')?['cmd'];
    await tester.tap(find.text('NACB BHZ'));
    await tester.pump();
    expect(find.text('500 pts · Δf 0.20 Hz'), findsOne);
    await tester.tap(find.text(l10n.waveSpectroDbSoloManual));
    await tester.pump();
    expect(sent(), {
      'type': 'channel_prefs_set',
      'nslc': _nacb,
      'spectro_db': {'mode': 'manual', 'min': -13.0, 'max': 89.0},
    });
    await tester.tap(find.text('10s'));
    await tester.pump();
    expect(sent(), {
      'type': 'channel_prefs_set',
      'nslc': _nacb,
      'spectro_window_s': 10.0,
    });
    await tester.tap(find.text(l10n.waveSpectroDbResetChannels));
    await tester.pump();
    expect(sent(), {
      'type': 'channel_prefs_set',
      'nslc': 'TW.SSLB..BHZ',
      'spectro_db': null,
      'spectro_window_s': null,
    });
  });

  testWidgets('a helicorder has one channel, and its lines give the range', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pumpInWindow(
      tester,
      window,
      _page(const SizedBox(width: 340, child: SpectroDbEditor(channel: _yulb))),
      size: const Size(1194, 1000),
    );
    await tester.tap(find.text(l10n.waveSpectroDbSolo));
    await tester.pump();
    expect(find.text('YULB BHZ'), findsNWidgets(2));
    expect(find.text(l10n.waveSpectroDbSoloEmpty), findsNothing);
  });

  testWidgets('it is a page of the overflow menu', (tester) async {
    final l10n = await pumpInWindow(
      tester,
      _window(),
      _page(
        QnMenuButton(
          label: 'More',
          entries: (context) => [spectroDbSubmenu(context)],
        ),
      ),
      size: const Size(1194, 834),
    );
    await tester.tap(find.text('More'));
    await tester.pump();
    await tester.tap(find.text(l10n.waveSpectroDb));
    await tester.pump();
    expect(find.byType(SpectroDbEditor), findsOne);
  });

  for (final (name, size) in testSizes) {
    for (final language in AppLanguage.values) {
      for (final density in Density.values) {
        testWidgets('fits $name in ${language.name}, ${density.name}', (
          tester,
        ) async {
          final window = _window(
            stored: {
              'channel_prefs': {
                _nacb: {
                  'spectro_window_s': 0.25,
                  'spectro_db': {'mode': 'manual', 'min': -240, 'max': -139},
                },
              },
            },
          );
          final l10n = await pumpInWindow(
            tester,
            window,
            Builder(
              builder: (context) => Theme(
                data: qnThemeData(
                  brightness: Brightness.light,
                  density: density,
                ),
                child: _page(const SpectroDbControl()),
              ),
            ),
            size: size,
            language: language,
          );
          await tester.tap(find.byType(SpectroDbControl));
          await tester.pump();
          expect(tester.takeException(), isNull);
          await tester.tap(find.text('${l10n.waveSpectroDbSolo} (1)'));
          await tester.pump();
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
