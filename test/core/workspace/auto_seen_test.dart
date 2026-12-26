import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/workspace/auto_seen.dart';

AutoRevision item(String id, int revision, {bool withdrawn = false}) =>
    (id: id, revision: revision, withdrawn: withdrawn);

void main() {
  test('new and newer events are unread, withdrawn ones never', () {
    const seen = {'a': 2};
    expect(isUnread(item('a', 2), seen), isFalse);
    expect(isUnread(item('a', 3), seen), isTrue);
    expect(isUnread(item('b', 1), seen), isTrue);
    expect(isUnread(item('b', 1, withdrawn: true), seen), isFalse);
    expect(unreadCount([item('a', 3), item('b', 1), item('a', 1)], seen), 2);
  });

  test('marking keeps the other ids, and the map when nothing changes', () {
    const seen = {'a': 2};
    expect(markSeen(seen, [item('a', 1)]), same(seen));
    expect(markSeen(seen, [item('b', 1)]), {'a': 2, 'b': 1});
  });

  test('a map that grew too long is cut to what was just listed', () {
    final seen = {for (var i = 0; i < autoSeenMax; i += 1) 'old$i': 1};
    expect(markSeen(seen, [item('new', 4), item('old3', 1)]), {
      'new': 4,
      'old3': 1,
    });
  });

  test('a stored map keeps only revisions', () {
    expect(readSeen({'a': 3, 'b': 'x', 'c': null}), {'a': 3});
    expect(readSeen([1]), isEmpty);
    expect(readSeen(null), isEmpty);
  });
}
