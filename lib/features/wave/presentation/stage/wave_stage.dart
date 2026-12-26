/// The rows of the wave pane.
library;

import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/frame/frame_store.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/session/prefs.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/row_axis.dart';
import 'package:quakeneko_pocket/features/wave/domain/spectro_axis.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/pick_bar.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/plot_clock.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/plot_gestures.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/pointer_tips.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/read_progress.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/row_label.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_menus.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_mouse.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_overlay.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/touch_bubble.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/viewport_sender.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/filter_text.dart';
import 'package:quakeneko_pocket/shared/wave/plot_labels.dart';
import 'package:quakeneko_pocket/shared/wave/time_axis.dart';
import 'package:quakeneko_pocket/shared/wave/wave_plot.dart';
import 'package:quakeneko_pocket/shared/wave/xy_chrome.dart';

/// Label column, traces, everything that stands on them, and the time axis,
/// for the rows of the window it is in.
///
/// It also is what asks the engine for those rows: the viewport lives as long
/// as this widget. Two of them in one window would fight over it.
class WaveStage extends StatefulWidget {
  /// The stage. [links] is where its menus lead.
  const WaveStage({required this.links, this.onReadout, super.key});

  /// The ways out of the pane.
  final WaveLinks links;

  /// Told what stands under the crosshair on a row whose value is not a
  /// sample: `2.50 Hz -110.2 dB`; null on every other row.
  final ValueChanged<String?>? onReadout;

  @override
  State<WaveStage> createState() => WaveStageState();
}

/// The state of a [WaveStage]; its owner cancels a drag through it, and asks for
/// the pick under the pointer.
class WaveStageState extends State<WaveStage> with TickerProviderStateMixin {
  late final WindowScope _scope = context.read<WindowScope>();
  late final PlotClock _clock = PlotClock(scope: _scope, vsync: this);
  late final ReadProgress _reads = ReadProgress(_scope.session, this);
  late final ViewportSender _sender = ViewportSender(_scope);
  final ScrollController _scroll = ScrollController();
  final PlotLabels _labels = PlotLabels();
  final MenuController _menu = MenuController();
  final GlobalKey _box = GlobalKey();
  late final StageController _stage = StageController(
    scope: _scope,
    clock: _clock,
    scroll: _scroll,
    openMenu: _openMenu,
    readoutAt: _readoutAt,
    onOpenHelicorder: (nslc) => widget.links.onOpenHelicorder(nslc),
  )..box = () => _box.currentContext?.findRenderObject() as RenderBox?;
  late final StageMouse _mouse = StageMouse(_stage);

  late final Listenable _changes = Listenable.merge([
    _scope.frames.wave,
    _scope.workspace.slice((state) => state.rows),
    _scope.workspace.slice((state) => state.window),
    _scope.workspace.slice((state) => state.selection),
    _scope.workspace.slice((state) => state.filter),
    _scope.workspace.slice((state) => state.armed),
    _scope.workspace.slice((state) => state.selectedPick),
    _scope.config.display,
    _scope.config.channelOverrides,
    _scope.config.general,
    _scope.session.stations,
    _scope.session.liveChannels,
    _scope.session.qc,
    _scope.session.event,
    _scope.session.jobProgress,
    _scope.session.monitorPicks,
    _stage.rowHeight,
  ]);
  late final AppLifecycleListener _lifecycle;

  bool _onScreen = true;
  bool _shown = true;
  StageMenu? _target;
  final Map<String, ({RowLabelData data, double height, Widget label})> _kept =
      {};
  final Map<String, ChannelStatus> _states = {};
  Map<String, Station> _stations = const {};
  Object? _stationsOf;
  Map<String, List<WaveMark>> _marks = const {};
  Map<String, List<WaveMark>> _autoMarks = const {};
  (EventView?, List<MonitorPickItem>, PickDisplay)? _marksOf;

  /// Whether the pick bar stands at the top, out of the way of its pick.
  bool _barOnTop = false;
  String? _barFor;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: () => _setShown(false),
      onShow: () => _setShown(true),
    );
    _stage.readout.addListener(_tellReadout);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _onScreen = TickerMode.valuesOf(context).enabled;
    _reads.reduced = QnMotion.reduced(context);
    _clock.active = _onScreen && _shown;
  }

  void _setShown(bool shown) {
    _shown = shown;
    _clock.active = _onScreen && _shown;
  }

  void _tellReadout() => widget.onReadout?.call(_stage.readout.value);

  @override
  void dispose() {
    _lifecycle.dispose();
    _sender.dispose();
    _mouse.dispose();
    _stage.dispose();
    _reads.dispose();
    _clock.dispose();
    _scroll.dispose();
    _labels.dispose();
    super.dispose();
  }

  /// Ends the drag in progress and undoes it; false when there is none.
  bool cancelTouch() => _mouse.cancel() || _stage.cancelTouch();

  /// The pick a mouse points at, for the keys.
  String? get pointedPick => _mouse.pointedPick;

  /// The height a row is drawn with; null while there is none.
  double? get rowPx =>
      _scope.frames.wave.value.frame == null ? null : _stage.layout.rowPx;

  // ------------------------------------------------------------------- menus

  void _openMenu(StageMenu target, Offset at) {
    setState(() => _target = target);
    _menu.open(position: at);
  }

  List<QnMenuEntry> _entries(BuildContext context, Offset? _) {
    final l10n = AppLocalizations.of(context);
    switch (_target) {
      case null:
        return const [];
      case final RowMenuTarget target:
        return rowMenu(
          l10n,
          _stage,
          target,
          widget.links,
          status: _states[target.nslc],
        );
      case PickMenuTarget(:final mark):
        // The pick as it is by now: the menu stays open while it changes.
        return pickMenu(l10n, _stage, _markOf(mark.id) ?? mark);
    }
  }

  WaveMark? _markOf(String? id) {
    if (id == null) return null;
    for (final marks in _marks.values) {
      for (final mark in marks) {
        if (mark.id == id) return mark;
      }
    }
    return null;
  }

  // ----------------------------------------------------------------- readout

  String? _readoutAt(QnfrRow row, Offset local, double time) {
    if (row.xy case final xy? when row.mode == QnfrMode.xy) {
      return xyReadout(
        AppLocalizations.of(context),
        xy,
        local,
        Size(_stage.layout.plotWidth, _stage.layout.rowPx),
        _micro(context),
      );
    }
    if (row.mode != QnfrMode.spectrogram || row.grid == null) return null;
    final rowPx = _stage.layout.rowPx;
    if (!(rowPx > 0)) return null;
    final cell = spectroCell(row, time, (1 - local.dy / rowPx).clamp(0.0, 1.0));
    final db = cell.db == null ? '—' : '${cell.db!.toStringAsFixed(1)} dB';
    final hz = cell.hz.isFinite ? '${cell.hz.toStringAsFixed(2)} Hz' : '—';
    return '$hz $db';
  }

  static double _micro(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(context.qnDensity.fontMicro);

  // ------------------------------------------------------------------- build

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _changes,
    builder: (context, _) => _build(context),
  );

  Widget _build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_scope.workspace.state.rows.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            l10n.wavesEmpty,
            textAlign: TextAlign.center,
            style: context.qnText.smMuted,
          ),
        ),
      );
    }
    final frame = _scope.frames.wave.value.frame;
    if (frame != null) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _scope.frames.markDrawn(FrameKind.wave, frame),
      );
    }
    _refreshMarks();
    return Column(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) =>
                _rows(context, l10n, frame, constraints.biggest),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: context.qnColors.border)),
          ),
          child: Padding(
            padding: EdgeInsets.only(left: context.qnDensity.labelColumn),
            child: TimeAxis(
              ticks: frame?.ticks ?? const [],
              edges: _clock,
              offsetSeconds: _offset.toDouble(),
            ),
          ),
        ),
      ],
    );
  }

  int get _offset => _scope.config.general.value.timezone.offsetSeconds;

  void _refreshMarks() {
    final session = _scope.session;
    final display = _scope.config.display.value.pickDisplay;
    final of = (session.event.value, session.monitorPicks.value, display);
    if (of == _marksOf) return;
    _marksOf = of;
    final (event, monitor, _) = of;
    final marks = event == null
        ? const <WaveMark>[]
        : waveMarks(event, display);
    _marks = marksByStation(marks);
    _autoMarks = marksByStation(autoMarks(monitor, marks, display));
    _stage.marks = _marks;
  }

  Station? _station(String nslc) {
    final stations = _scope.session.stations.value;
    if (!identical(stations, _stationsOf)) {
      _stationsOf = stations;
      _stations = {
        for (final station in stations)
          netStaKey(station.net, station.sta): station,
      };
    }
    return _stations[stationOf(nslc)];
  }

  Widget _rows(
    BuildContext context,
    AppLocalizations l10n,
    QnfrFrame? frame,
    Size size,
  ) {
    final density = context.qnDensity;
    final colors = context.qnColors;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final display = _scope.config.display.value;
    final overrides = _scope.config.channelOverrides.value;
    final labelWidth = math.min(density.labelColumn, size.width);
    final plotWidth = size.width - labelWidth;
    final rows = frame?.rows ?? const <QnfrRow>[];
    final layout = rowLayout(
      rows.length,
      size.height,
      minPx: density.rowMin,
      fixedPx: _stage.rowHeight.value ?? display.rowHeightPx,
    );
    final rowPx = layout.rowPx;
    _stage.layout = (
      labelWidth: labelWidth,
      plotWidth: plotWidth,
      height: size.height,
      rowPx: rows.isEmpty ? 0 : rowPx,
    );
    _clock.devicePx = plotWidth * dpr;
    _sender.resize(device: plotWidth * dpr, logical: plotWidth);
    _labels.textScaler = MediaQuery.textScalerOf(context);

    final look = StageLook.of(context);
    final state = _scope.workspace.state;
    final live = _scope.mode == WindowMode.live;
    final event = _scope.session.event.value;
    final selection = state.selection.toSet();
    _kept.removeWhere((label, _) => !rows.any((row) => row.label == label));

    // P, a job or a new frame may change what is under a pointer that rests.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _mouse.refresh();
    });

    return QnMenu(
      controller: _menu,
      entries: _entries,
      onClose: _mouse.menuClosed,
      anchor: (context, _) => Stack(
        key: _box,
        children: [
          Positioned.fill(
            child: ValueListenableBuilder(
              valueListenable: _mouse.cursor,
              builder: (context, cursor, child) => MouseRegion(
                cursor: cursor,
                // Only a mouse: a pencil in the air is about to touch.
                onHover: (event) {
                  if (event.kind == PointerDeviceKind.mouse) {
                    _mouse.hover(event.localPosition);
                  }
                },
                onExit: (event) {
                  if (event.kind == PointerDeviceKind.mouse) _mouse.leave();
                },
                child: child,
              ),
              child: RawGestureDetector(
                behavior: HitTestBehavior.opaque,
                gestures: {
                  PlotGestureRecognizer:
                      GestureRecognizerFactoryWithHandlers<
                        PlotGestureRecognizer
                      >(
                        () => PlotGestureRecognizer(debugOwner: this),
                        (recognizer) => recognizer.touch = _stage,
                      ),
                  StageMouseRecognizer:
                      GestureRecognizerFactoryWithHandlers<
                        StageMouseRecognizer
                      >(
                        () => StageMouseRecognizer(debugOwner: this),
                        (recognizer) => recognizer.mouse = _mouse,
                      ),
                  StageTrackpadRecognizer:
                      GestureRecognizerFactoryWithHandlers<
                        StageTrackpadRecognizer
                      >(
                        () => StageTrackpadRecognizer(debugOwner: this),
                        (recognizer) => recognizer.mouse = _mouse,
                      ),
                },
                child: Stack(
                  children: [
                    Positioned.fill(
                      left: labelWidth,
                      child: WavePlot(
                        frame: frame,
                        edges: _clock,
                        rowHeight: rowPx,
                        scroll: _scroll,
                        palette: display.spectroPalette,
                        spectroDb: display.spectroDb,
                        channelSpectroDb: overrides.spectroDb,
                      ),
                    ),
                    if (frame != null)
                      Positioned.fill(
                        left: labelWidth,
                        child: RepaintBoundary(
                          child: CustomPaint(
                            painter: StageOverlayPainter(
                              scene: StageScene(
                                frame: frame,
                                rowPx: rowPx,
                                marks: _marks,
                                autoMarks: _autoMarks,
                                selectedPick: state.selectedPick,
                                stale: event?.originStale ?? false,
                                live: live,
                              ),
                              look: look,
                              labels: _labels,
                              edges: _clock,
                              scroll: _scroll,
                              scan: _reads,
                              cursor: _cursor,
                              touch: _stage.touch,
                              hovered: _mouse.hovered,
                            ),
                          ),
                        ),
                      ),
                    Positioned.fill(
                      // It stays itself when the overlay before it appears.
                      key: const ValueKey('rows'),
                      child: ScrollConfiguration(
                        // The traces under the list cannot stretch with it.
                        behavior: ScrollConfiguration.of(context)
                            .copyWith(overscroll: false),
                        child: ListView.builder(
                          controller: _scroll,
                          padding: EdgeInsets.zero,
                          physics: const ClampingScrollPhysics(),
                          itemExtent: rowPx,
                          itemCount: rows.length,
                          itemBuilder: (context, index) => _row(
                            l10n,
                            look,
                            rows[index],
                            rowPx: rowPx,
                            labelWidth: labelWidth,
                            plotWidth: plotWidth,
                            selected: selection.contains(rows[index].label),
                            display: display,
                            overrides: overrides,
                            event: event,
                          ),
                        ),
                      ),
                    ),
                    // Over the list, to hear a wheel before it does.
                    Positioned.fill(
                      child: Listener(
                        behavior: HitTestBehavior.translucent,
                        onPointerSignal: _mouse.onSignal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: labelWidth - 1,
            top: 0,
            bottom: 0,
            width: 1,
            child: IgnorePointer(child: ColoredBox(color: colors.border)),
          ),
          Positioned.fill(child: IgnorePointer(child: _dropLine(rowPx))),
          if (frame == null)
            Positioned.fill(
              left: labelWidth,
              child: IgnorePointer(
                child: Center(
                  child: Text(l10n.waveWaiting, style: context.qnText.smMuted),
                ),
              ),
            )
          else if (rows.isNotEmpty && !state.filter.isNone)
            _filterChip(context, l10n, frame, look, labelWidth, rowPx),
          if (live) _outage(context, l10n, labelWidth),
          ..._tools(context, l10n, state, rows, labelWidth, size, rowPx),
          if (frame != null)
            Positioned.fill(
              child: IgnorePointer(
                child: TouchBubble(
                  controller: _stage,
                  edges: _clock,
                  frame: frame,
                  offsetSeconds: _offset,
                ),
              ),
            ),
          Positioned.fill(
            child: IgnorePointer(
              child: PointerTips(mouse: _mouse, offsetSeconds: _offset),
            ),
          ),
        ],
      ),
    );
  }

  late final _cursor = _scope.workspace.slice((state) => state.cursor);

  Widget _row(
    AppLocalizations l10n,
    StageLook look,
    QnfrRow row, {
    required double rowPx,
    required double labelWidth,
    required double plotWidth,
    required bool selected,
    required DisplaySettings display,
    required ChannelOverrides overrides,
    required EventView? event,
  }) {
    final data = _labelData(
      l10n,
      look,
      row,
      plotWidth: plotWidth,
      selected: selected,
      display: display,
      overrides: overrides,
      event: event,
    );
    final kept = _kept[row.label];
    final Widget label;
    if (kept != null && kept.data == data && kept.height == rowPx) {
      label = kept.label;
    } else {
      label = RowLabel(data: data, height: rowPx, actions: _stage);
      _kept[row.label] = (data: data, height: rowPx, label: label);
    }
    return Row(
      key: ValueKey(row.label),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(width: labelWidth, child: label),
        Expanded(
          child: row.mode == QnfrMode.xy
              ? IgnorePointer(
                  child: XyChrome(row: row, offsetSeconds: _offset.toDouble()),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  RowLabelData _labelData(
    AppLocalizations l10n,
    StageLook look,
    QnfrRow row, {
    required double plotWidth,
    required bool selected,
    required DisplaySettings display,
    required ChannelOverrides overrides,
    required EventView? event,
  }) {
    final session = _scope.session;
    final label = row.label;
    final spectrogram = row.mode == QnfrMode.spectrogram;
    final timeAxis = row.mode != QnfrMode.xy;
    final read = event?.pending == null
        ? null
        : _reads.value?.row(label, timeAxis: timeAxis, edges: _clock.value);
    final failed = read?.state == RowState.failed;
    final qc = session.qc.value;
    final qcReason = qc.channels[label] ?? qc.stations[stationOf(label)];
    final (:noData, :hasGaps) = rowCoverageFlags(
      coverage: row.coverage,
      count: row.count,
      rate: row.rate,
      readFailed: failed,
    );
    final status = evaluateChannelStatus(
      station: _station(label),
      nslc: label,
      liveChannels: _scope.mode == WindowMode.live
          ? session.liveChannels.value
          : null,
      qcReason: qcReason,
      rate: row.rate,
      noData: noData,
      hasGaps: hasGaps,
    );
    _states[label] = status;
    final (:scale, :rate) = rowMeta(row, l10n.statusCounts);
    return (
      nslc: label,
      selected: selected,
      failed: failed,
      spinner: read?.spinner ?? false,
      status: status.primary,
      qcReason: qcReason,
      scale: spectrogram
          ? _dbRange(l10n, row, overrides.spectroDb[label] ?? display.spectroDb)
          : scale,
      rate: rate,
      ownWindowS: spectrogram ? overrides.spectroWindowS[label] : null,
      caption: labelCaption([
        for (final item in captionsOf(
          row,
          _clock.value,
          plotWidth,
          (caption) => _labels.of(look.captions[caption]!, look.small).width,
        ))
          (caption: item.caption, fits: item.fits),
      ]),
      palette: spectrogram ? display.spectroPalette : null,
    );
  }

  static String? _dbRange(
    AppLocalizations l10n,
    QnfrRow row,
    SpectroDbRange range,
  ) {
    final grid = row.grid;
    if (grid == null) return null;
    final (min, max) = range.resolve(grid.dbMin, grid.dbMax);
    if (!min.isFinite || !max.isFinite) return null;
    return l10n.waveSpectroDbRange(
      min: '${min.round()}',
      max: '${max.round()}',
    );
  }

  Widget _dropLine(double rowPx) => ListenableBuilder(
    listenable: Listenable.merge([_stage.drag, _scroll]),
    builder: (context, _) {
      final drag = _stage.drag.value;
      if (drag == null || drag.to == drag.from) return const SizedBox.shrink();
      final at = (drag.to > drag.from ? drag.to + 1 : drag.to) * rowPx;
      return Align(
        alignment: Alignment.topLeft,
        child: Transform.translate(
          offset: Offset(0, at - 1 - (_scroll.hasClients ? _scroll.offset : 0)),
          child: Container(height: 2, color: context.qnColors.accent),
        ),
      );
    },
  );

  /// The filter the rows are drawn with, while there is one: the toolbar may
  /// have no room to say it. Right of the frequencies when a spectrogram is on
  /// top; a spectrum or an orbit on top writes the filter itself.
  Widget _filterChip(
    BuildContext context,
    AppLocalizations l10n,
    QnfrFrame frame,
    StageLook look,
    double labelWidth,
    double rowPx,
  ) {
    final colors = context.qnColors;
    final state = _scope.workspace.state;
    final chip = Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: colors.panel.withValues(alpha: 0.85),
        border: Border.all(color: colors.border),
        borderRadius: QnRadius.allSmall,
      ),
      child: Text(
        filterChipText(
          state.filter,
          l10n,
          allowZeroPhase:
              _scope.mode == WindowMode.desk || state.window is FixedWindow,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.qnText.micro.copyWith(
          height: 1.3,
          color: colors.foreground,
        ),
      ),
    );
    return Positioned.fill(
      left: labelWidth,
      child: IgnorePointer(
        child: ListenableBuilder(
          listenable: _scroll,
          builder: (context, child) {
            final scrolled = _scroll.hasClients ? _scroll.offset : 0.0;
            final top = rowAtY(math.max(0, scrolled), rowPx, frame.rows.length);
            if (top != null && frame.rows[top].mode == QnfrMode.xy) {
              return const SizedBox.shrink();
            }
            final grid = top == null ? null : frame.rows[top].grid;
            final left = grid == null
                ? 4.0
                : spectroAxis(
                        grid,
                        rowPx: rowPx,
                        title: look.frequency,
                        charPx: look.charPx,
                        labelPx: look.labelPx,
                      ).width +
                      2;
            return Padding(
              padding: EdgeInsets.fromLTRB(left, 2, 4, 0),
              child: child,
            );
          },
          child: Align(alignment: Alignment.topLeft, child: chip),
        ),
      ),
    );
  }

  /// A live plot that stands still says so: a trace that stopped must not
  /// look like one that is current.
  Widget _outage(
    BuildContext context,
    AppLocalizations l10n,
    double labelWidth,
  ) => Positioned(
    left: labelWidth + 4,
    right: 4,
    top: 4,
    child: ListenableBuilder(
      listenable: Listenable.merge([_clock.outage, _scope.session.status]),
      builder: (context, _) {
        final seconds = _clock.outage.value;
        if (seconds == null) return const SizedBox.shrink();
        final LinkStatus(:phase, :detail) = _scope.session.status.value;
        final age = l10n.waveStaleBanner(
          age: seconds < 60
              ? l10n.waveSeconds(n: '$seconds')
              : l10n.heliMinutes(n: '${seconds ~/ 60}'),
        );
        final colors = context.qnColors;
        return Center(
          child: Semantics(
            liveRegion: true,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: colors.raised,
                border: Border.all(color: colors.warn),
                borderRadius: QnRadius.all,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const StatusIcon(StatusLevel.warn),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      [
                        if (phase == LinkPhase.error)
                          l10n.sourceError(detail: detail),
                        age,
                      ].join('\n'),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: context.qnText.sm.copyWith(color: colors.warn),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );

  /// What the armed phase waits for, or what the selected pick offers.
  List<Widget> _tools(
    BuildContext context,
    AppLocalizations l10n,
    WorkspaceState state,
    List<QnfrRow> rows,
    double labelWidth,
    Size size,
    double rowPx,
  ) {
    if (state.armed case final phase? when _stage.picks.editable) {
      return [
        Positioned(
          left: labelWidth + 4,
          right: 4,
          bottom: 4,
          child: Center(child: _armHint(context, l10n, phase)),
        ),
      ];
    }
    final mark = _markOf(state.selectedPick);
    if (mark == null) {
      _barFor = null;
      return const [];
    }
    if (_barFor != mark.id) {
      _barFor = mark.id;
      final index = rows.indexWhere(
        (row) => stationOf(row.label) == mark.station,
      );
      final scrolled = _scroll.hasClients ? _scroll.offset : 0.0;
      _barOnTop = (index + 0.5) * rowPx - scrolled > size.height / 2;
    }
    return [
      Positioned(
        left: 4,
        right: 4,
        top: _barOnTop ? 4 : null,
        bottom: _barOnTop ? null : 4,
        child: Center(
          child: PickBar(
            mark: mark,
            commands: _stage.picks,
            offsetSeconds: _offset,
            onDeselect: () => _scope.workspace.setSelectedPick(null),
          ),
        ),
      ),
    ];
  }

  Widget _armHint(
    BuildContext context,
    AppLocalizations l10n,
    PickPhase phase,
  ) {
    final colors = context.qnColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.raised,
        border: Border.all(
          color: phase == PickPhase.s ? colors.phaseS : colors.phaseP,
        ),
        borderRadius: QnRadius.all,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              l10n.armHint(phase: phase.wire),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.qnText.sm,
            ),
          ),
          QnButton.icon(
            icon: Icons.close,
            tooltip: l10n.armCancel(phase: phase.wire),
            onPressed: () => _scope.workspace.setArmed(null),
          ),
        ],
      ),
    );
  }
}
