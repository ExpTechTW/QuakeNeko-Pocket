import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/features/wave/domain/loaded_range.dart';

void main() {
  final files = MseedLoadedView.fromJson(const {
    'files': ['a.mseed'],
    'channels': <Object>[],
    't0': 5.0,
    't1': 9.0,
    'traces': 1,
  });

  test('the fetched history, else the files', () {
    const ready = HistoryView(state: HistoryState.ready, t0: 1, t1: 2);
    expect(loadedRange(null, null), isNull);
    expect(loadedRange(ready, files), (t0: 1.0, t1: 2.0));
    expect(loadedRange(null, files), (t0: 5.0, t1: 9.0));
    expect(
      loadedRange(
        const HistoryView(state: HistoryState.loading, t0: 1, t1: 2),
        files,
      ),
      (t0: 5.0, t1: 9.0),
    );
    expect(loadedRange(null, files.copyWith(t1: 5)), isNull);
  });
}
