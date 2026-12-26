import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/shown_path.dart';

void main() {
  test('a path starts at the folder of the app', () {
    const id = '3A483AA0-B8AE-4DAF-A5C5-0B879A4E2540';
    for (final (path, shown) in [
      (
        '/var/mobile/Containers/Data/Application/$id/Documents/events/a.json',
        'Documents/events/a.json',
      ),
      (
        '/Users/me/Library/Developer/CoreSimulator/Devices/7887/data/'
            'Containers/Data/Application/$id/Library/Caches/logs',
        'Library/Caches/logs',
      ),
      ('/data/user/0/tw.example.app/app_flutter/events', 'app_flutter/events'),
      ('/data/data/tw.example.app/cache/logs', 'cache/logs'),
      ('/storage/emulated/0/Download/a.mseed', null),
      ('events/a.json', null),
      ('', null),
    ]) {
      expect(shownPath(path), shown ?? path);
    }
  });
}
