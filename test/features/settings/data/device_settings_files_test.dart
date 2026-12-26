import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/settings/data/device_settings_files.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('an export gets a folder of its own, without the one before', () async {
    final root = Directory.systemTemp.createTempSync('qnp_export');
    addTearDown(() => root.deleteSync(recursive: true));
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (_) async => root.path);

    const files = DeviceSettingsFiles();
    final first = File(await files.exportPath('a.json.gz'))
      ..writeAsStringSync('settings');
    expect(first.path, startsWith(root.path));
    final second = await files.exportPath('b.json.gz');
    expect(second, endsWith('/b.json.gz'));
    expect(File(second).parent.existsSync(), isTrue);
    expect(first.existsSync(), isFalse);
  });
}
