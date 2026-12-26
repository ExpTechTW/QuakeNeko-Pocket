/// Files that come from another app: dragged onto a page, or in a folder the
/// user picks.
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

/// The most files one drag or one folder brings: as many as the engine looks
/// through (`MAX_DROP_FILES`).
const int maxIntakeFiles = 5000;

/// The most megabytes they have together. The engine reads a waveform file
/// whole and unpacks it to several times its size, and the system ends an app
/// that needs too much memory.
const int maxIntakeMegabytes = 512;

/// How deep a folder is searched, as the engine does (`MAX_DROP_DEPTH`).
const int _maxDepth = 32;

/// Why no file came.
final class IntakeException implements Exception {
  /// Too much for this app when [tooMuch], else what [message] says.
  const IntakeException(this.message, {this.tooMuch = false});

  /// The system's words.
  final String message;

  /// Whether it was more than [maxIntakeFiles] or [maxIntakeMegabytes].
  final bool tooMuch;

  @override
  String toString() => message;
}

/// A file that was not copied.
typedef UnreadFile = ({String name, String why, bool folder});

/// Files of another app, copied into this app's cache.
final class ReceivedFiles {
  /// The copies at [paths]. [release] ends the receiver's use of them.
  const ReceivedFiles(this.paths, {this.unread = const [], this.release});

  /// The copies: a file, or a folder with everything in it.
  final List<String> paths;

  /// What could not be read.
  final List<UnreadFile> unread;

  /// Lets the copies be deleted, once nobody else holds them
  /// ([FileIntake.hold]).
  final VoidCallback? release;
}

/// A part of the page that takes dragged files.
///
/// It is the `metaData` of a [MetaData], and a hit test finds it: what covers
/// it on the screen covers it for a drag too.
abstract interface class DropTarget {
  /// The files are over it, or no longer.
  void onDrag({required bool over});

  /// They were let go on it, and [coming] are their copies.
  void onDrop(Future<ReceivedFiles> coming);
}

/// The way in for files of another app.
///
/// `ios/Runner/FileIntake.swift` and `FileIntake.kt` are the other side. They
/// watch the drag, ask here who takes the files, and copy them into a folder
/// of the cache under names they make safe: the names come from another app.
/// The system lets this app read the originals only for a moment, and the
/// engine opens a path.
///
/// The copies are deleted when nobody holds them any more, and what a run left
/// behind when the next one starts.
final class FileIntake {
  /// Starts to listen. One for the app.
  FileIntake() {
    channel.setMethodCallHandler(_onCall);
    unawaited(_start());
  }

  /// The channel to the native side.
  static const MethodChannel channel = MethodChannel('qnp/files');

  final List<_Copies> _copies = [];

  /// The drags whose files are being copied, by the number the native side gave
  /// them.
  final Map<Object?, Completer<ReceivedFiles>> _coming = {};
  DropTarget? _over;

  Future<void> _start() async {
    try {
      await channel.invokeMethod<void>('start', {
        'maxFiles': maxIntakeFiles,
        'maxBytes': maxIntakeMegabytes * 1024 * 1024,
        'maxDepth': _maxDepth,
      });
    } on MissingPluginException {
      Log.debug('files of other apps: no native side');
    } on PlatformException catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'files of other apps cannot be dropped');
    }
  }

  /// Lets the user pick a folder and copies the files in it, subfolders and
  /// all; null when they changed their mind. Hidden files and links are left
  /// out. Throws an [IntakeException].
  ///
  /// For text files: of one that is not text only the name is copied. A folder
  /// of responses often holds the waveforms as well, which are too large to
  /// copy, and the engine reads no response from them either way.
  Future<ReceivedFiles?> pickTextFolder() async {
    try {
      final picked = await channel.invokeMapMethod<String, Object?>(
        'pickFolder',
      );
      return picked == null ? null : _received(picked);
    } on PlatformException catch (error) {
      throw _refusal(error.code, error.message);
    } on MissingPluginException catch (error) {
      throw IntakeException(error.message ?? '$error');
    }
  }

  /// Keeps the received files at [paths] until the function it gives back is
  /// called. Other paths, such as a picked file's, are not its business.
  VoidCallback hold(Iterable<String> paths) {
    final held = [
      for (final copies in _copies)
        if (paths.any((path) => path.startsWith('${copies.folder}/'))) copies,
    ];
    for (final copies in held) {
      copies.holds += 1;
    }
    return () {
      for (final copies in held) {
        copies.holds -= 1;
        if (copies.holds == 0) unawaited(_delete(copies));
      }
      held.clear();
    };
  }

  /// Stops listening.
  void dispose() => channel.setMethodCallHandler(null);

  Future<Object?> _onCall(MethodCall call) async {
    final args = switch (call.arguments) {
      final Map<Object?, Object?> args => args,
      _ => const <Object?, Object?>{},
    };
    switch (call.method) {
      case 'drag':
        _drag(_targetAt(args));
        return _over != null;
      case 'leave':
        _drag(null);
      case 'drop':
        final target = _targetAt(args);
        _drag(null);
        if (target == null) return false;
        final coming = _coming[args['id']] = Completer<ReceivedFiles>();
        target.onDrop(coming.future);
        return true;
      case 'received':
        final files = _received(args);
        final coming = _coming.remove(args['id']);
        // Nobody took them: the page changed under the finger.
        coming == null ? files.release?.call() : coming.complete(files);
      case 'failed':
        _coming
            .remove(args['id'])
            ?.completeError(_refusal(args['code'], args['message']));
      default:
        throw MissingPluginException('${call.method} on qnp/files');
    }
    return null;
  }

  void _drag(DropTarget? target) {
    if (target == _over) return;
    _over?.onDrag(over: false);
    _over = target;
    target?.onDrag(over: true);
  }

  /// The topmost target under the finger, in logical pixels.
  static DropTarget? _targetAt(Map<Object?, Object?> args) {
    final view = WidgetsBinding.instance.platformDispatcher.implicitView;
    if ((args['x'], args['y']) case (final num x, final num y)
        when view != null) {
      final result = HitTestResult();
      WidgetsBinding.instance.hitTestInView(
        result,
        Offset(x.toDouble(), y.toDouble()),
        view.viewId,
      );
      for (final entry in result.path) {
        if (entry.target case RenderMetaData(:final DropTarget metaData)) {
          return metaData;
        }
      }
    }
    return null;
  }

  ReceivedFiles _received(Map<Object?, Object?> args) {
    final folder = args['folder'];
    if (folder is String) _copies.add(_Copies(folder));
    final paths = [
      if (args['paths'] case final List<Object?> paths)
        for (final path in paths)
          if (path is String) path,
    ];
    return ReceivedFiles(
      paths,
      unread: [
        if (args['unread'] case final List<Object?> unread)
          for (final file in unread)
            if (file is Map<Object?, Object?>)
              (
                name: '${file['name'] ?? ''}',
                why: '${file['why'] ?? ''}',
                folder: file['folder'] == true,
              ),
      ],
      release: folder is String ? hold(['$folder/']) : null,
    );
  }

  static IntakeException _refusal(Object? code, Object? message) =>
      IntakeException('${message ?? code}', tooMuch: code == 'too_much');

  Future<void> _delete(_Copies copies) async {
    _copies.remove(copies);
    try {
      final folder = Directory(copies.folder);
      // Nothing is there when no file could be read.
      if (folder.existsSync()) await folder.delete(recursive: true);
    } on FileSystemException catch (error) {
      // The next start deletes it.
      Log.warning('received files were not deleted: $error');
    }
  }
}

/// The copies of one drag or one picked folder.
final class _Copies {
  _Copies(this.folder);

  /// Where they are, and nothing else.
  final String folder;

  /// How many still use them.
  int holds = 0;
}

/// Keeps the received files at [paths], as [FileIntake.hold] does, for a widget
/// that may be shown without one.
VoidCallback holdFiles(BuildContext context, Iterable<String> paths) =>
    context.read<FileIntake?>()?.hold(paths) ?? () {};
