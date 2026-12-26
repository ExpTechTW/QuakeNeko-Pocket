/// The phone's share sheet for the log.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:path_provider/path_provider.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/features/log/domain/log_share.dart';
import 'package:share_plus/share_plus.dart';

/// [LogShare] over the plugin.
final class DeviceLogShare implements LogShare {
  /// The device's.
  const DeviceLogShare();

  @override
  Future<bool> newest(String folder, {LogShareOrigin? origin}) async {
    final temporary = await getTemporaryDirectory();
    final copies = '${temporary.path}/log-export';
    // A file holds up to 10 MB of lines, each of them searched.
    final copy = await Isolate.run(() => maskedCopyOfNewest(folder, copies));
    if (copy == null) return false;
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(copy, mimeType: 'text/plain')],
        sharePositionOrigin: origin == null
            ? null
            : Rect.fromLTWH(
                origin.left,
                origin.top,
                origin.width,
                origin.height,
              ),
      ),
    );
    return true;
  }
}

/// Copies the newest log file of [folder] into [copies] with its passwords and
/// tokens masked, and gives the copy's path; null when there is no file.
///
/// The copies before it are deleted: each was for one share.
Future<String?> maskedCopyOfNewest(String folder, String copies) async {
  final from = Directory(folder);
  if (!from.existsSync()) return null;
  File? newest;
  DateTime? changed;
  for (final file in from.listSync().whereType<File>()) {
    // Earlier days are packed (`.log.gz`).
    if (!file.path.endsWith('.log')) continue;
    final at = file.lastModifiedSync();
    if (changed == null || at.isAfter(changed)) (newest, changed) = (file, at);
  }
  if (newest == null) return null;
  final to = Directory(copies);
  if (to.existsSync()) to.deleteSync(recursive: true);
  to.createSync(recursive: true);
  final copy = File('${to.path}/${newest.uri.pathSegments.last}');
  final out = copy.openWrite();
  try {
    await for (final line
        in newest
            .openRead()
            .transform(const Utf8Decoder(allowMalformed: true))
            .transform(const LineSplitter())) {
      out.writeln(maskSecrets(line));
    }
  } finally {
    await out.close();
  }
  return copy.path;
}
