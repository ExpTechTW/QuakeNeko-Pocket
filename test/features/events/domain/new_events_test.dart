import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/features/events/domain/new_events.dart';

import '../../../core/engine/notices.dart';
import '../support.dart';

MonitorView _monitor([Map<String, Object?> over = const {}]) =>
    MonitorView.fromJson({...runningMonitor, ...over});

final AutoEventItem _strong = auto('strong', autoMagnitude(4));
final AutoEventItem _weak = auto('weak', autoMagnitude(1.5));
final AutoEventItem _unsized = auto('unsized', {'magnitude': null});

void main() {
  late NewEvents news;
  bool take(List<AutoEventItem> items, {MonitorView? monitor}) =>
      news.take(items, monitor: monitor ?? _monitor(), threshold: 3);

  setUp(() => news = NewEvents());

  test('the events the engine kept from before are no news', () {
    expect(take([_weak, _strong]), isFalse);
    expect(take([_weak, _strong]), isFalse);
  });

  test('waits for the monitor: its list is not complete before', () {
    expect(news.take(const [], monitor: null, threshold: 3), isFalse);
    // Not the first list yet, so the next one only counts as seen.
    expect(take([_weak]), isFalse);
  });

  test('a new event below the threshold is news once', () {
    take(const []);
    expect(take([_weak]), isTrue);
    expect(take([_weak]), isFalse);
    expect(take([_unsized, _weak]), isTrue);
  });

  test('one the engine alerts about is not', () {
    take(const []);
    // The list can come before its alert, and after it.
    expect(take([_strong]), isFalse);
    news.alerted(_weak.id);
    expect(take([_weak, _strong]), isFalse);
  });

  test('neither is one that was withdrawn before it was seen', () {
    take(const []);
    expect(
      take([
        auto('gone', {'status': 'withdrawn', 'magnitude': null}),
      ]),
      isFalse,
    );
  });

  test('a replay is of old events, also once it is over', () {
    take(const []);
    final replay = _monitor({
      'replay': {'t0': at - 600, 't1': at, 'now': at - 60},
    });
    expect(take([_weak], monitor: replay), isFalse);
    expect(take([_weak]), isFalse);
  });
}
