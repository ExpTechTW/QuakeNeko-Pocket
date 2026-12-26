import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/domain/wave_files.dart';
import 'package:quakeneko_pocket/features/review/presentation/desk_drops.dart';
import 'package:quakeneko_pocket/features/review/presentation/file_import.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_desk_controller.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';

import '../../../core/engine/notices.dart';
import '../../../support/fake_native_files.dart';
import '../../../support/window_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeNativeFiles native;
  late FakeWindow window;
  late FileIntake intake;
  late DeskDrops drops;

  setUp(() {
    native = FakeNativeFiles();
    window = FakeWindow(mode: WindowMode.desk);
    window.engine.answers
      ..['classify_dropped_paths'] = (Map<String, Object?> args) {
        final paths = args['paths']! as List<String>;
        return {
          'responses': paths.where((path) => path.endsWith('.xml')).toList(),
          'others': paths.where((path) => !path.endsWith('.xml')).toList(),
        };
      }
      ..['import_mseed_paths'] = 1;
    intake = FileIntake();
    addTearDown(intake.dispose);
    drops = DeskDrops.attach(window.scope, intake);
  });

  /// Copies of [names], as they come in.
  Future<ReceivedFiles> received(List<String> names) async {
    final copies = copiesOf(names);
    native.picked = {'folder': copies.folder, 'paths': copies.paths};
    return (await intake.pickTextFolder())!;
  }

  bool kept(ReceivedFiles files) => File(files.paths.first).existsSync();

  Future<void> deleted(ReceivedFiles files) async {
    for (var i = 0; i < 200 && kept(files); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(kept(files), isFalse);
  }

  /// The engine has read [files].
  void loaded(List<String> files) => window.engine.addNotice(
    notice('mseed_loaded', {
      'mseed': {
        'files': files,
        'channels': <Object?>[],
        't0': 1000,
        't1': 1090,
        'traces': 1,
      },
    }),
  );

  FileImport files() => ReviewDeskController.attach(window.scope).files;

  WorkspaceModal? modal() => window.scope.workspace.state.modal;

  test('waveforms replace the data, and join files already loaded', () async {
    final first = drops.take(['/w/a.mseed']);
    await pumpEventQueue();
    expect(window.engine.lastArgs('import_mseed_paths'), {
      'paths': ['/w/a.mseed'],
      'append': false,
    });
    expect(files().step, FileImportStep.reading);
    loaded(['a.mseed']);
    await first;
    expect(files().step, FileImportStep.idle);

    unawaited(drops.take(['/w/b.mseed']));
    await pumpEventQueue();
    expect(window.engine.lastArgs('import_mseed_paths'), {
      'paths': ['/w/b.mseed'],
      'append': true,
    });
  });

  test('is through when the engine has read, not when it was asked', () async {
    var through = false;
    unawaited(
      drops.take(['/w/a.mseed', '/w/b.txt']).then((_) => through = true),
    );
    await pumpEventQueue();
    expect(through, isFalse);
    window.engine.addNotice(notice('problem', {'message': 'b.txt: no waves'}));
    await pumpEventQueue();
    expect(through, isFalse);
    loaded(['a.mseed']);
    await pumpEventQueue();
    expect(through, isTrue);
    expect(files().problems, ['b.txt: no waves']);
  });

  test('two drops are read one after the other', () async {
    final done = <int>[];
    unawaited(drops.take(['/1/a.mseed']).then((_) => done.add(1)));
    unawaited(drops.take(['/2/a.mseed']).then((_) => done.add(2)));
    await pumpEventQueue();
    loaded(['a.mseed']);
    await pumpEventQueue();
    expect(done, [1]);
    expect(files().step, FileImportStep.reading);
    // The same name in the second one: what fails now is the second.
    window.engine.addNotice(notice('problem', {'message': 'a.mseed: broken'}));
    await pumpEventQueue();
    expect(done, [1, 2]);
    expect(files().problems, ['a.mseed: broken']);
  });

  test('an import the engine refuses says why', () async {
    window.engine.answers['import_mseed_paths'] = const EngineCommandException(
      'engine stopped',
    );
    await drops.take(['/w/a.mseed']);
    expect(files().problems, ['engine stopped']);
    expect(files().pickerError, isNull);
    expect(files().step, FileImportStep.idle);
  });

  test('response files are asked about and kept until then', () async {
    final received_ = await received(['a.xml']);
    await drops.take(received_.paths);
    received_.release!();
    expect(modal(), WorkspaceModal.responseImport(received_.paths));
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(kept(received_), isTrue);
    expect(window.engine.lastArgs('import_mseed_paths'), isNull);
    window.scope.workspace.closeModal();
    await deleted(received_);
  });

  test('a question that waits for another keeps its files', () async {
    final first = await received(['a.xml']);
    final second = await received(['b.xml']);
    await drops.take(first.paths);
    await drops.take(second.paths);
    first.release!();
    second.release!();
    window.scope.workspace.closeModal();
    await deleted(first);
    expect(modal(), WorkspaceModal.responseImport(second.paths));
    expect(kept(second), isTrue);
    window.scope.workspace.closeModal();
    await deleted(second);
  });

  test('a drop of both loads the one and asks about the other', () async {
    unawaited(drops.take(['/d/a.mseed', '/d/b.xml']));
    await pumpEventQueue();
    expect(window.engine.lastArgs('import_mseed_paths')?['paths'], [
      '/d/a.mseed',
    ]);
    expect(modal(), const WorkspaceModal.responseImport(['/d/b.xml']));
  });

  test('a desk that closes lets go of everything', () async {
    final asked = await received(['a.xml']);
    await drops.take(asked.paths);
    asked.release!();
    var through = false;
    unawaited(drops.take(['/w/a.mseed']).then((_) => through = true));
    await pumpEventQueue();
    window.scope.dispose();
    await pumpEventQueue();
    expect(through, isTrue);
    await deleted(asked);
    // One that was still being copied then.
    window.engine.calls.clear();
    await drops.take(['/w/late.mseed', '/w/late.xml']);
    expect(window.engine.calls, isEmpty);
  });

  test('the files of a folder are the ones the engine reads', () {
    final folder = Directory.systemTemp.createTempSync('qnp_waves');
    addTearDown(() => folder.deleteSync(recursive: true));
    for (final name in ['a.mseed', '.DS_Store', 'more/b.mseed']) {
      File('${folder.path}/$name').createSync(recursive: true);
    }
    expect(waveFileNames([folder.path, '/w/c.sac']), ['a.mseed', 'c.sac']);
  });
}
