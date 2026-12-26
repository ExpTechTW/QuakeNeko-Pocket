/// Keeps the monitor wall's layout in the engine's store.
///
/// The window draws at once, loads the `workspace` section when the engine's
/// first settings view is in, and from then on saves each change a second after
/// the last one. The review desk has no layout sync: it starts the same way
/// every time.
///
/// Another writer can replace the section: a settings import. No notice carries
/// its content, only a newer revision. The window then loads it again and drops
/// a change still waiting to be saved, which would put the old layout back.
/// Every save also names the revision it was made on, and the engine refuses
/// one that is out of date.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_layout.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// How long the window waits after a change before it saves the layout.
const Duration layoutSaveDelay = Duration(seconds: 1);

/// The `workspace` section, and the revision it was read at.
typedef StoredLayout = ({Object? doc, int revision});

/// The engine refused a save: the section has changed since.
class StaleLayoutException implements Exception {
  /// Thrown by the injected save function.
  const StaleLayoutException();
}

/// Loads and saves one [WorkspaceController]'s layout until it is stopped.
class LayoutSync {
  /// [views] fires when a new settings view is in, and [revision] is that
  /// view's `workspace` revision, null before the first one. [load] reads the
  /// section. [save] writes it over the given revision and returns the new one,
  /// or throws [StaleLayoutException].
  LayoutSync({
    required WorkspaceController controller,
    required this._views,
    required this._revision,
    required this._load,
    required this._save,
    this._delay = layoutSaveDelay,
  }) : _controller = controller,
       _first = controller.state,
       _previous = controller.state,
       _liveSpan = switch (controller.state.window) {
         LiveWindow(:final span) => span,
         FixedWindow() => defaultLiveSpanS,
       } {
    controller.addListener(_onPage);
    _views.addListener(_onView);
    _onView();
  }

  final WorkspaceController _controller;
  final Listenable _views;
  final int? Function() _revision;
  final Future<StoredLayout> Function() _load;
  final Future<int> Function(Map<String, Object?> doc, int baseRevision) _save;
  final Duration _delay;

  /// What the window drew first. A slice that is still this one has not been
  /// touched by the user, so the stored one may replace it.
  final WorkspaceState _first;
  WorkspaceState _previous;
  double _liveSpan;

  bool _loaded = false;
  bool _loading = false;
  bool _stopped = false;
  Timer? _timer;

  /// Revision of the window's last load or save.
  int _known = 0;

  /// A save is on its way; its reply carries a newer revision.
  bool _saving = false;

  /// A change came while a save was on its way.
  bool _saveAfter = false;

  /// Imports that hold the saves.
  int _held = 0;

  /// A change made while saves were held.
  bool _dirty = false;

  /// A reload was asked for while one was on its way.
  bool _reloadAgain = false;

  /// The window is taking the store's layout, which is no change of the user's.
  bool _replacing = false;

  /// Holds the saves while a settings import from this app runs. Call the
  /// result once, with whether the import wrote the layout: the store's layout
  /// is then loaded, otherwise a change made meanwhile is saved as usual.
  void Function({required bool imported}) holdForImport() {
    _held += 1;
    if (_timer != null) {
      _cancelTimer();
      _dirty = true;
    }
    var released = false;
    return ({required imported}) {
      if (released) return;
      released = true;
      _held -= 1;
      if (imported) {
        // Before the first load there is nothing to load again: it will read
        // the imported layout.
        _loaded ? unawaited(_reload()) : _dropChange();
      } else if (_dirty && _held == 0) {
        _schedule();
      }
    };
  }

  /// Saves a change that is still waiting, now. For when the app goes to the
  /// background and may not come back.
  void flush() {
    if (_timer == null) return;
    _cancelTimer();
    unawaited(_write());
  }

  /// Stops, saving a change that is still waiting.
  void stop() {
    if (_stopped) return;
    flush();
    _stopped = true;
    _controller.removeListener(_onPage);
    _views.removeListener(_onView);
  }

  void _onPage() {
    final next = _controller.state;
    var changed =
        !identical(next.savedRows, _previous.savedRows) ||
        LayoutSlice.values.any((s) => !identical(s.of(next), s.of(_previous)));
    if (next.window case LiveWindow(:final span) when span != _liveSpan) {
      _liveSpan = span;
      changed = true;
    }
    _previous = next;
    if (changed && !_replacing) _schedule();
  }

  void _onView() {
    if (!_loaded && !_loading && !_stopped && _revision() != null) {
      unawaited(_firstLoad());
    }
    _check();
  }

  void _schedule() {
    if (!_loaded || _stopped) return;
    if (_held > 0) {
      _dirty = true;
      return;
    }
    _timer?.cancel();
    _timer = Timer(_delay, () {
      _timer = null;
      unawaited(_write());
    });
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _dropChange() {
    _cancelTimer();
    _dirty = false;
    _saveAfter = false;
  }

  /// One save at a time: the next one is made on the revision this one gets.
  Future<void> _write() async {
    _dirty = false;
    if (_saving) {
      _saveAfter = true;
      return;
    }
    _saveAfter = false;
    _saving = true;
    try {
      _learn(await _save(layoutDoc(_controller.state, _liveSpan), _known));
    } on StaleLayoutException {
      _saving = false;
      Log.info('workspace: layout replaced by another writer, loading it');
      return _reload();
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'workspace: save failed');
    }
    _saving = false;
    if (_saveAfter) return _write();
    _check();
  }

  Future<void> _firstLoad() async {
    _loading = true;
    final StoredLayout stored;
    try {
      stored = await _load();
    } catch (error, stackTrace) {
      // Tried again with the next view.
      _loading = false;
      Log.handle(error, stackTrace, 'workspace: load failed');
      return;
    }
    _loading = false;
    if (_stopped) return;
    final layout = readLayout(stored.doc, _first);
    final current = _controller.state;
    _controller.update(
      (s) => withLayout(s, layout, [
        for (final slice in LayoutSlice.values)
          if (identical(slice.of(current), slice.of(_first))) slice,
      ]),
    );
    _loaded = true;
    _learn(stored.revision);
    if (!_sameLayout(_controller.state, layout)) _schedule();
    _check();
  }

  /// Takes the store's layout into every slice, dropping a change not saved.
  Future<void> _reload() async {
    if (_stopped) return;
    _dropChange();
    if (_loading) {
      _reloadAgain = true;
      return;
    }
    _loading = true;
    _reloadAgain = false;
    final StoredLayout stored;
    try {
      stored = await _load();
    } catch (error, stackTrace) {
      // Tried again with the next view, whose revision is still newer.
      _loading = false;
      Log.handle(error, stackTrace, 'workspace: load failed');
      if (_reloadAgain) return _reload();
      return;
    }
    _loading = false;
    if (_stopped) return;
    _dropChange();
    _replacing = true;
    try {
      _controller.update((s) => withLayout(s, readLayout(stored.doc, _first)));
    } finally {
      _replacing = false;
    }
    _learn(stored.revision);
    if (_reloadAgain) return _reload();
    _check();
  }

  void _learn(int revision) {
    if (revision > _known) _known = revision;
  }

  void _check() {
    if (!_loaded || _loading || _stopped || _saving) return;
    if ((_revision() ?? 0) > _known) unawaited(_reload());
  }

  bool _sameLayout(WorkspaceState a, WorkspaceState b) =>
      jsonEncode(layoutDoc(a, 0)) == jsonEncode(layoutDoc(b, 0));
}
