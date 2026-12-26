/// The review inspector's sections: their order, their numbers, and how far to
/// scroll to bring one into view.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/workspace/workspace_state.dart'
    show EventSection;

/// The numbered sections of the review desk's right column, one under another
/// in one scrolling column. [EventSection.events], the event lists, has no
/// number and is not one of them.
const List<EventSection> reviewSections = [
  EventSection.summary,
  EventSection.magnitude,
  EventSection.picks,
  EventSection.locate,
];

/// The number in a section's header: 1 summary, 2 magnitude, 3 picks, 4
/// location. [section] must be one of [reviewSections].
int sectionNumber(EventSection section) => reviewSections.indexOf(section) + 1;

/// The scroll offset that brings a section into the inspector's view.
///
/// The view starts at [scrollTop], is [height] high, and shows content of
/// [scrollHeight]; the section starts at [top] in that content and is
/// [sectionHeight] high. A section wholly in view moves nothing; any other one
/// comes to the top of the view, as far as the content scrolls.
double revealScrollTop({
  required double scrollTop,
  required double height,
  required double scrollHeight,
  required double top,
  required double sectionHeight,
}) {
  // Box edges are fractional; half a pixel is still in view.
  const slack = 0.5;
  final inView =
      top >= scrollTop - slack &&
      top + sectionHeight <= scrollTop + height + slack;
  if (inView) return scrollTop;
  final end = math.max<double>(0, scrollHeight - height);
  return math.min(end, math.max<double>(0, top));
}
