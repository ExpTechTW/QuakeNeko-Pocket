/// Where the parts of the shell go: pure geometry.
library;

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The three arrangements of the shell.
enum ShellMode {
  /// A phone held sideways: the waves fill the screen, the side panels are
  /// rails and open over the waves.
  phone,

  /// A tablet or a large window: three columns side by side.
  tablet,

  /// Taller than wide: the panels stack under the waves. The app is locked to
  /// landscape, but a system may ignore the lock on a large screen, and a
  /// split-screen window is as tall as the user makes it.
  portrait;

  /// The arrangement of a window of [size].
  static ShellMode of(Size size) {
    if (size.height > size.width) return ShellMode.portrait;
    return size.width >= 1000 && size.height >= 600
        ? ShellMode.tablet
        : ShellMode.phone;
  }
}

/// One side panel, as the geometry sees it.
@immutable
class ShellSide {
  /// A panel of [width], folded when [collapsed].
  const ShellSide({
    required this.collapsed,
    required this.width,
    required this.minWidth,
  });

  /// Whether only its rail shows.
  final bool collapsed;

  /// The width the user gave it, for the column arrangement.
  final double width;

  /// The least width it keeps when the window is too narrow for both.
  final double minWidth;

  @override
  bool operator ==(Object other) =>
      other is ShellSide &&
      other.collapsed == collapsed &&
      other.width == width &&
      other.minWidth == minWidth;

  @override
  int get hashCode => Object.hash(collapsed, width, minWidth);
}

/// The rectangles of one arrangement, in the coordinates of the body (the
/// shell without its top and status bar).
@immutable
class ShellGeometry {
  const ShellGeometry._({
    required this.center,
    this.left,
    this.leftRail,
    this.right,
    this.rightRail,
  });

  /// Lays out a body of [size].
  ///
  /// [rail] is the width of a folded panel, [bar] the height of one in the
  /// portrait stack. [covered] is how much of the bottom the keyboard hides:
  /// the waves stay under it, a panel ends above it, since the text being
  /// typed is in the panel.
  factory ShellGeometry.of({
    required ShellMode mode,
    required Size size,
    required double rail,
    required double bar,
    double covered = 0,
    ShellSide? left,
    ShellSide? right,
  }) => switch (mode) {
    ShellMode.phone => _phone(size, rail, covered, left, right),
    ShellMode.tablet => _tablet(size, rail, covered, left, right),
    ShellMode.portrait => _portrait(size, bar, covered, left, right),
  };

  /// The waves.
  final Rect center;

  /// The left panel, open. A folded one has the place it would open at: its
  /// content may be kept alive, and must not be laid out in a rail.
  final Rect? left;

  /// The left rail; null while the panel is open.
  final Rect? leftRail;

  /// The right panel, as [left].
  final Rect? right;

  /// The right rail; null while the panel is open.
  final Rect? rightRail;

  /// The least width of the waves between two columns.
  static const double minCenter = 320;

  /// The widest a panel opens over the waves of a phone.
  static const double phonePanel = 340;

  /// The most of the screen it covers.
  static const double phoneShare = 0.46;

  static ShellGeometry _phone(
    Size size,
    double rail,
    double covered,
    ShellSide? left,
    ShellSide? right,
  ) {
    final width = math.min(phonePanel, size.width * phoneShare);
    final height = math.max(0, size.height - covered).toDouble();
    return ShellGeometry._(
      center: Rect.fromLTRB(
        left == null ? 0 : rail,
        0,
        size.width - (right == null ? 0 : rail),
        size.height,
      ),
      left: left == null ? null : Rect.fromLTWH(0, 0, width, height),
      leftRail: left != null && left.collapsed
          ? Rect.fromLTWH(0, 0, rail, size.height)
          : null,
      right: right == null
          ? null
          : Rect.fromLTWH(size.width - width, 0, width, height),
      rightRail: right != null && right.collapsed
          ? Rect.fromLTWH(size.width - rail, 0, rail, size.height)
          : null,
    );
  }

  static ShellGeometry _tablet(
    Size size,
    double rail,
    double covered,
    ShellSide? left,
    ShellSide? right,
  ) {
    double taken(ShellSide? side) => side == null
        ? 0
        : side.collapsed
        ? rail
        : side.width;
    var leftWidth = taken(left);
    var rightWidth = taken(right);
    final over = leftWidth + rightWidth + minCenter - size.width;
    if (over > 0) {
      // The widths were chosen in a wider window. They are kept for it, and
      // both panels give way here in proportion to what they can give.
      double spare(ShellSide? side, double width) =>
          side == null || side.collapsed
          ? 0
          : math.max(0, width - side.minWidth);
      final spareLeft = spare(left, leftWidth);
      final spareRight = spare(right, rightWidth);
      final total = spareLeft + spareRight;
      if (total > 0) {
        final share = math.min(1, over / total);
        leftWidth -= spareLeft * share;
        rightWidth -= spareRight * share;
      }
    }
    final height = math.max(0, size.height - covered).toDouble();
    Rect open(double x, double width) => Rect.fromLTWH(x, 0, width, height);
    final leftOpen = left != null && !left.collapsed;
    final rightOpen = right != null && !right.collapsed;
    return ShellGeometry._(
      center: Rect.fromLTRB(
        leftWidth,
        0,
        math.max(leftWidth, size.width - rightWidth),
        size.height,
      ),
      left: left == null ? null : open(0, leftOpen ? leftWidth : left.width),
      leftRail: left == null || leftOpen
          ? null
          : Rect.fromLTWH(0, 0, rail, size.height),
      right: right == null
          ? null
          : rightOpen
          ? open(size.width - rightWidth, rightWidth)
          : open(size.width - right.width, right.width),
      rightRail: right == null || rightOpen
          ? null
          : Rect.fromLTWH(size.width - rail, 0, rail, size.height),
    );
  }

  static ShellGeometry _portrait(
    Size size,
    double bar,
    double covered,
    ShellSide? left,
    ShellSide? right,
  ) {
    // Everything moves above the keyboard: the panels are at the bottom.
    final height = math.max(0, size.height - covered).toDouble();
    final sides = [?left, ?right];
    final folded = sides.where((side) => side.collapsed).length;
    final open = sides.length - folded;
    final rest = math.max(0, height - folded * bar).toDouble();
    // One open panel shares the height with the waves; two leave them a
    // little less than half of it.
    final center = switch (open) {
      0 => rest,
      1 => rest * 0.5,
      _ => rest * 0.4,
    };
    final each = open == 0 ? rest * 0.5 : (rest - center) / open;

    var y = center;
    (Rect, Rect?) place(ShellSide side) {
      if (side.collapsed) {
        final fold = Rect.fromLTWH(0, y, size.width, bar);
        y += bar;
        return (Rect.fromLTWH(0, fold.top, size.width, each), fold);
      }
      final rect = Rect.fromLTWH(0, y, size.width, each);
      y += each;
      return (rect, null);
    }

    final leftPlace = left == null ? null : place(left);
    final rightPlace = right == null ? null : place(right);
    return ShellGeometry._(
      center: Rect.fromLTWH(0, 0, size.width, center),
      left: leftPlace?.$1,
      leftRail: leftPlace?.$2,
      right: rightPlace?.$1,
      rightRail: rightPlace?.$2,
    );
  }
}
