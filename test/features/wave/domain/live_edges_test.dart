import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/domain/live_edges.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

void main() {
  test('a live edge that steps back a little waits', () {
    const next = PlotEdges(940, 60);
    expect(heldEdges(next, null), next);
    // 0.25 s behind the last one: it waits there.
    expect(
      heldEdges(next, const PlotEdges(940.25, 60)),
      const PlotEdges(940.25, 60),
    );
    // Level or ahead, half a second or more behind, or another span: it moves.
    for (final last in const [
      PlotEdges(940, 60),
      PlotEdges(939, 60),
      PlotEdges(940.5, 60),
      PlotEdges(942, 60),
      PlotEdges(970.25, 30),
    ]) {
      expect(heldEdges(next, last), next, reason: '$last');
    }
  });
}
