import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/channel/presentation/channel_settings_dialog.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_db_control.dart';

import '../../../support/frames.dart';
import '../../../support/spectro_frames.dart';
import '../../../support/window_harness.dart';

const _nacb = 'TW.NACB..BHZ';
const _yulb = 'TW.YULB..BHZ';

FakeWindow _window({
  RowKind kind = RowKind.wave,
  List<String> others = const [_yulb],
  QnfrRow? drawn,
  Map<String, Map<String, Object?>> stored = const {},
}) {
  final window = FakeWindow(stored: stored);
  window.scope.workspace.update(
    (state) => state.copyWith(
      rows: [WaveRow(_nacb, kind), for (final other in others) WaveRow(other)],
    ),
  );
  window.scope.frames.add(
    frameOf([
      drawn ??
          (kind == RowKind.spectrogram
              ? spectroRow(_nacb, dbMin: -12.5, dbMax: 88.2)
              : frameRow(_nacb)),
    ]),
  );
  return window;
}

void _locate(FakeWindow window) => window.engine.addNotice(
  const EngineNotice(
    type: 'stations',
    data: {
      'stations': [
        {
          'id': {'net': 'TW', 'sta': 'NACB'},
          'name': '和平',
          'lat': 24.17,
          'lon': 121.59,
          'channels': [
            {'loc': '', 'cha': 'BHZ'},
          ],
        },
      ],
    },
  ),
);

RowKind _kindOf(FakeWindow window, String nslc) => window
    .scope
    .workspace
    .state
    .rows
    .singleWhere((row) => row.nslc == nslc)
    .kind;

void main() {
  late List<String> calls;
  setUp(() => calls = []);

  Future<AppLocalizations> pump(
    WidgetTester tester,
    FakeWindow window, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
  }) => pumpInWindow(
    tester,
    window,
    ChannelSettingsDialog(
      nslc: _nacb,
      onClose: () => calls.add('close'),
      onOpenHelicorder: (nslc) => calls.add('heli $nslc'),
    ),
    size: size,
    language: language,
  );

  testWidgets('changes the view of its row, or of all', (tester) async {
    final window = _window();
    final l10n = await pump(tester, window);
    expect(find.text('NACB BHZ'), findsOne);
    expect(find.text('$_nacb · 100 Hz'), findsOne);
    expect(find.byType(SpectroWindowEditor), findsNothing);
    await tester.tap(find.text(l10n.waveKindSpectrogram));
    await tester.pump();
    expect(_kindOf(window, _nacb), RowKind.spectrogram);
    expect(_kindOf(window, _yulb), RowKind.wave);
    expect(find.byType(SpectroWindowEditor), findsOne);
    expect(find.byType(ChannelSpectroDbEditor), findsOne);
    await tester.tap(find.text(l10n.waveViewApplyAll));
    await tester.pump();
    expect(_kindOf(window, _yulb), RowKind.spectrogram);
    expect(calls, isEmpty);
  });

  testWidgets('one row has no others to apply its view to', (tester) async {
    final l10n = await pump(tester, _window(others: const []));
    expect(find.text(l10n.waveViewApplyAll), findsNothing);
  });

  testWidgets('a row still drawn as a spectrogram keeps its settings', (
    tester,
  ) async {
    final window = _window(drawn: spectroRow(_nacb));
    await pump(tester, window);
    expect(find.byType(ChannelSpectroDbEditor), findsOne);
    window.scope.frames.add(frameOf([frameRow(_nacb)]));
    await tester.pump();
    expect(find.byType(ChannelSpectroDbEditor), findsNothing);
  });

  testWidgets('its own window and range, and back to the common ones', (
    tester,
  ) async {
    final window = _window(kind: RowKind.spectrogram);
    final l10n = await pump(tester, window);
    expect(find.text(l10n.waveChannelSettingsReset), findsNothing);
    Object? sent() => window.engine.lastArgs('config_command')!['cmd'];
    await tester.tap(find.text('2s'));
    await tester.pump();
    expect(sent(), {
      'type': 'channel_prefs_set',
      'nslc': _nacb,
      'spectro_window_s': 2.0,
    });
    await tester.tap(find.text(l10n.waveSpectroDbSoloManual));
    await tester.pump();
    expect(sent(), {
      'type': 'channel_prefs_set',
      'nslc': _nacb,
      'spectro_db': {'mode': 'manual', 'min': -13.0, 'max': 89.0},
    });
    window.settings.put('channel_prefs', {
      _nacb: {'spectro_window_s': 2.0},
    });
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.waveChannelSettingsCustomized), findsOne);
    await tester.tap(find.text(l10n.waveChannelSettingsReset));
    await tester.pump();
    expect(sent(), {
      'type': 'channel_prefs_set',
      'nslc': _nacb,
      'spectro_window_s': null,
    });
  });

  testWidgets('opens the helicorder once it has closed', (tester) async {
    final window = _window();
    final l10n = await pump(tester, window);
    await tester.tap(find.text(l10n.waveChannelActionHeli));
    expect(calls, ['close', 'heli $_nacb']);
  });

  testWidgets('the map needs a place', (tester) async {
    final window = _window();
    final l10n = await pump(tester, window);
    await tester.longPress(find.text(l10n.waveChannelActionMap));
    await tester.pump();
    expect(find.text(l10n.waveStatusDescNoLocation), findsOne);
    expect(calls, isEmpty);
    expect(window.scope.workspace.state.mapFocus, isNull);
    await tester.pump(const Duration(seconds: 10));
    _locate(window);
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text(l10n.waveChannelActionMap));
    expect(calls, ['close']);
    expect(
      window.scope.workspace.state.mapFocus,
      isA<MapFocusPoint>()
          .having((f) => f.lat, 'lat', 24.17)
          .having((f) => f.lon, 'lon', 121.59),
    );
  });

  testWidgets('removing its row closes it once', (tester) async {
    final window = _window();
    final l10n = await pump(tester, window);
    await tester.tap(find.text(l10n.waveRemoveRow));
    await tester.pump();
    expect(calls, ['close']);
    expect(window.scope.workspace.state.rows, [const WaveRow(_yulb)]);
  });

  testWidgets('a row that goes away takes it along', (tester) async {
    final window = _window();
    await pump(tester, window);
    window.scope.workspace.applyPreset([_yulb]);
    await tester.pump();
    expect(calls, ['close']);
  });

  testWidgets('opens over a page, in the window of the page', (tester) async {
    final window = _window(kind: RowKind.spectrogram);
    late BuildContext page;
    final l10n = await pumpInWindow(
      tester,
      window,
      Builder(
        builder: (context) {
          page = context;
          return const SizedBox();
        },
      ),
    );
    final done = showChannelSettings(
      page,
      _nacb,
      onOpenHelicorder: (nslc) => calls.add('heli $nslc'),
    );
    await tester.pumpAndSettle();
    expect(find.text('NACB BHZ'), findsOne);
    await tester.tap(find.text(l10n.waveChannelActionHeli));
    await tester.pumpAndSettle();
    await done;
    expect(calls, ['heli $_nacb']);
    expect(find.byType(QnModalFrame), findsNothing);
  });

  for (final (name, size) in testSizes) {
    for (final language in AppLanguage.values) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        for (final kind in [RowKind.wave, RowKind.spectrogram]) {
          final window = _window(
            kind: kind,
            stored: {
              'channel_prefs': {
                _nacb: {
                  'spectro_window_s': 1.0,
                  'spectro_db': {'mode': 'manual', 'min': -10, 'max': 120},
                },
              },
            },
          );
          await pump(tester, window, size: size, language: language);
          await tester.pump();
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
        }
      });
    }
  }
}
