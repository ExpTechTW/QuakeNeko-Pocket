/// The native side of `qnp/files`.
library;

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';

/// Says what a finger with files does, and answers for the folder picker.
final class FakeNativeFiles {
  /// Until the end of the test.
  FakeNativeFiles() {
    _messenger.setMockMethodCallHandler(FileIntake.channel, (call) async {
      calls.add(call);
      if (call.method != 'pickFolder') return null;
      if (picked case final Exception failure) throw failure;
      return picked;
    });
    addTearDown(
      () => _messenger.setMockMethodCallHandler(FileIntake.channel, null),
    );
  }

  static TestDefaultBinaryMessenger get _messenger =>
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  /// What Dart called.
  final List<MethodCall> calls = [];

  /// The picked folder: null when the user changed their mind, or an
  /// [Exception].
  Object? picked;

  int _ids = 0;

  Future<Object?> _tell(String method, [Map<String, Object?>? args]) async {
    const codec = StandardMethodCodec();
    Object? answer;
    await _messenger.handlePlatformMessage(
      FileIntake.channel.name,
      codec.encodeMethodCall(MethodCall(method, args)),
      (reply) {
        if (reply != null) answer = codec.decodeEnvelope(reply);
      },
    );
    return answer;
  }

  /// Moves files over [at]. Whether something there takes them.
  Future<bool> drag(Offset at) async =>
      await _tell('drag', {'x': at.dx, 'y': at.dy}) == true;

  /// Moves them out of the app.
  Future<void> leave() => _tell('leave');

  /// Lets them go at [at]. The number of the drag, or null when nothing there
  /// takes them.
  Future<int?> drop(Offset at) async {
    final id = ++_ids;
    final taken = await _tell('drop', {'id': id, 'x': at.dx, 'y': at.dy});
    return taken == true ? id : null;
  }

  /// The files of drag [id] are copied to [paths] in [folder].
  Future<void> received(
    int id,
    String folder,
    List<String> paths, {
    List<Map<String, Object?>> unread = const [],
  }) => _tell('received', {
    'id': id,
    'folder': folder,
    'paths': paths,
    'unread': unread,
  });

  /// Nothing of drag [id] was copied.
  Future<void> failed(int id, String code, [String? message]) =>
      _tell('failed', {'id': id, 'code': code, 'message': message});
}

/// A folder as the native side makes one, with [names] in it. Deleted at the
/// end of the test when nothing did before.
({String folder, List<String> paths}) copiesOf(List<String> names) {
  final folder = Directory.systemTemp.createTempSync('qnp_intake');
  addTearDown(() {
    try {
      folder.deleteSync(recursive: true);
    } on PathNotFoundException {
      // The app deletes them too, in its own time: also while this runs.
    }
  });
  return (
    folder: folder.path,
    paths: [
      for (final (i, name) in names.indexed)
        (File('${folder.path}/$i/$name')
              ..createSync(recursive: true)
              ..writeAsStringSync(name))
            .path,
    ],
  );
}
