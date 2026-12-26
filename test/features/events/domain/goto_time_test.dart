import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/features/events/domain/goto_time.dart';

MseedLoadedView _files(double t0, double t1) => MseedLoadedView.fromJson({
  'files': ['a.mseed'],
  'channels': <Object?>[],
  't0': t0,
  't1': t1,
  'traces': 1,
});

HistoryView _history(String state, double? t0, double? t1) =>
    HistoryView.fromJson({
      'state': state,
      'channels': <Object?>[],
      't0': t0,
      't1': t1,
    });

void main() {
  test('the loaded data is the files, else a finished fetch', () {
    expect(loadedRangeOf(_files(100, 200), _history('ready', 1, 2)), (
      t0: 100,
      t1: 200,
    ));
    expect(loadedRangeOf(null, _history('ready', 1, 2)), (t0: 1, t1: 2));
    expect(loadedRangeOf(_files(5, 5), _history('ready', 1, 2)), (
      t0: 1,
      t1: 2,
    ));
    expect(loadedRangeOf(null, _history('loading', 1, 2)), isNull);
    expect(loadedRangeOf(null, _history('ready', 2, 2)), isNull);
    expect(loadedRangeOf(null, null), isNull);
  });

  test('starts on the middle of what the waves show', () {
    const fixed = FixedWindow(100, 200);
    expect(gotoStart(fixed, loaded: null, now: 1000), 150);
    // Not later than now, and not outside the data.
    expect(gotoStart(fixed, loaded: null, now: 120), 120);
    expect(gotoStart(fixed, loaded: (t0: 160, t1: 300), now: 120), 160);
    expect(gotoStart(fixed, loaded: (t0: 0, t1: 90), now: 1000), 90);
  });

  test('live, on the middle of the data or on now', () {
    const live = LiveWindow(60);
    expect(gotoStart(live, loaded: (t0: 100, t1: 200), now: 1000), 150);
    expect(gotoStart(live, loaded: null, now: 1000), 1000);
    expect(gotoStart(live, loaded: null, now: double.nan), isNull);
  });
}
