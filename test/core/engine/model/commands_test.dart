import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/backup.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';

const _nacb = Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ');
const _nacbJson = {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'};

void main() {
  test('event commands are the engine enum', () {
    expect(const EventCommand.newEvent().toJson(), {'type': 'new_event'});
    expect(
      EventCommand.placePick(
        nslc: _nacb,
        phase: PickPhase.s,
        time: 35.25,
      ).toJson(),
      {'type': 'place_pick', 'nslc': _nacbJson, 'phase': 'S', 'time': 35.25},
    );
    // The command spells polarity with a capital, unlike the views.
    expect(EventCommand.setPolarity('p1', Polarity.up).toJson(), {
      'type': 'set_polarity',
      'id': 'p1',
      'polarity': 'Up',
    });
    expect(EventCommand.removeEvent('e1', keepPicks: true).toJson(), {
      'type': 'remove_event',
      'id': 'e1',
      'keep_picks': true,
    });
    expect(EventCommand.autoPick(channels: [_nacb], t0: 1, t1: 2).toJson(), {
      'type': 'auto_pick',
      'channels': [_nacbJson],
      't0': 1.0,
      't1': 2.0,
    });
    expect(EventCommand.locate(const LocateSettings()).toJson(), {
      'type': 'locate',
      'model': 'taiwan_h14_1d',
      'station_terms': true,
    });
    expect(EventCommand.exportEvent(EventExportFormat.quakeml).toJson(), {
      'type': 'export_event',
      'format': 'quakeml',
    });
  });

  test('monitor commands are the engine enum', () {
    expect(const MonitorCommand.start().toJson(), {'type': 'monitor_start'});
    expect(MonitorCommand.configure(const MonitorSettings()).toJson(), {
      'type': 'monitor_configure',
      ...const MonitorSettings().toJson(),
    });
    expect(MonitorCommand.replay(t0: 1, t1: 2, speed: 10).toJson(), {
      'type': 'monitor_replay',
      't0': 1.0,
      't1': 2.0,
      'speed': 10.0,
    });
  });

  test('a config patch says keep, set and clear apart', () {
    expect(ConfigCommand.get().toJson(), {'type': 'get'});
    expect(ConfigCommand.get(includeWorkspace: true).toJson(), {
      'type': 'get',
      'include': ['workspace'],
    });
    expect(
      ConfigCommand.set(SectionName.map, const {'base': 'terrain'}).toJson(),
      {
        'type': 'set',
        'section': 'map',
        'patch': {'base': 'terrain'},
      },
    );
    expect(
      ConfigCommand.set(SectionName.workspace, const {}, baseRevision: 0).args,
      containsPair('base_revision', 0),
    );
    expect(
      ConfigCommand.channelPrefsSet(
        'TW.NACB..BHZ',
        spectroDb: const Change.clear(),
      ).toJson(),
      {'type': 'channel_prefs_set', 'nslc': 'TW.NACB..BHZ', 'spectro_db': null},
    );
    expect(
      ConfigCommand.channelPrefsSet(
        'TW.NACB..BHZ',
        spectroDb: const Change.set(SpectroDbRange()),
        spectroWindowS: const Change.set(10),
      ).toJson(),
      {
        'type': 'channel_prefs_set',
        'nslc': 'TW.NACB..BHZ',
        'spectro_db': {'mode': 'auto', 'min': 0.0, 'max': 100.0},
        'spectro_window_s': 10.0,
      },
    );
    expect(ConfigCommand.sourceMove('a', before: null).toJson(), {
      'type': 'source_move',
      'id': 'a',
      'before': null,
    });
  });

  test('a command never prints its arguments', () {
    // A webhook URL is an argument, and a failed command is logged.
    final command = ConfigCommand.discordTestUrl('https://example.invalid/x');
    expect('$command', 'ConfigCommand(discord_test)');
  });

  test('commands compare by value', () {
    expect(EventCommand.selectEvent('e1'), EventCommand.selectEvent('e1'));
    expect(
      EventCommand.selectEvent('e1'),
      isNot(EventCommand.selectEvent('e2')),
    );
    expect(
      EventCommand.selectEvent('e1').hashCode,
      EventCommand.selectEvent('e1').hashCode,
    );
  });

  test('a backup plan is keyed by section', () {
    expect(
      BackupCommand.apply('t1', const {
        SectionName.map: ImportMode.overwrite,
        SectionName.sources: ImportMode.merge,
      }).toJson(),
      {
        'type': 'apply',
        'token': 't1',
        'plan': {'map': 'overwrite', 'sources': 'merge'},
      },
    );
  });

  test('a viewport spec is the JSON the engine deserializes', () {
    final spec = ViewportSpec(
      id: 'main',
      rows: taiwanBhzRows,
      window: const TimeWindow.live(120),
      pxWidth: 800,
      display: const DisplayOptions(
        utcOffsetSecs: 28800,
        filter: WaveFilter.bandpass(lowHz: 1, highHz: 10),
      ),
    );
    final json = jsonDecode(jsonEncode(spec.toJson())) as Map<String, dynamic>;
    expect(json['id'], 'main');
    expect(json['rows'], hasLength(8));
    expect(json['window'], {'kind': 'live', 'span_s': 120});
    expect(json['px_width'], 800);
    final display = json['display'] as Map;
    expect(display['utc_offset_secs'], 28800);
    expect(display['filter'], {'kind': 'bandpass', 'low_hz': 1, 'high_hz': 10});
  });

  test('a viewport spec is what the test on the Rust side reads', () {
    const nacb = RowSpec(nslc: _nacb);
    const kmnb = RowSpec(
      nslc: Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ'),
    );
    const tato = RowSpec(
      nslc: Nslc(net: 'IU', sta: 'TATO', loc: '00', cha: 'BHZ'),
    );
    for (final (file, rows, window, filter) in const [
      ('live_single', [kmnb], TimeWindow.live(60), WaveFilter.none()),
      (
        'live_multi_bandpass',
        [kmnb, tato],
        TimeWindow.live(60),
        WaveFilter.bandpass(lowHz: 1, highHz: 10),
      ),
      (
        'fixed_highpass_zero_phase',
        [nacb],
        TimeWindow.fixed(1765000000, 1765000060),
        WaveFilter.highpass(lowHz: 1, zeroPhase: true),
      ),
    ]) {
      final spec = ViewportSpec(
        id: 'main',
        rows: rows,
        window: window,
        pxWidth: 900,
        display: DisplayOptions(
          utcOffsetSecs: 28800,
          filter: filter,
          axisPxWidth: 450,
        ),
      );
      expect(
        jsonDecode(jsonEncode(spec.toJson())),
        jsonDecode(
          File('test/fixtures/viewport/$file.json').readAsStringSync(),
        ),
        reason: file,
      );
    }
  });

  test('rows are added once and removed by channel', () {
    final once = addRow(const [], _nacb);
    expect(once, hasLength(1));
    expect(addRow(once, _nacb), same(once));

    const kmnb = Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ');
    final rows = [
      const RowSpec(nslc: _nacb),
      const RowSpec(nslc: kmnb, kind: RowKind.spectrogram),
    ];
    final removed = removeRow(rows, _nacb);
    expect(removed, [rows[1]]);
    expect(removeRow(removed, _nacb), same(removed));
  });

  test('filters and windows read back what they write', () {
    for (final filter in const [
      WaveFilter.none(),
      WaveFilter.highpass(lowHz: 1),
      WaveFilter.lowpass(highHz: 5, order: 6),
      WaveFilter.bandpass(lowHz: 1, highHz: 10, zeroPhase: true),
    ]) {
      expect(WaveFilter.fromJson(filter.toJson()), filter);
    }
    for (final window in const [
      TimeWindow.live(600),
      TimeWindow.fixed(10, 20),
    ]) {
      expect(TimeWindow.tryParse(window.toJson()), window);
    }
    expect(TimeWindow.tryParse({'kind': 'sideways'}), isNull);
  });
}
