import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/review_layout.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

void main() {
  test(
    'the four sections are numbered summary, magnitude, picks, location',
    () {
      expect(reviewSections, [
        EventSection.summary,
        EventSection.magnitude,
        EventSection.picks,
        EventSection.locate,
      ]);
      expect(reviewSections.map(sectionNumber), [1, 2, 3, 4]);
    },
  );

  test('a section in view stays; any other one comes to the top', () {
    double reveal(double top, double sectionHeight) => revealScrollTop(
      scrollTop: 100,
      height: 400,
      scrollHeight: 1200,
      top: top,
      sectionHeight: sectionHeight,
    );
    // Wholly in view, at either edge too: no scroll.
    expect(reveal(150, 200), 100);
    expect(reveal(100, 400), 100);
    expect(reveal(99.7, 400.5), 100);
    // Below the view, or cut by its bottom edge.
    expect(reveal(700, 100), 700);
    expect(reveal(450, 100), 450);
    // Above, or cut by the top edge.
    expect(reveal(20, 40), 20);
    expect(reveal(60, 100), 60);
    // Taller than the view.
    expect(reveal(300, 600), 300);
    // As far as the content scrolls (1200 − 400), never below zero.
    expect(reveal(1000, 150), 800);
    expect(
      revealScrollTop(
        scrollTop: 0,
        height: 400,
        scrollHeight: 300,
        top: 250,
        sectionHeight: 200,
      ),
      0,
    );
    expect(reveal(-10, 5), 0);
  });
}
