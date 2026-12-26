import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/map/map_box_select.dart';

import '../ui/pump.dart';

void main() {
  testWidgets('a drag gives its box, a tap or a thin line gives none', (
    tester,
  ) async {
    final boxes = <Rect>[];
    await pumpUi(
      tester,
      SizedBox(
        width: 300,
        height: 200,
        child: MapBoxSelect(onSelect: boxes.add),
      ),
    );
    final origin = tester.getTopLeft(find.byType(MapBoxSelect));
    await tester.tapAt(origin + const Offset(50, 50));
    await tester.dragFrom(origin + const Offset(20, 20), const Offset(100, 2));
    expect(boxes, isEmpty);
    await tester.dragFrom(
      origin + const Offset(120, 90),
      const Offset(-100, -60),
    );
    await tester.pump();
    expect(boxes, [const Rect.fromLTRB(20, 30, 120, 90)]);
  });
}
