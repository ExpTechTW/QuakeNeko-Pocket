import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';

import '../../support/fake_native_files.dart';

/// Lets a deletion on the disk finish.
Future<void> settled(bool Function() done) async {
  for (var i = 0; i < 200 && !done(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  FileIntake open() {
    final intake = FileIntake();
    addTearDown(intake.dispose);
    return intake;
  }

  test('starts the native side with the limits of the engine', () async {
    final native = FakeNativeFiles();
    open();
    await pumpEventQueue();
    expect(native.calls.single.method, 'start');
    expect(native.calls.single.arguments, {
      'maxFiles': 5000,
      'maxBytes': 512 * 1024 * 1024,
      'maxDepth': 32,
    });
  });

  test('runs without a native side', () async {
    final intake = open();
    await pumpEventQueue();
    await expectLater(intake.pickTextFolder(), throwsA(isA<IntakeException>()));
  });

  test('a picked folder stays until everybody let go of it', () async {
    final native = FakeNativeFiles();
    final intake = open();
    final copies = copiesOf(['RESP.TW.NACB..HHZ', 'TW.xml']);
    native.picked = {
      'folder': copies.folder,
      'paths': copies.paths,
      'unread': [
        {'name': 'gone.xml', 'why': 'no such file'},
      ],
    };
    final files = (await intake.pickTextFolder())!;
    expect(files.paths, copies.paths);
    expect(files.unread.single.name, 'gone.xml');
    expect(files.unread.single.folder, isFalse);

    // One of the files is enough to keep them all.
    final release = intake.hold([copies.paths.last]);
    files.release!();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(Directory(copies.folder).existsSync(), isTrue);
    release();
    // A second time changes nothing.
    release();
    await settled(() => !Directory(copies.folder).existsSync());
    expect(Directory(copies.folder).existsSync(), isFalse);
  });

  test('a file the user picked is not its business', () async {
    final native = FakeNativeFiles();
    final intake = open();
    final picked = copiesOf(['a.xml']);
    final received = copiesOf(['b.xml']);
    native.picked = {'folder': received.folder, 'paths': received.paths};
    final files = await intake.pickTextFolder();
    intake.hold(picked.paths)();
    // A folder whose name only begins the same is another folder.
    intake.hold(['${received.folder}2/b.xml'])();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(File(picked.paths.single).existsSync(), isTrue);
    expect(File(files!.paths.single).existsSync(), isTrue);
  });

  test('no folder, too much, and a refusal', () async {
    final native = FakeNativeFiles();
    final intake = open();
    expect(await intake.pickTextFolder(), isNull);

    Future<IntakeException> refused(String code, String? message) async {
      native.picked = PlatformException(code: code, message: message);
      try {
        await intake.pickTextFolder();
      } on IntakeException catch (error) {
        return error;
      }
      fail('it was not refused');
    }

    expect((await refused('too_much', null)).tooMuch, isTrue);
    final failed = await refused('failed', 'disk full');
    expect((failed.tooMuch, '$failed'), (false, 'disk full'));
  });

  test('files nobody waits for are deleted', () async {
    final native = FakeNativeFiles();
    open();
    final copies = copiesOf(['a.mseed']);
    await native.received(7, copies.folder, copies.paths);
    await settled(() => !Directory(copies.folder).existsSync());
    expect(Directory(copies.folder).existsSync(), isFalse);
  });
}
