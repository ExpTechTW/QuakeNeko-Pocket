/// The one owner of the page's state, for one window.
///
/// The monitor wall and the review desk each have an instance. Widgets read
/// [WorkspaceController.state] and call the actions; nothing else changes the
/// page. The clock is injected because the page's now is the engine's for live
/// data, and a test's in a test.
library;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// Holds a [WorkspaceState] and runs its actions.
class WorkspaceController extends ChangeNotifier {
  /// Starts from [initial]. [now] is the epoch second live windows end at.
  /// [elapsed] is a clock that only runs forward, for telling gestures apart.
  WorkspaceController({
    required WorkspaceState initial,
    required this._now,
    Duration Function()? elapsed,
  }) : _state = initial,
       _elapsed = elapsed ?? _stopwatch();

  static Duration Function() _stopwatch() {
    final watch = Stopwatch()..start();
    return () => watch.elapsed;
  }

  final double Function() _now;
  final Duration Function() _elapsed;
  WorkspaceState _state;
  Duration? _lastWindowMove;
  bool _onePanel = false;

  /// The page as it is.
  WorkspaceState get state => _state;

  /// The clock, epoch seconds.
  double get now => _now();

  /// The edges of the window shown now.
  ({double t0, double t1}) get edges => _state.window.edges(now);

  /// Whether the pane follows now.
  bool get isLive => _state.window is LiveWindow;

  /// Replaces the state with what [change] makes of it. Listeners hear only a
  /// real change.
  void update(WorkspaceState Function(WorkspaceState state) change) {
    final next = _fitPanels(_state, change(_state));
    if (identical(next, _state)) return;
    _state = next;
    notifyListeners();
  }

  /// Whether the screen has room for one open side panel only, as a phone
  /// does: they lie over the waves there, and two leave nothing to see between
  /// them. Opening one then folds the other.
  ///
  /// The shell sets it, after a frame rather than while it builds.
  bool get onePanel => _onePanel;
  set onePanel(bool value) {
    if (_onePanel == value) return;
    _onePanel = value;
    update((s) => s);
  }

  /// [next] with one panel open at most when there is room for one: the one
  /// that was just opened, and the left when both were.
  WorkspaceState _fitPanels(WorkspaceState before, WorkspaceState next) {
    if (!_onePanel || next.left.collapsed || next.eventPanel.collapsed) {
      return next;
    }
    final rightOpened = before.eventPanel.collapsed && !before.left.collapsed;
    return rightOpened
        ? next.setLeft(collapsed: true)
        : next.setEventPanel(collapsed: true);
  }

  /// One part of the state as a listenable of its own.
  ///
  /// For what changes faster than widgets should rebuild: a painter that takes
  /// `slice((s) => s.cursor)` as its repaint signal follows the finger while
  /// the row labels beside it stay as they are.
  ValueListenable<T> slice<T>(T Function(WorkspaceState state) of) =>
      _Slice(this, of);

  // ------------------------------------------------------------------ rows

  /// See [WorkspaceActions.addRows].
  void addRows(Iterable<String> nslcs, {RowKind? kind}) =>
      update((s) => s.addRows(nslcs, kind: kind));

  /// Removes channels.
  void removeRows(Iterable<String> nslcs) => update((s) => s.removeRows(nslcs));

  /// Shows a channel, or takes it away when it is shown.
  void toggleRow(String nslc) => update((s) => s.toggleRows([nslc]));

  /// Takes the channels away when all are shown, else adds the missing.
  void toggleRows(List<String> nslcs) => update((s) => s.toggleRows(nslcs));

  /// Moves a row up (negative) or down.
  void moveRow(String nslc, int delta) => update((s) => s.moveRow(nslc, delta));

  /// Moves a row to [target].
  void reorderRow(String nslc, int target) =>
      update((s) => s.reorderRow(nslc, target));

  /// Draws the named rows as [kind].
  void setKind(Iterable<String> nslcs, RowKind kind) =>
      update((s) => s.setKind(nslcs, kind));

  /// Draws every row as [kind].
  void setAllKind(RowKind kind) => update((s) => s.setAllKind(kind));

  /// Shows exactly the channels of a preset, in its order.
  void applyPreset(Iterable<String> nslcs) =>
      update((s) => s.replaceRows(nslcs));

  /// Shows what a file or a history query brought in. With room for one panel
  /// the folds stay: unfolding the left one would cover what was loaded.
  void showLoaded(List<String> channels, {double? t0, double? t1}) =>
      update((s) {
        final next = s.showLoaded(channels, t0: t0, t1: t1);
        return _onePanel ? next.setLeft(collapsed: s.left.collapsed) : next;
      });

  /// See [WorkspaceActions.enterEventRows].
  void enterEventRows(Iterable<String> nslcs) =>
      update((s) => s.enterEventRows(nslcs));

  /// See [WorkspaceActions.enterEventWindow]. Pushes the window it replaces.
  void enterEventWindow(TimeWindow window) =>
      update((s) => s.enterEventWindow(window, push: true, now: now));

  /// Leaves an opened event: the user's channels and window again.
  void restoreSavedRows() => update((s) => s.restoreSavedRows());

  // ------------------------------------------------------------- selection

  /// Selects a row.
  void select(String nslc, [SelectMode mode = SelectMode.only]) =>
      update((s) => s.select(nslc, mode));

  /// Selects every row.
  void selectAll() => update((s) => s.selectAll());

  /// Selects nothing.
  void clearSelection() => update((s) => s.clearSelection());

  /// Selects the row above.
  void selectPrev() => update((s) => s.selectPrev());

  /// Selects the row below.
  void selectNext() => update((s) => s.selectNext());

  // ---------------------------------------------------------------- window

  /// Shows [window], moved back when it would end in the future.
  void setWindow(TimeWindow window, {bool push = false}) =>
      update((s) => s.setWindow(window, push: push, now: now));

  /// Moves by [fraction] of the span; [panStep] is what the buttons use.
  void pan(double fraction) => update((s) => s.pan(fraction, now));

  /// Multiplies the span; [zoomStep] is what the buttons use.
  void zoom(double factor) => update((s) => s.zoom(factor, now));

  /// The span chosen from the menu.
  void setSpan(double span) => update((s) => s.setSpan(span, now));

  /// Shows a box, its edges in either order.
  void boxZoom(double a, double b) => update((s) => s.boxZoom(a, b, now));

  /// Shows [t] at [at] of the width, keeping the span.
  void goTo(double t, {double at = 0.5}) =>
      update((s) => s.goTo(t, now, at: at));

  /// Follows now again.
  void goLive() => update((s) => s.goLive());

  /// The window before this one.
  void back() => update((s) => s.back());

  /// The live span the settings ask for, once they are known. Nothing happens
  /// when the user has already moved the window from [untouched].
  void seedLiveSpan(double span, {required TimeWindow untouched}) => update(
    (s) => identical(s.window, untouched) && s.window is LiveWindow
        ? s.setWindow(LiveWindow(span))
        : s,
  );

  /// Starts following fingers on a plot. Each gesture is one step for [back],
  /// and one that starts within [gestureGap] of the last continues it.
  WindowGesture beginGesture({required double focal}) =>
      WindowGesture._(this, focal);

  /// A wheel or a trackpad moves the window by [fraction] of its span, on when
  /// positive. [drawnT0] is the left edge on screen, which a live window takes
  /// into the past with it. Live, there is nothing later to move to.
  void wheelPan(double fraction, {required double drawnT0}) {
    final window = _state.window;
    final shift = fraction * window.span;
    if (!shift.isFinite || shift == 0) return;
    if (window is LiveWindow && shift > 0) return;
    final t0 = (window is FixedWindow ? window.t0 : drawnT0) + shift;
    _wheel(FixedWindow(t0, t0 + window.span));
  }

  /// A wheel or a trackpad makes the span [factor] times as long around
  /// [focal], a fraction of the width. A live window stays live.
  void wheelZoom(double factor, {required double focal}) {
    final window = _state.window;
    final span = clampSpan(window.span * factor);
    if (!factor.isFinite || (span - window.span).abs() < 1e-6) return;
    switch (window) {
      case LiveWindow():
        _wheel(LiveWindow(span));
      case FixedWindow(:final t0):
        final from = t0 + focal.clamp(0, 1) * (window.span - span);
        _wheel(FixedWindow(from, from + span));
    }
  }

  /// One burst of a wheel is one step for [back].
  void _wheel(TimeWindow window) => setWindow(window, push: _pushesWindow());

  bool _pushesWindow() {
    final at = _elapsed();
    final last = _lastWindowMove;
    _lastWindowMove = at;
    return last == null || at - last > gestureGap;
  }

  // ---------------------------------------------------------------- filter

  /// Filters the waves.
  void setFilter(WaveFilter filter) => update((s) => s.setFilter(filter));

  /// The filter off, or the last one on.
  void toggleFilter() => update((s) => s.toggleFilter());

  // ---------------------------------------------------------------- panels

  /// Arms the next tap to pick [phase]; null disarms.
  void setArmed(PickPhase? phase) => update((s) => s.setArmed(phase));

  /// The left panel's tab or fold.
  void setLeft({LeftTab? tab, bool? collapsed}) =>
      update((s) => s.setLeft(tab: tab, collapsed: collapsed));

  /// The right column's fold, tab, or section folds.
  void setEventPanel({
    RightTab? tab,
    bool? collapsed,
    Map<EventSection, bool> open = const {},
  }) => update(
    (s) => s.setEventPanel(tab: tab, collapsed: collapsed, open: open),
  );

  /// The map's legend, per map mode.
  void setMapLegend({bool? locate, bool? intensity}) =>
      update((s) => s.setMapLegend(locate: locate, intensity: intensity));

  /// The left panel's width.
  void setLeftWidth(double width) => update((s) => s.setLeftWidth(width));

  /// The right column's width.
  void setRightWidth(double width) => update((s) => s.setRightWidth(width));

  /// Changes the helicorder.
  void updateHeli(HeliState Function(HeliState heli) change) =>
      update((s) => s.updateHeli(change));

  /// The crosshair; null hides it.
  void setCursor(Cursor? cursor) => update((s) => s.setCursor(cursor));

  /// The selected pick; null selects none.
  void setSelectedPick(String? id) => update((s) => s.setSelectedPick(id));

  /// The log has been read up to [count] lines.
  void setLogSeen(int count) => update((s) => s.setLogSeen(count));

  /// The listed automatic events have been seen.
  void markAutoSeen(Iterable<AutoEventItem> items) =>
      update((s) => s.markAutoSeen(items));

  // ---------------------------------------------------------------- modals

  /// Opens a modal, unless one is open.
  void openModal(WorkspaceModal modal) => update((s) => s.openModal(modal));

  /// Closes the open modal.
  void closeModal() => update((s) => s.closeModal());

  /// Asks how to use response files, now or once the open modal closes.
  void askResponses(Iterable<String> paths) =>
      update((s) => s.askResponses(paths));

  // ------------------------------------------------------- one-shot requests

  /// Flies the map to a point.
  void focusMap(({double lat, double lon})? at) =>
      update((s) => s.focusMap(at));

  /// Returns the map to where it starts.
  void resetMapFocus() => update((s) => s.resetMapFocus());

  /// Shows the map, and flies there when told where.
  void showOnMap([({double lat, double lon})? at]) =>
      update((s) => s.showOnMap(at));

  /// Unfolds an inspector section and scrolls to it.
  void revealSection(EventSection section) =>
      update((s) => s.revealSection(section));

  /// The inspector has scrolled for request [seq].
  void clearReveal(int seq) => update((s) => s.clearReveal(seq));

  /// The desk's layout for an automatic pick. With room for one panel it is
  /// the location section, where the result comes.
  void showAutoPickLayout() => update((s) {
    final next = s.showAutoPickLayout();
    return _onePanel ? next.setLeft(collapsed: true) : next;
  });

  /// The desk's layout for an event handed to it. With room for one panel it is
  /// the data tab, which shows the event's scope being fetched.
  void showHandOffLayout() => update((s) {
    final next = s.showHandOffLayout();
    return _onePanel ? next.setEventPanel(collapsed: true) : next;
  });
}

/// One gesture on a plot: fingers that drag it, scale it, or both.
///
/// Positions are fractions of the plot's width, so the gesture knows nothing of
/// pixels. The time that was under the fingers when they landed stays there.
final class WindowGesture {
  WindowGesture._(this._controller, double focal)
    : _span = _controller.state.window.span,
      _startedOn = _controller.state.window {
    _anchor = _controller.edges.t0 + focal * _span;
  }

  final WorkspaceController _controller;
  final double _span;
  final TimeWindow _startedOn;
  late final double _anchor;
  bool _moved = false;

  /// The fingers are at [focal] now.
  ///
  /// A drag can take a live window into the past, which fixes it, but never
  /// later. While it lasts it may show time after now, so that the plot does
  /// not slip from under the finger.
  void dragTo(double focal) {
    if (!focal.isFinite) return;
    _move(
      (s, push) =>
          s.dragTo(_anchor - focal * _span, _span, _controller.now, push: push),
    );
  }

  /// Two fingers scale the plot by [scale], over 1 zooming in, around [focal].
  ///
  /// A live window stays live with its right edge at now.
  void scaleTo(double scale, double focal) {
    if (!(scale > 0) || !scale.isFinite || !focal.isFinite) return;
    final span = clampSpan(_span / scale);
    _move((s, push) {
      if (s.window is LiveWindow) {
        return s.setWindow(LiveWindow(span), push: push);
      }
      final t0 = _anchor - focal * span;
      return s.setWindow(
        FixedWindow(t0, t0 + span),
        push: push,
        now: _controller.now,
      );
    });
  }

  /// The fingers are up: the window no longer ends in the future.
  void end() {
    if (_moved) _controller.update((s) => s.settleDrag(_controller.now));
  }

  /// The gesture turned out to be something else: the window it started from.
  void cancel() {
    if (!_moved) return;
    _controller.update((s) => s.setWindow(_startedOn));
  }

  void _move(WorkspaceState Function(WorkspaceState state, bool push) change) {
    _controller.update((s) {
      final first = !_moved;
      // Asked without a push first: a move that changes nothing must not use
      // up the gesture's one history entry.
      final next = change(s, false);
      if (identical(next, s)) return s;
      _moved = true;
      final fresh = _controller._pushesWindow();
      return first && fresh ? change(s, true) : next;
    });
  }
}

/// Tells its listeners only when its own part of the state changed.
final class _Slice<T> extends ChangeNotifier implements ValueListenable<T> {
  _Slice(this._controller, this._of);

  final WorkspaceController _controller;
  final T Function(WorkspaceState state) _of;
  late T _last;

  @override
  T get value => _of(_controller.state);

  @override
  void addListener(VoidCallback listener) {
    if (!hasListeners) {
      _last = value;
      _controller.addListener(_check);
    }
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    if (!hasListeners) _controller.removeListener(_check);
  }

  void _check() {
    final next = value;
    if (next == _last) return;
    _last = next;
    notifyListeners();
  }
}
