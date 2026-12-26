/// What the fingers on the wave stage do.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';
import 'package:quakeneko_pocket/features/wave/presentation/save_display.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/pick_commands.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/plot_clock.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/plot_gestures.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/row_label.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_touch.dart';

/// How near a finger has to be to a marker.
const double markReachPx = 22;

/// What a menu of the stage is about.
sealed class StageMenu {
  const StageMenu();
}

/// The menu of the row [nslc].
@immutable
final class RowMenuTarget extends StageMenu {
  /// Opened over [time], null on the label and on a row without a time axis.
  const RowMenuTarget(this.nslc, {this.time});

  /// The row.
  final String nslc;

  /// Where a pick would go.
  final double? time;
}

/// The menu of one pick.
@immutable
final class PickMenuTarget extends StageMenu {
  /// Opened on [mark].
  const PickMenuTarget(this.mark);

  /// The pick as it was.
  final WaveMark mark;
}

/// The rows as they were laid out last. A finger is measured against this.
typedef StageLayout = ({
  double labelWidth,
  double plotWidth,
  double height,
  double rowPx,
});

/// A place on the rows: [x] in the plot, below 0 on a label, and [y] in the row.
typedef StagePlace = ({
  double x,
  double y,
  double time,
  int index,
  QnfrRow row,
});

/// Turns touches into changes of the page: the time window, the selection, the
/// crosshair, the picks and the order and height of the rows.
///
/// It holds nothing that outlasts a touch; the page's state is the
/// workspace's.
final class StageController implements PlotTouch, RowLabelActions {
  /// The controller of [scope]'s stage.
  StageController({
    required this.scope,
    required this.clock,
    required this.scroll,
    required this.openMenu,
    required this.readoutAt,
    required this.onOpenHelicorder,
  }) : picks = PickCommands(scope);

  /// The window.
  final WindowScope scope;

  /// The time across the plot.
  final PlotClock clock;

  /// How far the rows are scrolled.
  final ScrollController scroll;

  /// Shows a menu at a place of the stage.
  final void Function(StageMenu menu, Offset at) openMenu;

  /// The words for the value at a place of a spectrogram or an XY row.
  final String? Function(QnfrRow row, Offset local, double time) readoutAt;

  /// Shows a channel in the helicorder.
  final void Function(String nslc) onOpenHelicorder;

  /// Edits of picks.
  final PickCommands picks;

  /// What the fingers show now.
  final ValueNotifier<StageTouch?> touch = ValueNotifier(null);

  /// `Hz dB` or the values of an XY plot under the crosshair.
  final ValueNotifier<String?> readout = ValueNotifier(null);

  /// The row that goes with a finger, and where it would land.
  final ValueNotifier<({String nslc, int from, int to})?> drag = ValueNotifier(
    null,
  );

  /// The row height two fingers on the labels give, until it is saved.
  final ValueNotifier<int?> rowHeight = ValueNotifier(null);

  /// How the rows are laid out.
  StageLayout layout = (labelWidth: 0, plotWidth: 0, height: 0, rowPx: 0);

  /// The picks by station, as drawn.
  Map<String, List<WaveMark>> marks = const {};

  /// The stage's own box, to measure global positions.
  RenderBox? Function() box = () => null;

  WindowGesture? _gesture;
  StagePlace? _from;
  double _grab = 0;
  ({double rowPx, double offset, double at})? _heights;
  bool _ignore = false;
  ({String nslc, Duration at})? _lastTap;
  Timer? _edgeScroll;
  final Stopwatch _watch = Stopwatch()..start();

  WorkspaceController get _workspace => scope.workspace;
  QnfrFrame? get _frame => scope.frames.wave.value.frame;

  /// Frees what the stage listens to.
  void dispose() {
    _edgeScroll?.cancel();
    touch.dispose();
    readout.dispose();
    drag.dispose();
    rowHeight.dispose();
  }

  // ------------------------------------------------------------------ places

  double _x(Offset at) => at.dx - layout.labelWidth;

  /// Where [at] is across the plot, 0 to 1 from its left edge.
  double fractionAt(Offset at) =>
      layout.plotWidth > 0 ? _x(at) / layout.plotWidth : 0;

  /// [x] inside the plot.
  double clampX(double x) => x.clamp(0, math.max(0, layout.plotWidth));

  /// The time at [x] of the plot.
  double timeAt(double x) => clock.value.timeAt(x, layout.plotWidth);

  /// How far the rows are scrolled now.
  double get scrolled => scroll.hasClients ? scroll.offset : 0;

  /// What is at [at], a place of the stage; null under the last row.
  StagePlace? placeAt(Offset at) {
    final rows = _frame?.rows;
    if (rows == null || !(layout.plotWidth > 0) || !clock.value.isValid) {
      return null;
    }
    final index = rowAtY(at.dy + scrolled, layout.rowPx, rows.length);
    if (index == null) return null;
    final x = _x(at);
    return (
      x: x,
      y: at.dy + scrolled - index * layout.rowPx,
      time: timeAt(x),
      index: index,
      row: rows[index],
    );
  }

  /// Whether [place] is on a row with a time axis.
  bool hasTime(StagePlace place) => place.row.mode != QnfrMode.xy;

  /// The marker within [reach] of [place].
  WaveMark? markAt(StagePlace place, {double reach = markReachPx}) =>
      hasTime(place)
      ? hitMark(
          marks[stationOf(place.row.label)] ?? const [],
          place.time,
          pixelsPerSecond: layout.plotWidth / clock.value.span,
          reach: reach,
        )
      : null;

  /// The selected pick, when [place] is near enough to its marker to take it.
  WaveMark? _grabbed(StagePlace place) {
    final id = _workspace.state.selectedPick;
    if (id == null || !picks.editable || picks.locked || !hasTime(place)) {
      return null;
    }
    for (final mark
        in marks[stationOf(place.row.label)] ?? const <WaveMark>[]) {
      if (mark.id != id || !mark.canGrab) continue;
      final x = clock.value.xOf(mark.time, layout.plotWidth);
      return (x - place.x).abs() <= markReachPx ? mark : null;
    }
    return null;
  }

  /// Puts the crosshair at [place].
  void pointAt(StagePlace place) {
    _workspace.setCursor(
      Cursor(
        t: hasTime(place) ? place.time : double.nan,
        nslc: place.row.label,
      ),
    );
    readout.value = readoutAt(place.row, Offset(place.x, place.y), place.time);
  }

  // ----------------------------------------------------------------- the plot

  @override
  PressKind pressAt(Offset at) {
    _ignore = false;
    if (at.dx < layout.labelWidth) return PressKind.labels;
    final place = placeAt(at);
    if (place == null) return PressKind.plot;
    if (picks.editable && _workspace.state.armed != null) return PressKind.arm;
    return _grabbed(place) == null ? PressKind.plot : PressKind.marker;
  }

  @override
  void onHold(Offset at) {
    final place = placeAt(at);
    if (_ignore || place == null) return;
    pointAt(place);
    touch.value = HoldTouch(at: at, nslc: place.row.label);
  }

  @override
  void onTap(Offset at) {
    touch.value = null;
    final place = placeAt(at);
    if (_ignore || place == null) return;
    pointAt(place);
    final mark = markAt(place);
    _workspace
      ..select(place.row.label)
      ..setSelectedPick(mark?.id);
  }

  @override
  void onPanStart(Offset at) {
    touch.value = null;
    if (!_ignore) _gesture = _workspace.beginGesture(focal: fractionAt(at));
  }

  @override
  void onPanUpdate(Offset at) => _gesture?.dragTo(fractionAt(at));

  @override
  void onPanEnd() {
    _gesture?.end();
    _gesture = null;
  }

  @override
  void onPinchStart(Offset focal, {required bool labels}) {
    touch.value = null;
    if (_ignore) return;
    if (!labels) {
      _gesture = _workspace.beginGesture(focal: fractionAt(focal));
      return;
    }
    final rowPx = layout.rowPx;
    if (!(rowPx > 0)) return;
    _heights = (
      rowPx: rowPx,
      // The row under the fingers stays under them.
      offset: (focal.dy + scrolled) / rowPx,
      at: focal.dy,
    );
  }

  @override
  void onPinchUpdate(Offset focal, double scale) {
    _gesture?.scaleTo(scale, fractionAt(focal));
    final heights = _heights;
    if (heights == null) return;
    final next = clampRowHeightPx(heights.rowPx * scale);
    if (next == rowHeight.value) return;
    rowHeight.value = next;
    // The rows are taller only once they are laid out again.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scroll.hasClients || _heights == null) return;
      scroll.jumpTo(
        (heights.offset * next - heights.at).clamp(
          0,
          scroll.position.maxScrollExtent,
        ),
      );
    });
  }

  @override
  void onPinchEnd() {
    _gesture?.end();
    _gesture = null;
    if (_heights == null) return;
    _heights = null;
    final next = rowHeight.value;
    if (next != null) unawaited(saveHeight(next));
  }

  /// Saves the rows' height, null to share the pane between them. The height as
  /// drawn stays until the settings hold it.
  Future<void> saveHeight(int? px) async {
    await saveDisplay(
      scope.config,
      (display) => display.copyWith(rowHeightPx: px),
      what: 'the row height',
    );
    if (_heights == null && rowHeight.value == px) rowHeight.value = null;
  }

  @override
  void onLongPress(Offset at) {
    unawaited(HapticFeedback.mediumImpact());
    onHold(at);
    _from = placeAt(at);
  }

  @override
  void onBoxUpdate(Offset at) {
    final from = _from;
    if (_ignore || from == null || !hasTime(from)) return;
    touch.value = BoxTouch(at: at, from: from.x, to: clampX(_x(at)));
  }

  @override
  void onBoxEnd(Offset at) {
    final from = _from;
    _from = null;
    touch.value = null;
    if (_ignore || from == null || !hasTime(from)) return;
    _workspace.boxZoom(from.time, timeAt(clampX(_x(at))));
  }

  @override
  void onMenu(Offset at) {
    _from = null;
    touch.value = null;
    final place = placeAt(at);
    if (_ignore || place == null) return;
    if (picks.editable) {
      if (markAt(place) case final mark?) {
        _workspace.setSelectedPick(mark.id);
        openMenu(PickMenuTarget(mark), at);
        return;
      }
    }
    openMenu(
      RowMenuTarget(place.row.label, time: hasTime(place) ? place.time : null),
      at,
    );
  }

  // --------------------------------------------------------------- the marker

  @override
  void onMarkerStart(Offset at) {
    final place = placeAt(at);
    final mark = place == null ? null : _grabbed(place);
    if (mark == null) return;
    unawaited(HapticFeedback.selectionClick());
    _grab = clock.value.xOf(mark.time, layout.plotWidth) - _x(at);
    touch.value = MoveTouch(at: at, mark: mark, time: mark.time);
  }

  @override
  void onMarkerUpdate(Offset at) {
    if (touch.value case MoveTouch(:final mark)) {
      touch.value = MoveTouch(
        at: at,
        mark: mark,
        time: timeAt(clampX(_x(at) + _grab)),
      );
    }
  }

  @override
  void onMarkerEnd(Offset at) {
    if (touch.value case MoveTouch(:final mark, :final time)) {
      touch.value = null;
      _workspace.setCursor(Cursor(t: time, nslc: mark.nslc));
      if (time != mark.time) picks.move(mark.id, time);
    }
  }

  // --------------------------------------------------------------- the pencil

  @override
  void onArmUpdate(Offset at) {
    final phase = _workspace.state.armed;
    final place = placeAt(at);
    if (_ignore || phase == null) return;
    if (place == null || place.x < 0) {
      // Off the rows: letting go there places nothing.
      touch.value = null;
      return;
    }
    pointAt(place);
    touch.value = ArmTouch(
      at: at,
      nslc: place.row.label,
      phase: phase,
      time: hasTime(place) && !picks.locked ? place.time : null,
    );
  }

  @override
  void onArmEnd(Offset at) {
    // What the bubble said last is what is placed.
    if (touch.value case ArmTouch(
      :final nslc,
      :final phase,
      time: final time?,
    )) {
      unawaited(HapticFeedback.lightImpact());
      picks.place(nslc, phase, time);
    }
    touch.value = null;
  }

  @override
  void onCancel() {
    _gesture?.cancel();
    _gesture = null;
    _heights = null;
    rowHeight.value = null;
    _from = null;
    touch.value = null;
  }

  /// Ends the touch in progress and undoes it, for the Escape key. False when
  /// there is none.
  bool cancelTouch() {
    final active =
        _gesture != null ||
        _heights != null ||
        touch.value is MoveTouch ||
        touch.value is BoxTouch;
    if (active) {
      onCancel();
      _ignore = true;
    }
    return active;
  }

  // --------------------------------------------------------------- the labels

  /// A second tap or click this soon after the first is a double one.
  static const Duration doubleTap = Duration(milliseconds: 300);

  @override
  void tapLabel(String nslc) {
    final now = _watch.elapsed;
    final last = _lastTap;
    if (last != null && last.nslc == nslc && now - last.at < doubleTap) {
      _lastTap = null;
      // The first tap did not wait for this one; take it back.
      _toggle(nslc);
      onOpenHelicorder(nslc);
      return;
    }
    _lastTap = (nslc: nslc, at: now);
    _toggle(nslc);
  }

  void _toggle(String nslc) {
    _workspace.select(nslc, SelectMode.toggle);
    final selection = _workspace.state.selection;
    if (selection.isEmpty) {
      _workspace.resetMapFocus();
    } else if (selection.contains(nslc)) {
      if (coordsOf(nslc) case final at?) _workspace.focusMap(at);
    }
  }

  /// A click on a row: it is the selected one from then on, and no row is when
  /// it was the only one. With a modifier it joins or leaves the others.
  void clickRow(String nslc, SelectMode mode) {
    if (mode != SelectMode.only) return _workspace.select(nslc, mode);
    if (_workspace.state.selection case [final only] when only == nslc) {
      _workspace
        ..clearSelection()
        ..resetMapFocus();
      return;
    }
    _workspace.select(nslc);
    if (coordsOf(nslc) case final at?) _workspace.focusMap(at);
  }

  /// Where the station of [nslc] stands, when that is known.
  LatLon? coordsOf(String nslc) {
    final key = stationOf(nslc);
    for (final station in scope.session.stations.value) {
      if (netStaKey(station.net, station.sta) == key) return latLonOf(station);
    }
    return null;
  }

  @override
  void openLabelMenu(String nslc, Offset at) =>
      openMenu(RowMenuTarget(nslc), box()?.globalToLocal(at) ?? at);

  /// How near the edge of the rows a dragged one starts to scroll them.
  static const double _edge = 36;
  static const double _edgeStep = 12;

  @override
  void dragLabel(String nslc, Offset at) {
    final rows = _frame?.rows;
    final local = box()?.globalToLocal(at);
    if (rows == null || local == null || !(layout.rowPx > 0)) return;
    final from = rows.indexWhere((row) => row.label == nslc);
    if (from < 0 || _workspace.state.rows.length < 2) return;
    void follow() {
      final to = ((local.dy + scrolled) / layout.rowPx).floor();
      drag.value = (nslc: nslc, from: from, to: to.clamp(0, rows.length - 1));
    }

    follow();
    _edgeScroll?.cancel();
    final step = local.dy < _edge
        ? -_edgeStep
        : local.dy > layout.height - _edge
        ? _edgeStep
        : 0.0;
    if (step == 0) return;
    // A finger that rests at the edge goes on scrolling.
    _edgeScroll = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      if (!scroll.hasClients) return timer.cancel();
      final next = (scroll.offset + step).clamp(
        0.0,
        scroll.position.maxScrollExtent,
      );
      if (next == scroll.offset) return timer.cancel();
      scroll.jumpTo(next);
      follow();
    });
  }

  @override
  void dropLabel({required bool commit}) {
    _edgeScroll?.cancel();
    final moved = drag.value;
    drag.value = null;
    if (!commit || moved == null || moved.to == moved.from) return;
    _workspace.reorderRow(moved.nslc, moved.to);
  }
}
