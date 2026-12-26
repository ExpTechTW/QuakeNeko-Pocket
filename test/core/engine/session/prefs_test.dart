import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/prefs.dart';

import 'fake_engine.dart';
import 'fake_settings.dart';

const _manual = SpectroDbRange(mode: SpectroDbMode.manual, min: -10, max: 60);
const _nacb = 'TW.NACB..BHZ';
const _tato = 'IU.TATO.00.BHZ';

void main() {
  late FakeSettings store;
  late ConfigMirror mirror;

  /// The settings commands sent since the last call.
  var read = 0;
  List<Object?> sent() {
    final all = store.engine.commands('config_command');
    final fresh = all.sublist(read);
    read = all.length;
    return fresh;
  }

  setUp(() {
    read = 0;
    store = FakeSettings();
    mirror = ConfigMirror(
      notices: store.engine.notices,
      invoke: store.engine.invoke,
    );
    store.publish();
  });

  tearDown(() async {
    mirror.dispose();
    await store.close();
  });

  group('display patch', () {
    const display = DisplaySettings();

    void check(DisplaySettings next, Map<String, Object?>? patch) =>
        expect(displayPatch(display, next), patch);

    test('holds only what changes', () {
      check(display.copyWith(pickDisplay: PickDisplay.all), null);
      check(display.copyWith(pickDisplay: PickDisplay.current), {
        'pick_display': 'current',
      });
      check(display.copyWith(density: Density.spacious), {
        'density': 'spacious',
      });
      expect(
        displayPatch(
          display.copyWith(density: Density.standard),
          display.copyWith(density: Density.compact),
        ),
        {'density': 'compact'},
      );
    });

    test('brings the row height into 48 to 360 px; null fits the rows', () {
      check(display.copyWith(rowHeightPx: 999), {'row_height_px': 360});
      check(display.copyWith(rowHeightPx: 10), {'row_height_px': 48});
      expect(displayPatch(display.copyWith(rowHeightPx: 96), display), {
        'row_height_px': null,
      });
    });

    test('brings the startup span into half a second to a day', () {
      check(display.copyWith(startupSpanS: 0.1), {'startup_span_s': 0.5});
      check(display.copyWith(startupSpanS: 2 * 86400), {
        'startup_span_s': 86400,
      });
      check(display.copyWith(startupSpanS: 600), null);
      check(display.copyWith(startupSpanS: double.nan), null);
    });

    test('a broken colour range keeps the bounds it had', () {
      check(
        display.copyWith(
          spectroDb: const SpectroDbRange(
            mode: SpectroDbMode.manual,
            min: 50,
            max: 10,
          ),
        ),
        {
          'spectro_db': {'mode': 'manual', 'min': 0, 'max': 100},
        },
      );
      check(display.copyWith(spectroDb: const SpectroDbRange()), null);
    });

    test('brings the spectrogram window into range', () {
      check(display.copyWith(spectroWindowS: 100), {'spectro_window_s': 64});
      check(display.copyWith(spectroWindowS: -1), null);
    });
  });

  group('channel overrides', () {
    Map<String, Object?>? command(
      ConfigView view, {
      Change<SpectroDbRange>? db,
      Change<double>? window,
      String nslc = _nacb,
    }) => channelPrefsCommand(
      view,
      nslc,
      spectroDb: db,
      spectroWindowS: window,
    )?.toJson();

    const plain = ConfigView();
    const overridden = ConfigView(
      channelPrefs: {'TW.NACB.--.BHZ': ChannelPrefs(spectroDb: _manual)},
    );
    const base = {'type': 'channel_prefs_set', 'nslc': _nacb};

    test('a partial range is completed by the override, else the global', () {
      expect(
        command(
          overridden,
          db: const Change.set(
            SpectroDbRange(min: double.nan, max: double.nan),
          ),
        ),
        {
          ...base,
          'spectro_db': {'mode': 'auto', 'min': -10, 'max': 60},
        },
      );
      expect(
        command(
          plain,
          db: const Change.set(
            SpectroDbRange(
              mode: SpectroDbMode.manual,
              min: double.nan,
              max: 50,
            ),
          ),
        ),
        {
          ...base,
          'spectro_db': {'mode': 'manual', 'min': 0, 'max': 50},
        },
      );
    });

    test('what changes nothing is not sent', () {
      expect(command(overridden, db: const Change.set(_manual)), isNull);
      // Only the one that is set can be cleared.
      expect(
        command(
          overridden,
          db: const Change.clear(),
          window: const Change.clear(),
        ),
        {...base, 'spectro_db': null},
      );
      expect(command(overridden), isNull);
      expect(
        command(plain, window: const Change.set(2), nslc: 'not a channel'),
        isNull,
      );
    });

    test('the window is brought into range', () {
      expect(command(plain, window: const Change.set(0.1)), {
        ...base,
        'spectro_window_s': 0.25,
      });
    });

    test('are keyed as the rows are, and told only when they change', () async {
      await mirror.updateChannel(
        _nacb,
        spectroDb: const Change.set(_manual),
        spectroWindowS: const Change.set(4),
      );
      await mirror.updateChannel(_tato, spectroWindowS: const Change.set(8));
      expect(mirror.view.channelPrefs.keys.toSet(), {'TW.NACB.--.BHZ', _tato});
      final first = mirror.channelOverrides.value;
      expect(first.spectroDb, {_nacb: _manual});
      expect(first.spectroWindowS, {_nacb: 4, _tato: 8});

      var calls = 0;
      mirror.channelOverrides.addListener(() => calls += 1);
      await mirror.updateDisplay(
        (display) => display.copyWith(spectroPalette: SpectroPalette.viridis),
      );
      expect(mirror.channelOverrides.value, same(first));
      expect(calls, 0);
      await mirror.updateChannel(_nacb, spectroWindowS: const Change.set(8));
      expect(calls, 1);
      expect(mirror.channelOverrides.value.spectroWindowS[_nacb], 8);
    });
  });

  group('writers', () {
    test('send one command of what changes', () async {
      await mirror.updateLocate(
        (locate) => locate.copyWith(model: 'tw_ps_h14', stationTerms: true),
      );
      await mirror.updateDisplay(
        (display) => display.copyWith(rowHeightPx: 120),
      );
      await mirror.updateDisplay(
        (display) => display.copyWith(rowHeightPx: 120),
      );
      await mirror.updateChannel(_nacb, spectroWindowS: const Change.set(4));
      await mirror.updateChannel(_nacb, spectroWindowS: const Change.set(4));
      await mirror.updateGeneral(
        (general) => general.copyWith(theme: ThemeSetting.light),
      );
      await mirror.updateMap((map) => map.copyWith(showCircles: false));
      await mirror.updateStations(
        (stations) => stations.copyWith(favourites: ['TW.NACB']),
      );
      await mirror.updateStations(
        (stations) => stations.copyWith(favourites: ['TW.NACB']),
      );
      expect(sent(), [
        {
          'type': 'set',
          'section': 'locate',
          'patch': {'model': 'tw_ps_h14'},
        },
        {
          'type': 'set',
          'section': 'display',
          'patch': {'row_height_px': 120},
        },
        {'type': 'channel_prefs_set', 'nslc': _nacb, 'spectro_window_s': 4},
        {
          'type': 'set',
          'section': 'general',
          'patch': {'theme': 'light'},
        },
        {
          'type': 'set',
          'section': 'map',
          'patch': {'show_circles': false},
        },
        {
          'type': 'set',
          'section': 'stations',
          'patch': {
            'favourites': ['TW.NACB'],
          },
        },
      ]);
      final view = mirror.view;
      expect(view.locate.model, 'tw_ps_h14');
      expect(view.display.rowHeightPx, 120);
      expect(view.general.theme, ThemeSetting.light);
      expect(view.map.showCircles, isFalse);
    });

    test(
      'clearing the overrides clears both fields of every channel',
      () async {
        await mirror.updateChannel(
          _nacb,
          spectroDb: const Change.set(_manual),
          spectroWindowS: const Change.set(4),
        );
        await mirror.updateChannel(_tato, spectroWindowS: const Change.set(8));
        sent();
        await mirror.clearChannelOverrides();
        expect(
          sent(),
          unorderedEquals([
            for (final nslc in ['TW.NACB.--.BHZ', _tato])
              {
                'type': 'channel_prefs_set',
                'nslc': nslc,
                'spectro_db': null,
                'spectro_window_s': null,
              },
          ]),
        );
        expect(mirror.view.channelPrefs, isEmpty);
        expect(mirror.channelOverrides.value, const ChannelOverrides());
      },
    );

    test('a refused write completes and leaves the view as it was', () async {
      final held = mirror.state;
      store.engine.answer = (_, _) => throw Exception('invalid settings');
      await mirror.updateDisplay(
        (display) => display.copyWith(spectroPalette: SpectroPalette.viridis),
      );
      await mirror.clearChannelOverrides();
      expect(mirror.state, same(held));
      await settle();
    });
  });
}
