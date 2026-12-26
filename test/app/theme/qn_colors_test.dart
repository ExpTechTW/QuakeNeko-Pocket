import 'dart:math';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';

/// WCAG 2.x contrast of [a] on [b], both opaque.
double contrast(Color a, Color b) {
  final (la, lb) = (a.computeLuminance(), b.computeLuminance());
  return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
}

double hue(Color c) => HSLColor.fromColor(c).hue;

double hueDistance(Color a, Color b) {
  final d = (hue(a) - hue(b)).abs() % 360;
  return min(d, 360 - d);
}

void main() {
  for (final (name, c) in [
    ('dark', QnColors.dark),
    ('light', QnColors.light),
  ]) {
    group(name, () {
      final surfaces = {'panel': c.panel, 'background': c.background};

      test('text is at least 4.5:1 on the panel and the background', () {
        final text = {
          'foreground': c.foreground,
          'mutedForeground': c.mutedForeground,
          'accent': c.accent,
          'ok': c.ok,
          'live': c.live,
          'warn': c.warn,
          'danger': c.danger,
          'phaseP': c.phaseP,
          'phaseS': c.phaseS,
          'phasePPred': c.phasePPred,
          'phaseSPred': c.phaseSPred,
        };
        for (final MapEntry(key: on, value: surface) in surfaces.entries) {
          for (final MapEntry(key: token, value: color) in text.entries) {
            expect(
              contrast(color, surface),
              greaterThanOrEqualTo(4.5),
              reason: '$token on $on',
            );
          }
        }
      });

      test('text on a raised surface is at least 4.5:1', () {
        final text = {
          'foreground': c.foreground,
          'mutedForeground': c.mutedForeground,
          'accent': c.accent,
          'phaseP': c.phaseP,
          'phaseS': c.phaseS,
          'phasePPred': c.phasePPred,
          'phaseSPred': c.phaseSPred,
        };
        for (final MapEntry(key: token, value: color) in text.entries) {
          expect(
            contrast(color, c.raised),
            greaterThanOrEqualTo(4.5),
            reason: token,
          );
        }
      });

      test('text on a filled mark is at least 4.5:1', () {
        expect(
          contrast(c.accentForeground, c.accent),
          greaterThanOrEqualTo(4.5),
        );
        expect(contrast(c.background, c.phaseP), greaterThanOrEqualTo(4.5));
        expect(contrast(c.background, c.phaseS), greaterThanOrEqualTo(4.5));
      });

      test('controls and marks are at least 3:1', () {
        final marks = {
          'input': c.input,
          'ring': c.ring,
          'live': c.live,
          'warn': c.warn,
          'danger': c.danger,
          'phaseP': c.phaseP,
          'phaseS': c.phaseS,
          'phasePPred': c.phasePPred,
          'phaseSPred': c.phaseSPred,
          'traceAlt': c.traceAlt,
          'chartModel': c.chartModel,
          'compNs': c.compNs,
          'compEw': c.compEw,
          'compUd': c.compUd,
        };
        for (final MapEntry(key: on, value: surface) in surfaces.entries) {
          for (final MapEntry(key: token, value: color) in marks.entries) {
            expect(
              contrast(color, surface),
              greaterThanOrEqualTo(3),
              reason: '$token on $on',
            );
          }
        }
        expect(contrast(c.trace, c.background), greaterThanOrEqualTo(3));
      });

      test('the four phase colours are four colours', () {
        final phases = [c.phaseP, c.phaseS, c.phasePPred, c.phaseSPred];
        expect(phases.toSet(), hasLength(4));
        for (var i = 0; i < phases.length; i += 1) {
          for (var j = i + 1; j < phases.length; j += 1) {
            expect(
              hueDistance(phases[i], phases[j]),
              greaterThanOrEqualTo(20),
              reason: '$i and $j',
            );
          }
        }
        expect(hue(c.phaseS), inInclusiveRange(250, 300));
      });

      test('red is danger only', () {
        expect(hue(c.danger) < 15 || hue(c.danger) > 345, isTrue);
        for (final (token, color) in [
          ('phaseP', c.phaseP),
          ('phasePPred', c.phasePPred),
          ('phaseSPred', c.phaseSPred),
          ('accent', c.accent),
          ('warn', c.warn),
          ('ok', c.ok),
          ('compNs', c.compNs),
          ('compEw', c.compEw),
          ('compUd', c.compUd),
        ]) {
          expect(hue(color), inInclusiveRange(15, 345), reason: token);
        }
      });

      test('the three components are at least 30 degrees apart', () {
        expect(hueDistance(c.compNs, c.compEw), greaterThanOrEqualTo(30));
        expect(hueDistance(c.compEw, c.compUd), greaterThanOrEqualTo(30));
        expect(hueDistance(c.compNs, c.compUd), greaterThanOrEqualTo(30));
      });

      test('chart grid lines are quieter than the axis, but there', () {
        final grid = contrast(c.chartGrid, c.panel);
        expect(grid, greaterThan(1));
        expect(grid, lessThan(contrast(c.chartAxis, c.panel)));
      });

      test('a theoretical arrival is 3:1 on the plot at its opacity', () {
        for (final color in [c.phasePPred, c.phaseSPred]) {
          final drawn = Color.alphaBlend(
            color.withValues(alpha: c.arrivalOpacity),
            c.background,
          );
          expect(contrast(drawn, c.background), greaterThanOrEqualTo(3));
        }
      });
    });
  }

  test('switching theme never draws a blend of the two', () {
    expect(QnColors.dark.lerp(QnColors.light, 0.4), same(QnColors.dark));
    expect(QnColors.dark.lerp(QnColors.light, 0.6), same(QnColors.light));
  });
}
