/// Every way to the review desk and out of it, with the question about unsaved
/// changes in between.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/display/event_list.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/features/review/domain/review_open.dart';
import 'package:quakeneko_pocket/features/review/domain/unsaved.dart';

/// What was asked of the desk.
@immutable
sealed class DeskRequest {
  const DeskRequest();
}

/// To show it as it is, or an empty one.
final class OpenDeskRequest extends DeskRequest {
  /// The menu's 開啟審閱台.
  const OpenDeskRequest();
}

/// To load an event.
final class ReviewEventRequest extends DeskRequest {
  /// The event [ref] names.
  const ReviewEventRequest(this.ref);

  /// Which one.
  final ReviewRef ref;

  @override
  bool operator ==(Object other) =>
      other is ReviewEventRequest && other.ref == ref;

  @override
  int get hashCode => ref.hashCode;
}

/// To load a time range on a new desk.
final class DeskRangeRequest extends DeskRequest {
  /// [t0]–[t1], epoch seconds.
  const DeskRangeRequest(this.t0, this.t1);

  /// Left edge.
  final double t0;

  /// Right edge.
  final double t1;

  @override
  bool operator ==(Object other) =>
      other is DeskRangeRequest && other.t0 == t0 && other.t1 == t1;

  @override
  int get hashCode => Object.hash(t0, t1);
}

/// To close it.
final class CloseDeskRequest extends DeskRequest {
  /// The desk page's 關閉審閱台.
  const CloseDeskRequest();
}

/// Where a request stands.
enum HandoffStep {
  /// Nothing was asked for, or it is done.
  idle,

  /// The desk opens, takes the event over, or closes.
  opening,

  /// The user is asked about unsaved changes.
  asking,

  /// The changes are being saved; the request follows once none is left.
  saving,

  /// The engine refused.
  failed,
}

/// A request and where it stands.
@immutable
final class HandoffState {
  const HandoffState._(
    this.step, {
    this.request,
    this.unsaved = const [],
    this.error,
  });

  /// Nothing to do.
  static const HandoffState idle = HandoffState._(HandoffStep.idle);

  /// Where it stands.
  final HandoffStep step;

  /// What was asked for; null when [step] is idle.
  final DeskRequest? request;

  /// The numbers of the events with unsaved changes, as they were asked about:
  /// the saves clear them one by one while the question still shows them.
  final List<int> unsaved;

  /// What the engine said when [step] is failed.
  final Object? error;
}

/// Opens, hands over and closes the desk of a [DeskHost].
///
/// The latest request wins. It shows no page itself: the app passes what does,
/// and a `ReviewHandoffPrompts` draws the questions.
final class ReviewHandoff extends ValueNotifier<HandoffState> {
  /// Over [_host]. [_show] brings the desk's page to the front, [_hide] leaves
  /// it.
  ReviewHandoff(this._host, {required this._show, required this._hide})
    : super(HandoffState.idle);

  final DeskHost _host;
  final VoidCallback _show;
  final VoidCallback _hide;
  int _turn = 0;
  bool _disposed = false;
  VoidCallback? _unwatch;

  /// Shows the desk: the open one as it is, or a new one.
  void openDesk() => _ask(const OpenDeskRequest());

  /// Loads the event [ref] names, with its waveforms.
  void review(ReviewRef ref) => _ask(ReviewEventRequest(ref));

  /// Loads [t0]–[t1] on a new desk.
  void openRange(double t0, double t1) => _ask(DeskRangeRequest(t0, t1));

  /// Loads the event on show in [from] or, for one that names no file, no
  /// automatic event and no catalogue earthquake, the range around it. Does
  /// nothing before the engine has sent its event.
  void reviewOpenEvent(WindowScope from) {
    final event = from.session.state.event;
    if (event != null) reviewView(event, from);
  }

  /// Like [reviewOpenEvent] for [event], on the page of [from].
  void reviewView(EventView event, WindowScope from) {
    if (reviewRefOfView(event) case final ref?) return review(ref);
    final (:t0, :t1) = manualRange(
      event.origin?.time,
      from.workspace.state.window,
      from.now,
    );
    openRange(t0, t1);
  }

  /// Closes the desk and its engine.
  void close() => _ask(const CloseDeskRequest());

  /// 儲存後繼續: saves every event with changes, then does what was asked.
  void saveAndContinue() {
    final request = value.request;
    if (value.step != HandoffStep.asking || request == null) return;
    final desk = _host.desk;
    final event = desk?.session.state.event;
    if (desk == null || event == null) {
      unawaited(_attempt(request));
      return;
    }
    value = HandoffState._(
      HandoffStep.saving,
      request: request,
      unsaved: value.unsaved,
    );
    _watch(desk);
    unawaited(desk.events.sequence(saveCommands(event)));
  }

  /// 捨棄: does what was asked at once.
  void discard() {
    final request = value.request;
    if (value.step != HandoffStep.asking || request == null) return;
    unawaited(_attempt(request, discard: true));
  }

  /// Asks the engine again after a failure.
  void retry() {
    final request = value.request;
    if (value.step != HandoffStep.failed || request == null) return;
    unawaited(_attempt(request));
  }

  /// Drops the question or the failure. Saves already sent go on; what was
  /// asked for is not done.
  void cancel() {
    if (value.step == HandoffStep.opening) return;
    _stopWatching();
    value = HandoffState.idle;
  }

  @override
  void dispose() {
    _disposed = true;
    _stopWatching();
    super.dispose();
  }

  void _ask(DeskRequest request) {
    // A second tap while the desk opens is the same wish, not another load.
    if (value.step == HandoffStep.opening && value.request == request) return;
    unawaited(_attempt(request));
  }

  Future<void> _attempt(DeskRequest request, {bool discard = false}) async {
    _stopWatching();
    final turn = _turn += 1;
    value = HandoffState._(HandoffStep.opening, request: request);
    try {
      switch (request) {
        case OpenDeskRequest():
          await _host.open();
        case ReviewEventRequest(:final ref):
          await _host.review(ref, discard: discard);
        case DeskRangeRequest(:final t0, :final t1):
          await _host.openRange(t0, t1, discard: discard);
        case CloseDeskRequest():
          await _host.close(discard: discard);
      }
    } on DeskUnsavedException {
      if (_disposed || turn != _turn) return;
      value = HandoffState._(
        HandoffStep.asking,
        request: request,
        unsaved: dirtyNumbers(_host.desk?.session.state.event),
      );
      return;
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'the review desk did not follow');
      if (_disposed || turn != _turn) return;
      value = HandoffState._(
        HandoffStep.failed,
        request: request,
        error: error,
      );
      return;
    }
    if (_disposed || turn != _turn) return;
    value = HandoffState.idle;
    request is CloseDeskRequest ? _hide() : _show();
  }

  /// Goes on once the desk has nothing unsaved, or is gone.
  void _watch(WindowScope desk) {
    final event = desk.session.event;
    void check() {
      final request = value.request;
      if (request == null) return;
      if (identical(_host.desk, desk) && _host.hasUnsaved) return;
      unawaited(_attempt(request));
    }

    event.addListener(check);
    _host.addListener(check);
    _unwatch = () {
      event.removeListener(check);
      _host.removeListener(check);
    };
  }

  void _stopWatching() {
    _unwatch?.call();
    _unwatch = null;
  }
}
