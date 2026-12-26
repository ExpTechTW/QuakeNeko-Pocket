import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/response_drops.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';

import '../engine/fake_engine_hub.dart';

/// Splits by name, as the desktop's mock engine does.
Object? classify(Map<String, Object?> args) {
  final paths = args['paths']! as List<String>;
  bool response(String path) => path.endsWith('.xml') || path.contains('RESP.');
  return {
    'responses': paths.where(response).toList(),
    'others': paths.where((path) => !response(path)).toList(),
  };
}

FakeEngineWindow fake() => FakeEngineWindow()
  ..answers['classify_dropped_paths'] = classify
  ..answers['import_mseed_paths'] = 1;

const EngineCommandException io = EngineCommandException('io');

void main() {
  group('files chosen on the review desk', () {
    late FakeEngineWindow engine;
    late List<List<String>> asked;
    late List<Object> reported;

    setUp(() {
      engine = fake();
      asked = [];
      reported = [];
    });

    Future<void> drop(
      List<String> paths, {
      bool append = false,
      bool owned = false,
    }) => routeWindowDrop(
      paths,
      engine: engine,
      append: append,
      owned: owned,
      askResponses: asked.add,
      report: reported.add,
    );

    test('asks about response files and imports nothing', () async {
      await drop(['/r/RESP.TW.NACB..HHZ', '/r/TW.xml']);
      expect(asked, [
        ['/r/RESP.TW.NACB..HHZ', '/r/TW.xml'],
      ]);
      expect(engine.lastArgs('import_mseed_paths'), isNull);
    });

    test('imports waveforms with the append rule', () async {
      await drop(['/w/a.mseed', '/w/b.mseed'], append: true);
      expect(engine.lastArgs('import_mseed_paths'), {
        'paths': ['/w/a.mseed', '/w/b.mseed'],
        'append': true,
      });
      expect(asked, isEmpty);
    });

    test('does both for a choice of both', () async {
      await drop(['/w/a.mseed', '/r/TW.xml', '/w/b.mseed']);
      expect(engine.lastArgs('import_mseed_paths'), {
        'paths': ['/w/a.mseed', '/w/b.mseed'],
        'append': false,
      });
      expect(asked, [
        ['/r/TW.xml'],
      ]);
    });

    test('does nothing while something else owns the files', () async {
      await drop(['/w/a.mseed', '/r/TW.xml'], owned: true);
      expect(engine.calls, isEmpty);
      expect(asked, isEmpty);
    });

    test('ignores blank paths and an empty choice', () async {
      await drop(['', '  ']);
      expect(engine.calls, isEmpty);
      await drop(['', '/w/a.mseed']);
      expect(engine.lastArgs('classify_dropped_paths'), {
        'paths': ['/w/a.mseed'],
      });
    });

    test('loads every file as a waveform when the split fails', () async {
      engine.answers['classify_dropped_paths'] = io;
      await drop(['/w/a.mseed', '/r/TW.xml']);
      expect(engine.lastArgs('import_mseed_paths')!['paths'], [
        '/w/a.mseed',
        '/r/TW.xml',
      ]);
      expect(asked, isEmpty);
    });

    test('reports a waveform import that fails', () async {
      engine.answers['import_mseed_paths'] = io;
      await drop(['/w/a.mseed']);
      expect(reported, [io]);
    });
  });

  group('files chosen on an analysis page', () {
    late FakeEngineWindow engine;
    late List<List<String>> asked;
    late int none;

    setUp(() {
      engine = fake();
      asked = [];
      none = 0;
    });

    Future<void> drop(List<String> paths, {bool owned = false}) =>
        routeAnalysisDrop(
          paths,
          engine: engine,
          owned: owned,
          askResponses: asked.add,
          noResponses: () => none++,
        );

    test('asks about the response files only', () async {
      await drop(['/d/TW.NACB.xml', '/d/wave.mseed']);
      expect(asked, [
        ['/d/TW.NACB.xml'],
      ]);
      expect(none, 0);
    });

    test('says so when nothing chosen is a response file', () async {
      await drop(['/d/wave.mseed']);
      expect((asked.length, none), (0, 1));
    });

    test('says so when the files cannot be split', () async {
      engine.answers['classify_dropped_paths'] = io;
      await drop(['/d/TW.NACB.xml']);
      expect((asked.length, none), (0, 1));
    });

    test('does nothing while a question is open, or for no files', () async {
      await drop(['/d/TW.NACB.xml'], owned: true);
      await drop(['  ', '']);
      expect(engine.calls, isEmpty);
      expect((asked.length, none), (0, 0));
    });
  });

  test('imports as the user chose and gives back those counts', () async {
    Map<String, Object?> stats(int scanned) => {
      'files_scanned': scanned,
      'added': 0,
      'replaced': 0,
      'errors': <String>[],
    };
    final engine = FakeEngineWindow()
      ..answers['import_temporary_response_files'] = {
        'last_import': stats(9),
        'temporary_last_import': stats(2),
      }
      ..answers['import_response_files'] = {
        'last_import': stats(1),
        'temporary_last_import': stats(9),
      };
    final temporary = await importDroppedResponses(engine, [
      '/r/a.xml',
      '/r/b.xml',
    ], ResponseUse.temporary);
    expect(engine.calls.single.$1, 'import_temporary_response_files');
    expect(engine.calls.single.$2, {
      'paths': ['/r/a.xml', '/r/b.xml'],
    });
    expect(temporary?.filesScanned, 2);

    engine.calls.clear();
    final saved = await importDroppedResponses(engine, [
      '/r/a.xml',
    ], ResponseUse.saved);
    expect(engine.calls.single.$1, 'import_response_files');
    expect(saved?.filesScanned, 1);
  });

  test('names the first three files', () {
    expect(fileName('/a/b/RESP.TW.NACB..HHZ'), 'RESP.TW.NACB..HHZ');
    expect(fileName(r'C:\resp\TW.xml'), 'TW.xml');
    expect(droppedFilesLabel(['/a/x.xml', '/b/y.xml'], '、'), (
      count: '2',
      names: 'x.xml、y.xml',
    ));
    expect(droppedFilesLabel(['/1.xml', '/2.xml', '/3.xml', '/4.xml'], ', '), (
      count: '4',
      names: '1.xml, 2.xml, 3.xml, …',
    ));
  });

  test('each action on a temporary epoch calls its command', () async {
    final engine = FakeEngineWindow();
    const row = ResponseEpochEntry(
      net: 'TW',
      sta: 'NACB',
      loc: '00',
      cha: 'HHZ',
      startMs: 1600000000000,
      start: 1600000000,
      end: null,
      format: 'stationxml',
      sourceFile: '/data/NACB.xml',
      stageCount: 1,
      sensitivity: 1e9,
      inputUnits: 'M/S',
      temporary: true,
    );
    const epoch = {
      'net': 'TW',
      'sta': 'NACB',
      'loc': '00',
      'cha': 'HHZ',
      'start_ms': 1600000000000,
    };
    await engine.saveTemporary(row);
    await engine.removeTemporary(row);
    await engine.saveAllTemporary();
    await engine.removeAllTemporary();
    expect(engine.calls.map((call) => call.$1), [
      'save_temporary_response_epoch',
      'delete_temporary_response_epoch',
      'save_temporary_responses',
      'clear_temporary_responses',
    ]);
    expect(engine.calls[0].$2, epoch);
    expect(engine.calls[1].$2, epoch);
  });
}
