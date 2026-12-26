/// A draft that follows an outside value until the user edits it: the text of
/// an input whose value lives elsewhere (a setting, the window, a parent).
///
/// - Following, the draft is the outside value.
/// - [editDraft] starts an edit: the draft is what the user typed, and a
///   change outside does not overwrite it.
/// - [commitDraft] ends the edit. If the outside value moved meanwhile, the
///   draft follows it now; otherwise it keeps what was typed until the outside
///   value next changes. The committed value makes a round trip through the
///   engine, and showing the old one until it is back reads as a refusal.
/// - [cancelDraft] ends the edit and shows the outside value now.
///
/// An outside value of null means there is nothing to follow: the draft keeps
/// what it shows.
library;

import 'package:flutter/foundation.dart';

/// Where an edit began.
@immutable
class DraftEdit<T extends Object> {
  /// An edit of [before] while the outside value was [base].
  const DraftEdit({required this.base, required this.before});

  /// The outside value when the edit began.
  final T? base;

  /// The draft when the edit began.
  final T before;
}

/// The state between two edits.
@immutable
class DraftState<T extends Object> {
  /// A state. Start with [initialDraft].
  const DraftState({required this.seen, required this.draft, this.edit});

  /// The outside value last seen; null when there was none.
  final T? seen;

  /// What the input shows.
  final T draft;

  /// Where the edit began, or null while the draft follows.
  final DraftEdit<T>? edit;

  /// Whether the user has typed since the draft last followed.
  bool get dirty => edit != null;
}

/// The first state: [value], or [initial] when there is none.
DraftState<T> initialDraft<T extends Object>(
  T? value, [
  T Function()? initial,
]) {
  if (value != null) return DraftState(seen: value, draft: value);
  if (initial == null) {
    throw ArgumentError('no value to follow and no initial draft');
  }
  return DraftState(seen: null, draft: initial());
}

/// The outside value is [value] now. Returns [state] itself when it was
/// already.
DraftState<T> seeDraft<T extends Object>(DraftState<T> state, T? value) {
  if (_same(state.seen, value)) return state;
  return DraftState(
    seen: value,
    draft: state.dirty ? state.draft : value ?? state.draft,
    edit: state.edit,
  );
}

/// The user changed the input to [next].
DraftState<T> editDraft<T extends Object>(DraftState<T> state, T next) {
  if (state.dirty && _same(state.draft, next)) return state;
  return DraftState(
    seen: state.seen,
    draft: next,
    edit: state.edit ?? DraftEdit(base: state.seen, before: state.draft),
  );
}

/// The edit is handed over.
DraftState<T> commitDraft<T extends Object>(DraftState<T> state) {
  final edit = state.edit;
  if (edit == null) return state;
  final moved = !_same(state.seen, edit.base);
  return DraftState(
    seen: state.seen,
    draft: moved ? state.seen ?? state.draft : state.draft,
  );
}

/// The edit is dropped; with nothing to follow, the draft from before it.
DraftState<T> cancelDraft<T extends Object>(DraftState<T> state) {
  final draft = state.seen ?? state.edit?.before ?? state.draft;
  if (!state.dirty && _same(state.draft, draft)) return state;
  return DraftState(seen: state.seen, draft: draft);
}

/// Equal, or both NaN: an outside value that is NaN twice did not change.
bool _same(Object? a, Object? b) =>
    a == b || (a is double && b is double && a.isNaN && b.isNaN);
