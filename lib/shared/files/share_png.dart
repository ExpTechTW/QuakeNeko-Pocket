/// Pictures leave the app as files, through the system's share sheet.
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quakeneko_pocket/shared/files/share_file.dart';

/// Gives the picture [png] to the user as the file [name]. [origin] is the
/// control that asked, as for [ShareFile].
typedef SharePng = Future<void> Function(
  Uint8List png,
  String name, {
  Rect? origin,
});

/// The system's share sheet. It copies the picture, saves it to the photos, or
/// hands it to an app.
///
/// The sheet names what it shares after the file, so the picture is written
/// under its own name. An app may still be reading it when the sheet closes, so
/// it is the next picture that takes it away.
Future<void> sharePng(Uint8List png, String name, {Rect? origin}) async {
  final temporary = await getTemporaryDirectory();
  final folder = Directory('${temporary.path}/share-image');
  if (folder.existsSync()) await folder.delete(recursive: true);
  await folder.create(recursive: true);
  final file = File('${folder.path}/$name');
  await file.writeAsBytes(png, flush: true);
  await shareFile(file.path, origin: origin);
}
