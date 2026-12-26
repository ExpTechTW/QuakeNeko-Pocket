import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/shell/toolbar_fit.dart';

typedef Group = WaveToolbarGroup;

/// Widths like the review desk's in English (time and `⋯`: 211).
const Map<Group, double> manual = {
  Group.live: 77,
  Group.picks: 61,
  Group.filter: 88,
  Group.view: 144,
  Group.pickDisplay: 72,
  Group.sort: 65,
  Group.rowHeight: 110,
  Group.channels: 115,
  Group.legend: 140,
};

const Map<Group, double> live = {
  Group.live: 58,
  Group.filter: 88,
  Group.view: 144,
  Group.pickDisplay: 72,
  Group.sort: 65,
  Group.rowHeight: 110,
  Group.channels: 115,
};

/// Automatic picking: with its label, and as its icon alone.
const ({double whole, double icon}) autoPick = (whole: 96, icon: 24);

ToolbarFit<Group> fit({
  required double available,
  required double fixed,
  required Map<Group, double> widths,
  ({double whole, double icon})? primary,
  double? status,
  double more = 0,
}) => fitGroups(
  available: available,
  fixed: fixed,
  priority: Group.values,
  widths: widths,
  primary: primary,
  status: status,
  more: more,
);

void main() {
  test('keeps the priority order fixed, most essential first', () {
    expect(Group.values, [
      Group.live,
      Group.picks,
      Group.filter,
      Group.view,
      Group.spectro,
      Group.pickDisplay,
      Group.sort,
      Group.rowHeight,
      Group.channels,
      Group.legend,
    ]);
  });

  test('shows every group when the line is wide enough', () {
    final all = fit(available: 2000, fixed: 221, widths: live);
    expect(all.shown, live.keys);
    expect(all.moved, isEmpty);
  });

  test('moves groups into the overflow from the least essential end', () {
    // 602 px of line: 391 after time and the menu, 295 after the auto pick.
    final review = fit(
      available: 602,
      fixed: 211,
      primary: autoPick,
      widths: manual,
    );
    expect(review.primaryIcon, isFalse);
    expect(review.shown, [Group.live, Group.picks, Group.filter]);
    expect(review.moved, [
      Group.view,
      Group.pickDisplay,
      Group.sort,
      Group.rowHeight,
      Group.channels,
      Group.legend,
    ]);
    final wall = fit(available: 602, fixed: 221, widths: live);
    expect(wall.shown, [
      Group.live,
      Group.filter,
      Group.view,
      Group.pickDisplay,
    ]);
    expect(wall.moved, [Group.sort, Group.rowHeight, Group.channels]);
    expect(wall.primaryIcon, isFalse);
  });

  test('places the primary action before every group: it never moves', () {
    // Room for it or for live and P S, not both.
    final tight = fit(
      available: 211 + 140,
      fixed: 211,
      primary: autoPick,
      widths: manual,
    );
    expect(tight.primaryIcon, isFalse);
    expect(tight.shown, isEmpty);
    expect(tight.moved.first, Group.live);
    // Exactly its width left: still with its label, despite sub-pixel sums.
    expect(
      fit(
        available: 300.3,
        fixed: 200.2,
        primary: (whole: 100.1, icon: 24),
        widths: const {},
      ).primaryIcon,
      isFalse,
    );
  });

  test('shows the primary action as its icon when its label does not fit', () {
    final narrow = fit(
      available: 222,
      fixed: 211,
      primary: autoPick,
      widths: manual,
    );
    expect(narrow.primaryIcon, isTrue);
    expect(narrow.shown, isEmpty);
    expect(narrow.moved, manual.keys);
    // The groups get only the room the icon leaves.
    final icon = fit(
      available: 211 + 90,
      fixed: 211,
      primary: autoPick,
      widths: const {Group.live: 60, Group.picks: 61},
    );
    expect(icon.primaryIcon, isTrue);
    expect(icon.shown, [Group.live]);
    expect(icon.moved, [Group.picks]);
  });

  test('never lets a smaller, less essential group jump ahead', () {
    // The view (144) does not fit in the 100 px left; the sort (20) would, but
    // stays in the overflow behind it.
    final tight = fit(
      available: 400,
      fixed: 100,
      widths: const {
        Group.live: 100,
        Group.filter: 100,
        Group.view: 144,
        Group.sort: 20,
      },
    );
    expect(tight.shown, [Group.live, Group.filter]);
    expect(tight.moved, [Group.view, Group.sort]);
  });

  test('moves everything when only the fixed part fits', () {
    final narrow = fit(available: 222, fixed: 219, widths: manual);
    expect(narrow.primaryIcon, isFalse);
    expect(narrow.shown, isEmpty);
    expect(narrow.moved, manual.keys);
    // Even narrower than the fixed part: nothing else is offered on the line.
    expect(
      fit(available: 100, fixed: 219, widths: const {Group.live: 1}).moved,
      [Group.live],
    );
  });

  test('fits a group exactly as wide as the room left', () {
    final exact = fit(
      available: 300.3,
      fixed: 100.1,
      widths: const {Group.live: 100.1, Group.filter: 100.1},
    );
    expect(exact.shown, [Group.live, Group.filter]);
    final over = fit(
      available: 300,
      fixed: 100,
      widths: const {Group.live: 100, Group.filter: 100.5},
    );
    expect(over.moved, [Group.filter]);
  });

  test('skips groups the window does not offer', () {
    final some = fit(
      available: 500,
      fixed: 200,
      widths: const {Group.live: 50, Group.filter: 100, Group.view: 140},
    );
    expect(some.shown, [Group.live, Group.filter, Group.view]);
    expect(some.moved, isEmpty);
  });

  test('shows the status only in the room the controls leave', () {
    const two = {Group.live: 100.0, Group.picks: 150.0};
    expect(
      fit(available: 600, fixed: 200, widths: two, status: 90).status,
      isTrue,
    );
    final tight = fit(available: 500, fixed: 200, widths: two, status: 90);
    // The controls stay; only the status is left out.
    expect(tight.shown, [Group.live, Group.picks]);
    expect(tight.status, isFalse);
    // After a group moved, the status may still use the room left.
    final after = fit(
      available: 500,
      fixed: 200,
      widths: const {...two, Group.filter: 200},
      status: 40,
    );
    expect(after.moved, [Group.filter]);
    expect(after.status, isTrue);
    expect(fit(available: 900, fixed: 0, widths: const {}).status, isFalse);
  });

  test('a menu without a place of its own takes room when it is needed', () {
    const two = {Group.live: 100.0, Group.filter: 100.0};
    // Both fit exactly: no menu, so its 38 px are not missed.
    final all = fit(available: 200, fixed: 0, widths: two, more: 38);
    expect(all.shown, [Group.live, Group.filter]);
    // One pixel less, and the menu takes the place of the last group.
    final less = fit(available: 199, fixed: 0, widths: two, more: 38);
    expect(less.shown, [Group.live]);
    expect(less.moved, [Group.filter]);
    // The menu needs the room of the first group too.
    final least = fit(available: 137, fixed: 0, widths: two, more: 38);
    expect(least.shown, isEmpty);
  });
}
