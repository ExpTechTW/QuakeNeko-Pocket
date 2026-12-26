import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/app/keys/key_rules.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/core/keys/key_bindings.dart';
import 'package:quakeneko_pocket/core/keys/key_stroke.dart';

/// [key] as the desktop's `wave/keys.test.ts` writes it.
WaveKey? wave(
  String key, {
  bool mod = false,
  bool shift = false,
  bool alt = false,
}) => waveKeyOf(KeyStroke(key, mod: mod, shift: shift, alt: alt));

Matcher pan(double by) =>
    isA<PanKey>().having((k) => k.fraction, 'fraction', by);
Matcher zoom(double by) => isA<ZoomKey>().having((k) => k.factor, 'factor', by);
Matcher view(RowKind kind) =>
    isA<ViewKey>().having((k) => k.kind, 'kind', kind);
Matcher does(WaveKeyCommand command) =>
    isA<CommandKey>().having((k) => k.command, 'command', command);
Matcher place(PickPhase phase) =>
    isA<PlaceKey>().having((k) => k.phase, 'phase', phase);
Matcher nudge(double by) =>
    isA<NudgeKey>().having((k) => k.seconds, 'seconds', by);

void main() {
  group('the wave pane', () {
    test('moves and zooms the time window', () {
      expect(wave('ArrowLeft'), pan(-0.2));
      expect(wave('ArrowRight'), pan(0.2));
      expect(wave('='), zoom(0.5));
      expect(wave('+', shift: true), zoom(0.5));
      expect(wave('-'), zoom(2));
      expect(wave('End'), does(WaveKeyCommand.live));
      expect(wave('ArrowLeft', alt: true), isNull);
      expect(wave('ArrowLeft', shift: true), isNull);
    });

    test('goes back with Backspace and never deletes with it', () {
      expect(wave('Backspace'), does(WaveKeyCommand.back));
      expect(wave('x'), does(WaveKeyCommand.delete));
      expect(wave('x', shift: true), does(WaveKeyCommand.delete));
      expect(wave('Delete'), does(WaveKeyCommand.delete));
    });

    test('keeps S for the S pick among the view keys', () {
      expect(wave('w'), view(RowKind.wave));
      expect(wave(','), view(RowKind.wave));
      expect(wave('.'), view(RowKind.spectra));
      expect(wave('g'), view(RowKind.spectrogram));
      expect(wave('/'), view(RowKind.spectrogram));
      expect(wave('o', shift: true), view(RowKind.particleMotion));
      expect(wave(';'), view(RowKind.particleMotion));
      expect(wave('s'), place(PickPhase.s));
      expect(wave('p'), place(PickPhase.p));
      expect(wave('f'), does(WaveKeyCommand.filter));
    });

    test('edits the selected pick', () {
      expect(wave('['), nudge(-0.05));
      expect(wave('}', shift: true), nudge(0.2));
      expect(wave('4'), isA<WeightKey>().having((k) => k.weight, 'weight', 4));
      expect(wave('5'), isNull);
      expect(
        wave('n'),
        isA<PolarityKey>().having(
          (k) => k.polarity,
          'polarity',
          Polarity.unknown,
        ),
      );
      expect(wave('a'), does(WaveKeyCommand.associate));
      expect(wave('u'), does(WaveKeyCommand.unassociate));
    });

    test('takes no letter with a modifier but the one that selects all', () {
      expect(wave('a', mod: true), does(WaveKeyCommand.selectAll));
      expect(wave('a', mod: true, shift: true), isNull);
      expect(wave('p', mod: true), isNull);
      expect(wave('p', alt: true), isNull);
    });
  });

  test('the global keys need ⌘ or Ctrl, and Esc needs nothing', () {
    WindowKey? of(String key, {bool shift = false, bool mod = true}) =>
        windowKeyOf(KeyStroke(key, mod: mod, shift: shift));

    expect(of('z'), WindowKey.undo);
    expect(of('z', shift: true), WindowKey.redo);
    expect(of('y'), WindowKey.redo);
    expect(of('s'), WindowKey.save);
    expect(of('n'), WindowKey.newEvent);
    expect(of('g'), WindowKey.goTo);
    expect(of(','), WindowKey.settings);
    expect(of('?', mod: false, shift: true), WindowKey.shortcuts);
    expect(of('s', mod: false), isNull);
    expect(of('s', shift: true), isNull);
    expect(of('Escape', mod: false), WindowKey.escape);
    expect(
      windowKeyOf(const KeyStroke('Escape', alt: true, shift: true)),
      WindowKey.escape,
    );
  });

  test('the helicorder scrolls and goes to now', () {
    expect(
      helicorderKeyOf(const KeyStroke('ArrowLeft')),
      HelicorderKey.earlier,
    );
    expect(helicorderKeyOf(const KeyStroke('ArrowRight')), HelicorderKey.later);
    expect(helicorderKeyOf(const KeyStroke('End')), HelicorderKey.now);
    expect(helicorderKeyOf(const KeyStroke('End', mod: true)), isNull);
  });

  test('a changed key takes the place of the ones it had', () {
    final overrides = KeyOverrides.none
        .withCombo(KeyBinding.goTo, const KeyCombo(key: 'j', mod: true))
        .withCombo(KeyBinding.pickP, const KeyCombo(key: 'q'))
        .withCombo(KeyBinding.helicorderNow, const KeyCombo(key: 'Home'));
    expect(windowKeyOf(const KeyStroke('g', mod: true), overrides), isNull);
    expect(
      windowKeyOf(const KeyStroke('j', mod: true), overrides),
      WindowKey.goTo,
    );
    expect(waveKeyOf(const KeyStroke('p'), overrides), isNull);
    expect(waveKeyOf(const KeyStroke('q'), overrides), place(PickPhase.p));
    // A letter the user chose is that letter, not the one with Shift.
    expect(waveKeyOf(const KeyStroke('q', shift: true), overrides), isNull);
    expect(helicorderKeyOf(const KeyStroke('End'), overrides), isNull);
    expect(
      helicorderKeyOf(const KeyStroke('Home'), overrides),
      HelicorderKey.now,
    );
  });
}
