import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/log/data/device_log_share.dart';

void main() {
  late Directory root;
  setUp(() => root = Directory.systemTemp.createTempSync('qnp-log'));
  tearDown(() => root.deleteSync(recursive: true));

  File write(String name, String text, DateTime at) =>
      File('${root.path}/logs/$name')
        ..createSync(recursive: true)
        ..writeAsStringSync(text)
        ..setLastModifiedSync(at);

  Future<String?> copy() =>
      maskedCopyOfNewest('${root.path}/logs', '${root.path}/copies');

  test('copies the newest file, with its secrets masked', () async {
    write('quakeneko-2026-12-14.log', 'old\n', DateTime(2026, 12, 14));
    final log = write(
      'quakeneko-2026-12-15.log',
      'one\nGET https://someone:not-a-secret@example.org/q\n測站\n',
      DateTime(2026, 12, 15),
    );
    write('quakeneko-2026-12-13.log.gz', 'packed', DateTime(2026, 12, 16));
    final path = await copy();
    expect(path, '${root.path}/copies/quakeneko-2026-12-15.log');
    final text = File(path!).readAsStringSync();
    expect(text, startsWith('one\nGET https://'));
    expect(text, endsWith('測站\n'));
    expect(text, isNot(contains('not-a-secret')));
    // The engine still writes into its own.
    expect(log.readAsStringSync(), contains('not-a-secret'));
  });

  test('a copy replaces the one before it', () async {
    write('quakeneko-2026-12-14.log', 'a\n', DateTime(2026, 12, 14));
    await copy();
    write('quakeneko-2026-12-15.log', 'b\n', DateTime(2026, 12, 15));
    await copy();
    expect(
      Directory('${root.path}/copies').listSync().single.path,
      endsWith('2026-12-15.log'),
    );
  });

  test('no folder and no file: nothing to share', () async {
    expect(await copy(), isNull);
    Directory('${root.path}/logs').createSync();
    expect(await copy(), isNull);
  });
}
