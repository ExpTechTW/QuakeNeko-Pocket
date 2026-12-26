import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/workspace/prefs.dart';

void main() {
  const display = <String, Object?>{
    'density': 'compact',
    'pick_display': 'all',
    'row_height_px': null,
    'startup_span_s': 600,
    'spectro_palette': 'inferno',
    'spectro_db': {'mode': 'auto', 'min': 0, 'max': 100},
    'spectro_window_s': 5,
  };
  const db = {'mode': 'manual', 'min': -10, 'max': 60};

  test('a plain section sends only what changes', () {
    const locate = {'model': 'taiwan_h14_1d', 'station_terms': true};
    expect(changedFields(locate, {'model': 'taiwan_h14_1d'}), isNull);
    expect(changedFields(locate, {}), isNull);
    expect(
      changedFields(locate, {'model': 'tw_ps_h14', 'station_terms': true}),
      {'model': 'tw_ps_h14'},
    );
  });

  test('the display section is brought into range', () {
    Fields? patch(Fields change) => displayPatch(display, change);
    expect(patch({'pick_display': 'all'}), isNull);
    expect(patch({'pick_display': 'current'}), {'pick_display': 'current'});
    expect(patch({'row_height_px': 999.4}), {'row_height_px': 360});
    expect(patch({'row_height_px': 10}), {'row_height_px': 48});
    expect(patch({'row_height_px': double.nan}), isNull);
    expect(patch({'row_height_px': null}), isNull);
    expect(
      displayPatch({...display, 'row_height_px': 96}, {'row_height_px': null}),
      {'row_height_px': null},
    );
    expect(patch({'startup_span_s': 0.1}), {'startup_span_s': 0.5});
    expect(patch({'startup_span_s': 2 * 86400}), {'startup_span_s': 86400});
    expect(patch({'startup_span_s': 600}), isNull);
    expect(
      patch({
        'spectro_db': {'mode': 'manual', 'min': 50, 'max': 10},
      }),
      {
        'spectro_db': {'mode': 'manual', 'min': 0.0, 'max': 100.0},
      },
    );
    expect(
      patch({
        'spectro_db': {'mode': 'auto', 'min': 0, 'max': 100},
      }),
      isNull,
    );
    expect(patch({'spectro_window_s': 100}), {'spectro_window_s': 64});
    expect(patch({'spectro_window_s': -1}), isNull);
    expect(patch({'density': 'compact'}), isNull);
    expect(patch({'density': 'spacious', 'pick_display': 'all'}), {
      'density': 'spacious',
    });
  });

  test('channel overrides are keyed as the rows are', () {
    final prefs = channelPrefsByKey({
      'TW.NACB.--.BHZ': {'spectro_db': db, 'spectro_window_s': 4},
      'IU.TATO.00.BHZ': {'spectro_window_s': 8},
      'broken': {'spectro_window_s': 8},
    });
    expect(prefs.keys, ['TW.NACB..BHZ', 'IU.TATO.00.BHZ']);
    expect(prefs['TW.NACB..BHZ'], (
      db: (manual: true, min: -10, max: 60),
      windowS: 4,
    ));
    expect(prefs['IU.TATO.00.BHZ'], (db: null, windowS: 8));
  });

  test('an override is read against its own value, else the global one', () {
    Fields? patch(Fields prefs, String nslc, Fields change) =>
        channelPrefsPatch(
          display: display,
          channelPrefs: prefs,
          nslc: nslc,
          change: change,
        );
    const held = {
      'TW.NACB.--.BHZ': {'spectro_db': db},
    };
    expect(
      patch(held, 'TW.NACB..BHZ', {
        'spectro_db': {'mode': 'auto'},
      }),
      {
        'spectro_db': {'mode': 'auto', 'min': -10.0, 'max': 60.0},
      },
    );
    expect(
      patch({}, 'TW.NACB..BHZ', {
        'spectro_db': {'mode': 'manual', 'max': 50},
      }),
      {
        'spectro_db': {'mode': 'manual', 'min': 0.0, 'max': 50.0},
      },
    );
    expect(patch(held, 'TW.NACB..BHZ', {'spectro_db': db}), isNull);
    expect(
      patch(held, 'TW.NACB..BHZ', {
        'spectro_db': null,
        'spectro_window_s': null,
      }),
      {'spectro_db': null},
    );
    expect(patch({}, 'TW.NACB..BHZ', {'spectro_window_s': 0.1}), {
      'spectro_window_s': 0.25,
    });
    expect(patch({}, 'not a channel', {'spectro_window_s': 2}), isNull);
  });
}
