/// The phone's file picker, share sheet and browser.
library;

import 'dart:io';
import 'dart:ui';

import 'package:file_selector/file_selector.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_files.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// [SettingsFiles] over the plugins.
///
/// The pickers name no file types: RESP files have no usual extension and no
/// type of their own, and a phone greys out what it does not know. The engine
/// says what a file is by reading it.
final class DeviceSettingsFiles implements SettingsFiles {
  /// The device's.
  const DeviceSettingsFiles();

  @override
  Future<List<String>> pickResponses() async => [
    for (final file in await openFiles()) file.path,
  ];

  @override
  Future<String?> pickArchive() async => (await openFile())?.path;

  @override
  Future<String> exportPath(String name) async {
    final temporary = await getTemporaryDirectory();
    final folder = Directory('${temporary.path}/settings-export');
    if (folder.existsSync()) await folder.delete(recursive: true);
    await folder.create(recursive: true);
    return '${folder.path}/$name';
  }

  @override
  Future<bool> share(String path, {ShareOrigin? origin}) async {
    final result = await SharePlus.instance.share(
      ShareParams(
        files: [XFile(path)],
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
    // A sheet that cannot tell what became of the file is not a refusal.
    return result.status != ShareResultStatus.dismissed;
  }

  @override
  Future<void> openLink(Uri link) async {
    if (!await launchUrl(link, mode: LaunchMode.externalApplication)) {
      throw StateError('no app opens $link');
    }
  }
}
