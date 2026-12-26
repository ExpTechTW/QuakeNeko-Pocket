/// One part of a value that is replaced as a whole, as its own listenable.
library;

import 'package:flutter/foundation.dart';

/// Reads [T] out of the owner's current state [S], and tells its listeners only
/// when that part changed.
///
/// Parts keep their identity while they are equal, so this costs nothing for an
/// unchanged list of a thousand stations. Only a part that is another object is
/// compared by value: the engine's first settings often say what the app
/// started with.
final class Slice<S, T> extends ChangeNotifier implements ValueListenable<T> {
  /// [state] is the owner's current state; [select] must return a part of it.
  Slice(this._state, this._select);

  final S Function() _state;
  final T Function(S state) _select;

  @override
  T get value => _select(_state());

  /// Whether this part differs between the two states.
  bool changed(S before, S after) {
    final old = _select(before);
    final next = _select(after);
    return !identical(old, next) && old != next;
  }

  /// Tells the listeners. The owner calls it once its state is replaced.
  void tell() => notifyListeners();
}
