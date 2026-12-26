/// One helicorder page: what it shows, and the engine viewport behind it.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/frame/frame_store.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/helicorder/domain/helicorder.dart';

/// Changes closer together than this are sent as one.
const Duration _settle = Duration(milliseconds: 80);

/// The state of a helicorder page over [WindowScope].
///
/// It has a view of its own: looking at a day of one channel must not move the
/// waves of the page under it. The view starts from the window's last one and
/// gives back what the user chose, so the next page opens the same way; the
/// scroll is not kept, and every page starts at now.
///
/// Tells its listeners when the view changes. The frame, the finger and the
/// mark change more often and are told on their own.
class HelicorderController extends ChangeNotifier {
  /// The page of [channel], or of the channel shown last.
  HelicorderController(this.scope, {String? channel}) {
    final last = scope.workspace.state.heli;
    _view = last.copyWith(
      nslc: channel ?? last.nslc ?? defaultChannel(_stations.value),
      follow: false,
      end: null,
    );
    _align();
    _stations.addListener(_onStations);
    scope.session.mseed.addListener(_onLoaded);
    scope.session.history.addListener(_onLoaded);
    _settings.addListener(_schedule);
    scope.frames.helicorder.addListener(_onFrame);
  }

  /// The window the page is over.
  final WindowScope scope;

  static int _pages = 0;

  final ValueNotifier<QnfrFrame?> _frame = ValueNotifier(null);
  late HeliState _view;
  // A viewport per channel. A frame says whose it is only by its viewport, and
  // one still on its way must not be drawn under the next channel's name.
  String _id = '$helicorderId-${++_pages}';
  HelicorderSpec? _sent;
  Timer? _timer;
  double _width = 0;
  double _pixelRatio = 1;
  bool _aligned = false;

  EngineWindow get _window => scope.window;

  ValueListenable<List<Station>> get _stations => scope.session.stations;

  late final Listenable _settings = Listenable.merge([
    scope.config.display,
    scope.config.channelOverrides,
    scope.config.general,
  ]);

  /// The channel, the lines, the span, the filter and the kind.
  HeliState get view => _view;

  /// The latest frame of this page's channel, null before the first.
  ValueListenable<QnfrFrame?> get frame => _frame;

  /// The time last touched.
  final ValueNotifier<double?> cursor = ValueNotifier(null);

  /// The marked time.
  final ValueNotifier<HeliMark?> mark = ValueNotifier(null);

  /// Seconds east of UTC the lines start at.
  int get offsetSeconds => scope.config.general.value.timezone.offsetSeconds;

  /// The colour range in force for the channel.
  SpectroDbRange get spectroDb =>
      scope.config.channelOverrides.value.spectroDb[_view.nslc] ??
      scope.config.display.value.spectroDb;

  double get _spectroWindowS =>
      scope.config.channelOverrides.value.spectroWindowS[_view.nslc] ??
      scope.config.display.value.spectroWindowS;

  /// Changes the view, and keeps the choice for the next page.
  void update(HeliState Function(HeliState view) change) {
    final next = change(_view);
    if (next == _view) return;
    if (next.nslc != _view.nslc) _leaveViewport();
    _view = next;
    scope.workspace.updateHeli(
      (kept) => kept.copyWith(
        nslc: next.nslc,
        lineS: next.lineS,
        spanH: next.spanH,
        filter: next.filter,
        kind: next.kind,
      ),
    );
    _schedule();
    notifyListeners();
  }

  /// A quarter of the span back.
  void earlier() => _scroll(-1);

  /// A quarter of the span on; at the end, following now again.
  void later() => _scroll(1);

  /// Follows now again.
  void showNow() => update((view) => view.copyWith(end: null));

  void _scroll(int direction) => update(
    (view) => view.copyWith(
      end: scrollEnd(
        view.end,
        scope.now,
        heliSpanSeconds(view.spanH, view.lineS),
        direction,
      ),
    ),
  );

  /// The plot is [width] logical pixels wide. Call it from a layout.
  void setWidth(double width, double pixelRatio) {
    if (width == _width && pixelRatio == _pixelRatio) return;
    _width = width;
    _pixelRatio = pixelRatio;
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(_settle, _send);
  }

  void _send() {
    final nslc = Nslc.tryParse(_view.nslc ?? '');
    if (nslc == null || !(_width > 0)) return;
    final spec = HelicorderSpec(
      id: _id,
      nslc: nslc,
      lineS: _view.lineS.toDouble(),
      lines: lineCount(_view.spanH, _view.lineS / 60),
      end: _view.end,
      pxWidth: (_width * _pixelRatio).roundToDouble(),
      display: DisplayOptions(
        utcOffsetSecs: offsetSeconds,
        filter: _view.filter,
        axisPxWidth: _width,
      ),
      kind: _view.kind,
      spectroWindowS: _view.kind == RowKind.spectrogram
          ? _spectroWindowS
          : null,
    );
    if (spec == _sent) return;
    _sent = spec;
    unawaited(_report(_window.setHelicorder(spec.toJson()), 'set_helicorder'));
  }

  void _leaveViewport() {
    if (_sent != null) {
      unawaited(_report(_window.removeViewport(_id), 'remove_viewport'));
    }
    _sent = null;
    _id = '$helicorderId-${++_pages}';
    _frame.value = null;
  }

  static Future<void> _report(Future<void> command, String name) async {
    try {
      await command;
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, '$name failed');
    }
  }

  void _onFrame() {
    final frame = scope.frames.helicorder.value.frame;
    if (frame != null && frame.viewport == _id) _frame.value = frame;
  }

  /// The frame was painted: the engine's next one need not repeat it.
  void drawn(QnfrFrame frame) =>
      scope.frames.markDrawn(FrameKind.helicorder, frame);

  /// Without a channel the first vertical one is shown, once there is any.
  void _onStations() {
    if (_view.nslc != null) return;
    final channel = defaultChannel(_stations.value);
    if (channel == null) return;
    _view = _view.copyWith(nslc: channel);
    _schedule();
    notifyListeners();
  }

  void _onLoaded() {
    final before = _view;
    _align();
    if (_view == before) return;
    _schedule();
    notifyListeners();
  }

  /// On the desk the page ends where the loaded data ends: at now there is
  /// nothing. Once, so that it does not take a scroll back.
  void _align() {
    if (scope.mode != WindowMode.desk || _aligned || _view.end != null) return;
    final session = scope.session;
    final history = session.history.value;
    final end =
        session.mseed.value?.t1 ??
        (history?.state == HistoryState.ready ? history?.t1 : null);
    if (end == null || !end.isFinite) return;
    _aligned = true;
    _view = _view.copyWith(end: end);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _stations.removeListener(_onStations);
    scope.session.mseed.removeListener(_onLoaded);
    scope.session.history.removeListener(_onLoaded);
    _settings.removeListener(_schedule);
    scope.frames.helicorder.removeListener(_onFrame);
    if (_sent != null) {
      unawaited(_report(_window.removeViewport(_id), 'remove_viewport'));
    }
    _frame.dispose();
    cursor.dispose();
    mark.dispose();
    super.dispose();
  }
}
