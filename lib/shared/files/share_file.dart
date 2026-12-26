/// Files leave the app through the system's share sheet: a phone has no folder
/// that the user can open to find them.
library;

import 'package:flutter/widgets.dart';
import 'package:share_plus/share_plus.dart';

/// Gives the file at [path] to the user. [origin] is the control that asked,
/// in global coordinates: a tablet points its sheet at it.
typedef ShareFile = Future<void> Function(String path, {Rect? origin});

/// The system's share sheet.
Future<void> shareFile(String path, {Rect? origin}) async {
  await SharePlus.instance.share(
    ShareParams(files: [XFile(path)], sharePositionOrigin: origin),
  );
}

/// Where the control of [context] is on the screen, for [ShareFile].
Rect? shareOrigin(BuildContext context) => switch (context.findRenderObject()) {
  final RenderBox box when box.hasSize =>
    box.localToGlobal(Offset.zero) & box.size,
  _ => null,
};
