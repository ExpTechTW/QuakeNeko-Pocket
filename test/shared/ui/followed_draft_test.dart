import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/ui/followed_draft.dart';

void main() {
  group('following', () {
    test('starts at the outside value, or the initial draft without one', () {
      expect(initialDraft('12').draft, '12');
      expect(initialDraft<String>(null, () => 'init').draft, 'init');
      expect(initialDraft('12', () => 'init').draft, '12');
      expect(() => initialDraft<String>(null), throwsArgumentError);
    });

    test('takes every new outside value while nobody edits', () {
      var state = initialDraft(1);
      for (final value in [2, 3, 3, 7]) {
        state = seeDraft(state, value);
        expect(state.draft, value);
        expect(state.dirty, isFalse);
      }
    });

    test('returns the same state when the outside value did not change', () {
      final state = initialDraft('a');
      expect(seeDraft(state, 'a'), same(state));
      final nan = initialDraft(double.nan);
      expect(seeDraft(nan, double.nan), same(nan));
    });

    test('keeps what it shows while there is nothing to follow', () {
      var state = initialDraft<int>(null, () => 600);
      expect(state = seeDraft(state, null), isNotNull);
      expect(state.draft, 600);
      state = seeDraft(state, 1800);
      expect(state.draft, 1800);
      state = seeDraft(state, null);
      expect(state.draft, 1800);
      state = seeDraft(state, 300);
      expect(state.draft, 300);
    });
  });

  group('editing', () {
    test('a change outside does not overwrite the draft', () {
      var state = editDraft(editDraft(initialDraft('-60'), '-5'), '-5.');
      expect(seeDraft(state, '-60').draft, '-5.');
      state = seeDraft(state, '-6');
      expect(state.draft, '-5.');
      expect(state.dirty, isTrue);
      state = editDraft(state, '-5.5');
      expect(seeDraft(state, '-7').draft, '-5.5');
    });

    test('the same text again changes nothing', () {
      final state = editDraft(initialDraft('a'), 'b');
      expect(editDraft(state, 'b'), same(state));
    });

    test('an edit to the value it already shows still guards it', () {
      final state = seeDraft(editDraft(initialDraft('12'), '12'), '13');
      expect(state.dirty, isTrue);
      expect(state.draft, '12');
    });
  });

  group('commit', () {
    test('keeps the typed draft until the outside value changes', () {
      var state = commitDraft(editDraft(initialDraft(1000), 2000));
      expect(state.edit, isNull);
      // The round trip is not back yet: no flash of the old value.
      state = seeDraft(state, 1000);
      expect(state.draft, 2000);
      expect(state.dirty, isFalse);
      // It is back, maybe clamped.
      state = seeDraft(state, 1990);
      expect(state.draft, 1990);
      state = seeDraft(state, 2500);
      expect(state.draft, 2500);
    });

    test('follows at once when the outside value moved during the edit', () {
      var state = editDraft(initialDraft('2'), '1');
      state = editDraft(seeDraft(state, '1'), '1.2');
      state = seeDraft(state, '1.25');
      expect(state.draft, '1.2');
      state = commitDraft(state);
      expect(state.draft, '1.25');
      expect(seeDraft(state, '1.25').draft, '1.25');
    });

    test('a value that moved to nothing keeps the typed draft', () {
      final state = commitDraft(seeDraft(editDraft(initialDraft(5), 9), null));
      expect(seeDraft(state, null).draft, 9);
      expect(seeDraft(state, 4).draft, 4);
    });

    test('does nothing without an edit', () {
      final state = initialDraft('x');
      expect(commitDraft(state), same(state));
    });
  });

  group('cancel', () {
    test('shows the outside value now', () {
      var state = seeDraft(editDraft(initialDraft('-60'), '-5.5'), '-6');
      state = cancelDraft(state);
      expect(state.draft, '-6');
      expect(state.edit, isNull);
      expect(seeDraft(state, '-8').draft, '-8');
    });

    test('drops a committed draft that is still waiting', () {
      final state = commitDraft(editDraft(initialDraft('2'), '2.0'));
      expect(seeDraft(state, '2').draft, '2.0');
      expect(cancelDraft(state).draft, '2');
    });

    test('goes back to the draft from before the edit with no value', () {
      final state = editDraft(initialDraft<int>(null, () => 600), 1800);
      expect(cancelDraft(state).draft, 600);
    });

    test('returns the same state when it already follows', () {
      final state = initialDraft('x');
      expect(cancelDraft(state), same(state));
    });
  });
}
