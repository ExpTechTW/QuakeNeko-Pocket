import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/shell/shell_layout.dart';

ShellSide side({
  bool collapsed = false,
  double width = 320,
  double min = 240,
}) => ShellSide(collapsed: collapsed, width: width, minWidth: min);

ShellGeometry geometry(
  Size size, {
  ShellMode? mode,
  ShellSide? left,
  ShellSide? right,
  double covered = 0,
}) => ShellGeometry.of(
  mode: mode ?? ShellMode.of(size),
  size: size,
  rail: 40,
  bar: 40,
  left: left,
  right: right,
  covered: covered,
);

void main() {
  test('the arrangement follows the shape of the window', () {
    expect(ShellMode.of(const Size(874, 402)), ShellMode.phone);
    expect(ShellMode.of(const Size(1366, 1024)), ShellMode.tablet);
    expect(ShellMode.of(const Size(1194, 834)), ShellMode.tablet);
    expect(ShellMode.of(const Size(402, 874)), ShellMode.portrait);
    // Half of a tablet, held sideways: wide enough for no columns.
    expect(ShellMode.of(const Size(800, 700)), ShellMode.phone);
    // Upright, however large.
    expect(ShellMode.of(const Size(1024, 1366)), ShellMode.portrait);
    // Wide and low: columns would leave the waves nothing to grow into.
    expect(ShellMode.of(const Size(1100, 500)), ShellMode.phone);
  });

  group('phone', () {
    const size = Size(750, 330);

    test('the waves stay between the rails, open or not', () {
      final folded = geometry(
        size,
        left: side(collapsed: true),
        right: side(collapsed: true),
      );
      expect(folded.center, const Rect.fromLTRB(40, 0, 710, 330));
      expect(folded.leftRail, const Rect.fromLTWH(0, 0, 40, 330));
      expect(folded.rightRail, const Rect.fromLTWH(710, 0, 40, 330));
      final open = geometry(size, left: side(), right: side(collapsed: true));
      // A panel that opens covers the waves. It does not lay them out again.
      expect(open.center, folded.center);
      expect(open.leftRail, isNull);
      expect(open.left, const Rect.fromLTWH(0, 0, 340, 330));
    });

    test('a panel covers less than half of a small screen', () {
      final open = geometry(const Size(560, 300), left: side());
      expect(open.left!.width, 560 * 0.46);
    });

    test('a panel ends above the keyboard; the waves stay under it', () {
      final typing = geometry(size, left: side(), covered: 200);
      expect(typing.left!.bottom, 130);
      expect(typing.center.bottom, 330);
      expect(geometry(size, left: side(), covered: 900).left!.height, 0);
    });
  });

  group('tablet', () {
    const size = Size(1366, 900);

    test('the panels are columns of the width the user gave them', () {
      final open = geometry(
        size,
        left: side(width: 400),
        right: side(width: 340),
      );
      expect(open.left, const Rect.fromLTWH(0, 0, 400, 900));
      expect(open.right, const Rect.fromLTWH(1026, 0, 340, 900));
      expect(open.center, const Rect.fromLTRB(400, 0, 1026, 900));
    });

    test('a folded one gives its room to the waves', () {
      final one = geometry(size, left: side(collapsed: true), right: side());
      expect(one.center.left, 40);
      expect(one.leftRail!.width, 40);
      // Its content, if it is kept, has the width it would open with.
      expect(one.left!.width, 320);
    });

    test('both give way so that the waves keep their least width', () {
      final tight = geometry(
        const Size(1000, 700),
        left: side(width: 680),
        right: side(width: 720, min: 280),
      );
      expect(tight.center.width, closeTo(320, 0.001));
      expect(tight.left!.width, greaterThanOrEqualTo(240));
      expect(tight.right!.width, greaterThanOrEqualTo(280));
      // In proportion to what each can give: 440 each here.
      expect(680 - tight.left!.width, closeTo(720 - tight.right!.width, 0.001));
    });

    test('one without a panel gives the waves the whole width', () {
      expect(geometry(size).center, Offset.zero & size);
    });
  });

  group('portrait', () {
    const size = Size(402, 740);

    test('folded panels are bars under the waves', () {
      final folded = geometry(
        size,
        left: side(collapsed: true),
        right: side(collapsed: true),
      );
      expect(folded.center, const Rect.fromLTWH(0, 0, 402, 660));
      expect(folded.leftRail, const Rect.fromLTWH(0, 660, 402, 40));
      expect(folded.rightRail, const Rect.fromLTWH(0, 700, 402, 40));
    });

    test('the parts fill the height and do not overlap', () {
      for (final (left, right) in [
        (side(), side(collapsed: true)),
        (side(collapsed: true), side()),
        (side(), side()),
      ]) {
        final stack = geometry(size, left: left, right: right);
        final parts = [
          stack.center,
          stack.leftRail ?? stack.left!,
          stack.rightRail ?? stack.right!,
        ];
        expect(parts.first.top, 0);
        expect(parts[1].top, closeTo(parts[0].bottom, 0.001));
        expect(parts[2].top, closeTo(parts[1].bottom, 0.001));
        expect(parts[2].bottom, closeTo(size.height, 0.001));
        expect(stack.center.height, greaterThan(size.height * 0.35));
      }
    });

    test('everything moves above the keyboard', () {
      final typing = geometry(size, left: side(), covered: 300);
      expect(typing.left!.bottom, 440);
    });
  });
}
