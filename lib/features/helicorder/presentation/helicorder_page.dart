/// 連續記錄圖: a day of one channel, line under line.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/helicorder/domain/helicorder.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/heli_channel_menu.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/heli_header.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/heli_plot.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/helicorder_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/filter_control.dart';
import 'package:quakeneko_pocket/shared/wave/filter_text.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_db_control.dart';

/// Below this height the line that explains the drawing shares the footer: the
/// lines of a phone held sideways need the room more.
const double _shortPage = 480;

/// From this width the page has room for its own name.
const double _namedPage = 900;

/// Below this width the footer has room for the time alone.
const double _narrowPage = 480;

/// What the toolbar holds, in reading order.
enum _Group { scroll, line, span, filter, kind, db, mark }

/// What stays on the line longest: moving through time and the drawing's kind
/// are used all the time, the length of a line once.
const List<_Group> _priority = [
  _Group.mark,
  _Group.scroll,
  _Group.kind,
  _Group.db,
  _Group.filter,
  _Group.span,
  _Group.line,
];

/// The kinds of drawing with the letters of the desktop's keys.
const List<(RowKind, String)> _kinds = [
  (RowKind.wave, 'W'),
  (RowKind.spectra, 'S'),
  (RowKind.spectrogram, 'G'),
  (RowKind.particleMotion, 'O'),
];

String _kindName(AppLocalizations l10n, RowKind kind) => switch (kind) {
  RowKind.wave => l10n.waveKindWave,
  RowKind.spectra => l10n.waveKindSpectra,
  RowKind.spectrogram => l10n.waveKindSpectrogram,
  RowKind.particleMotion => l10n.waveKindParticle,
};

/// A helicorder over the window it was opened from, as a full-screen page.
///
/// Reads the `windowProviders` of that window. It has a view of its own: the
/// waves under it do not move, until the user asks for it with [onGoTo].
///
/// For a hardware keyboard the page's [HelicorderPageState] has the actions of
/// the desktop's keys: `earlier`, `later` and `showNow`.
class HelicorderPage extends StatefulWidget {
  /// The helicorder of [channel], or without one of the channel shown last.
  const HelicorderPage({
    this.channel,
    this.onGoTo,
    this.onAnalyze,
    this.onClose,
    super.key,
  });

  /// `NET.STA.LOC.CHA`.
  final String? channel;

  /// Shows the marked time in the window's waves. The page does not close
  /// itself. Null leaves the action out.
  final ValueChanged<double>? onGoTo;

  /// Opens the marked five minutes in the review desk. Null leaves the action
  /// out, and a double tap then calls [onGoTo].
  final void Function(double t0, double t1)? onAnalyze;

  /// Leaves the page; pops the route without one.
  final VoidCallback? onClose;

  @override
  State<HelicorderPage> createState() => HelicorderPageState();
}

/// The page's state, with the actions of its keys.
class HelicorderPageState extends State<HelicorderPage> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final HelicorderController _controller = HelicorderController(
    _scope,
    channel: widget.channel,
  );

  /// `←`: a quarter of the span back.
  void earlier() => _controller.earlier();

  /// `→`: a quarter of the span on.
  void later() => _controller.later();

  /// `End`: back to now.
  void showNow() => _controller.showNow();

  @override
  void didUpdateWidget(HelicorderPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final channel = widget.channel;
    if (channel != null && channel != oldWidget.channel) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.update((v) => v.copyWith(nslc: channel));
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _mark(double time) => _controller.mark.value = markOf(time);

  void _open(double time) {
    _mark(time);
    final mark = markOf(time);
    if (widget.onAnalyze case final analyze?) {
      analyze(mark.t0, mark.t1);
    } else {
      widget.onGoTo?.call(time);
    }
  }

  void _close() {
    final close = widget.onClose;
    if (close != null) return close();
    unawaited(Navigator.of(context).maybePop());
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.qnColors.panel,
    // The keyboard of the filter's form lies over the plot.
    resizeToAvoidBottomInset: false,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _parts(
            context,
            short: constraints.maxHeight < _shortPage,
            named: constraints.maxWidth >= _namedPage,
          ),
        ),
      ),
    ),
  );

  List<Widget> _parts(
    BuildContext context, {
    required bool short,
    required bool named,
  }) {
    final colors = context.qnColors;
    final l10n = AppLocalizations.of(context);
    Widget line(Widget child, {bool top = false}) => DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: top ? BorderSide(color: colors.border) : BorderSide.none,
          bottom: top ? BorderSide.none : BorderSide(color: colors.border),
        ),
      ),
      child: child,
    );
    return [
      line(_toolbar(context, named: named)),
      if (!short) _Meaning(_controller, bar: true),
      Expanded(
        child: ColoredBox(
          color: colors.background,
          child: ListenableBuilder(
            listenable: _controller,
            builder: (context, _) => _controller.view.nslc == null
                ? QnEmptyState(message: l10n.heliWaiting)
                : HeliPlot(
                    controller: _controller,
                    onTap: _mark,
                    onDoubleTap: _open,
                  ),
          ),
        ),
      ),
      line(_Footer(_controller, short: short, onMark: _mark), top: true),
    ];
  }

  Widget _toolbar(BuildContext context, {required bool named}) =>
      ListenableBuilder(
        listenable: Listenable.merge([
          _controller,
          _controller.mark,
          _scope.session.stations,
          _scope.config.general,
        ]),
        builder: (context, _) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: FittingRow<_Group>(
            semanticLabel: AppLocalizations.of(context).panelHelicorder,
            priority: _priority,
            reserveMore: false,
            leading: _leading(context, named: named),
            groups: _groups(context),
            primary: _primary(context),
          ),
        ),
      );

  Widget _leading(BuildContext context, {required bool named}) {
    final l10n = AppLocalizations.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        QnButton.icon(
          icon: Icons.arrow_back,
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: _close,
        ),
        if (named)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Text(
              l10n.panelHelicorder,
              maxLines: 1,
              style: context.qnText.uiStrong,
            ),
          ),
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 184),
            child: HeliChannelMenu(
              channel: _controller.view.nslc,
              stations: _scope.session.stations.value,
              rows: [for (final row in _scope.workspace.state.rows) row.nslc],
              onPick: (nslc) =>
                  _controller.update((view) => view.copyWith(nslc: nslc)),
            ),
          ),
        ),
      ],
    );
  }

  List<FittingGroup<_Group>> _groups(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final view = _controller.view;
    final fixed = view.end != null;

    FittingGroup<_Group> choice(
      _Group id, {
      required String name,
      required int value,
      required List<int> values,
      required String Function(int value) text,
      required ValueChanged<int> onChoose,
    }) {
      List<QnMenuEntry> items() => [
        for (final item in values)
          QnMenuItem(
            label: text(item),
            checked: item == value,
            onPressed: () => onChoose(item),
          ),
      ];
      return FittingGroup(
        id: id,
        separator: id == _Group.line,
        child: QnMenuButton(
          label: text(value),
          tooltip: name,
          semanticLabel: '$name: ${text(value)}',
          variant: QnButtonVariant.ghost,
          entries: (_) => [QnMenuHeading(name), ...items()],
        ),
        entries: (_) => [
          QnMenuItem.submenu(
            label: name,
            detail: text(value),
            children: items(),
          ),
        ],
      );
    }

    void setFilter(WaveFilter filter) =>
        _controller.update((view) => view.copyWith(filter: filter));
    void setKind(RowKind kind) =>
        _controller.update((view) => view.copyWith(kind: kind));

    return [
      FittingGroup(
        id: _Group.scroll,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            QnButton.icon(
              icon: Icons.chevron_left,
              tooltip: l10n.heliBack,
              onPressed: earlier,
            ),
            QnButton.icon(
              icon: Icons.chevron_right,
              tooltip: l10n.heliForward,
              reason: l10n.heliAtNow,
              onPressed: fixed ? later : null,
            ),
            if (fixed)
              QnButton(
                label: l10n.heliNow,
                tooltip: l10n.heliNowTip,
                variant: QnButtonVariant.ghost,
                onPressed: showNow,
              ),
          ],
        ),
        entries: (_) => [
          QnMenuItem(
            label: l10n.heliBack,
            icon: Icons.chevron_left,
            keepOpen: true,
            onPressed: earlier,
          ),
          QnMenuItem(
            label: l10n.heliForward,
            icon: Icons.chevron_right,
            keepOpen: true,
            reason: fixed ? null : l10n.heliAtNow,
            onPressed: later,
          ),
          QnMenuItem(
            label: l10n.heliNowTip,
            icon: Icons.last_page,
            reason: fixed ? null : l10n.heliAtNow,
            onPressed: showNow,
          ),
        ],
      ),
      choice(
        _Group.line,
        name: l10n.heliLineLength,
        value: view.lineS,
        values: heliLineSeconds,
        text: (seconds) => l10n.heliMinutes(n: seconds ~/ 60),
        onChoose: (seconds) =>
            _controller.update((view) => view.copyWith(lineS: seconds)),
      ),
      choice(
        _Group.span,
        name: l10n.heliSpan,
        value: view.spanH,
        values: heliSpanHours,
        text: (hours) => l10n.heliHours(n: hours),
        onChoose: (hours) =>
            _controller.update((view) => view.copyWith(spanH: hours)),
      ),
      FittingGroup(
        id: _Group.filter,
        child: FilterControl(
          filter: view.filter,
          allowZeroPhase: fixed,
          tooltip: l10n.heliFilter,
          onFilter: setFilter,
        ),
        entries: (context) => [
          filterSubmenu(
            context,
            filter: view.filter,
            allowZeroPhase: fixed,
            onFilter: setFilter,
          ),
        ],
      ),
      FittingGroup(
        id: _Group.kind,
        child: QnSegmented<RowKind>(
          semanticLabel: l10n.waveView,
          value: view.kind,
          onSelected: setKind,
          segments: [
            for (final (kind, letter) in _kinds)
              QnSegment(
                value: kind,
                label: letter,
                semanticLabel: _kindName(l10n, kind),
                tooltip: _kindName(l10n, kind),
              ),
          ],
        ),
        entries: (_) => [
          QnMenuItem.submenu(
            label: l10n.waveView,
            detail: _kindName(l10n, view.kind),
            children: [
              for (final (kind, _) in _kinds)
                QnMenuItem(
                  label: _kindName(l10n, kind),
                  checked: kind == view.kind,
                  onPressed: () => setKind(kind),
                ),
            ],
          ),
        ],
      ),
      if (view.kind == RowKind.spectrogram)
        FittingGroup(
          id: _Group.db,
          separator: false,
          child: SpectroDbControl(channel: view.nslc),
          entries: (context) => [spectroDbSubmenu(context, channel: view.nslc)],
        ),
      if (_controller.mark.value case final mark?)
        _markGroup(l10n, markTime(mark)),
    ];
  }

  /// What can be done with the marked time beside the main action.
  FittingGroup<_Group> _markGroup(AppLocalizations l10n, double time) {
    final goTo = widget.onAnalyze == null ? null : widget.onGoTo;
    void clear() => _controller.mark.value = null;
    return FittingGroup(
      id: _Group.mark,
      separator: false,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (goTo != null)
            QnButton.icon(
              icon: Icons.show_chart,
              tooltip: l10n.sourcesShowChannel,
              onPressed: () => goTo(time),
            ),
          QnButton.icon(
            icon: Icons.close,
            tooltip: l10n.actionClose,
            onPressed: clear,
          ),
        ],
      ),
      entries: (_) => [
        if (goTo != null)
          QnMenuItem(
            label: l10n.sourcesShowChannel,
            icon: Icons.show_chart,
            onPressed: () => goTo(time),
          ),
        QnMenuItem(
          label: l10n.actionClose,
          icon: Icons.close,
          onPressed: clear,
        ),
      ],
    );
  }

  /// Takes the marked time further. Never in the menu: it is what a tap on the
  /// lines was for.
  FittingPrimary<_Group>? _primary(BuildContext context) {
    final mark = _controller.mark.value;
    if (mark == null) return null;
    final l10n = AppLocalizations.of(context);
    final time = markTime(mark);
    final analyze = widget.onAnalyze;
    final goTo = widget.onGoTo;
    if (analyze == null && goTo == null) return null;
    final label = analyze != null
        ? l10n.heliAnalyzeSelection(
            time: formatClock(time, _controller.offsetSeconds),
          )
        : l10n.sourcesShowChannel;
    final icon = analyze != null ? Icons.tune : Icons.show_chart;
    void act() => analyze != null ? analyze(mark.t0, mark.t1) : goTo!(time);
    return FittingPrimary(
      after: _controller.view.kind == RowKind.spectrogram
          ? _Group.db
          : _Group.kind,
      whole: QnButton(
        label: label,
        icon: icon,
        variant: QnButtonVariant.primary,
        onPressed: act,
      ),
      icon: QnButton.icon(
        icon: icon,
        tooltip: label,
        variant: QnButtonVariant.primary,
        onPressed: act,
      ),
    );
  }
}

/// What the drawing means: its amplitude or colours, the length of a line, the
/// zone and the filter. Nothing for a spectrum or a particle motion, which say
/// it themselves.
class _Meaning extends StatelessWidget {
  const _Meaning(this.controller, {this.bar = false});

  final HelicorderController controller;

  /// Whether it is a line of its own.
  final bool bar;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      controller,
      controller.frame,
      controller.scope.config.display,
      controller.scope.config.channelOverrides,
      controller.scope.config.general,
    ]),
    builder: (context, _) {
      final view = controller.view;
      if (view.nslc == null ||
          view.kind == RowKind.spectra ||
          view.kind == RowKind.particleMotion) {
        return const SizedBox.shrink();
      }
      final l10n = AppLocalizations.of(context);
      final frame = controller.frame.value;
      final heli = frame?.helicorder;
      final row = frame == null || frame.rows.isEmpty ? null : frame.rows.first;
      final grid = row?.mode == QnfrMode.spectrogram ? row?.grid : null;
      final db = grid == null || grid.cols == 0
          ? null
          : controller.spectroDb.resolve(grid.dbMin, grid.dbMax);
      final text = Text(
        heliHeader(
          l10n,
          kind: view.kind,
          half: row?.mode == QnfrMode.columns ? heli?.half : null,
          db: db == null ? null : (min: db.$1, max: db.$2),
          lineS: heli?.lineS ?? view.lineS.toDouble(),
          offsetSeconds: controller.offsetSeconds,
          filter: filterChipText(
            view.filter,
            l10n,
            allowZeroPhase: view.end != null,
          ),
        ).join(' · '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.qnText.microMuted,
      );
      return !bar
          ? text
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: context.qnColors.border),
                ),
              ),
              child: text,
            );
    },
  );
}

/// The channel, the time last touched, and the zone.
class _Footer extends StatelessWidget {
  const _Footer(this.controller, {required this.short, required this.onMark});

  final HelicorderController controller;

  /// Whether the drawing is explained here, in the place of the channel: the
  /// toolbar names that already.
  final bool short;

  /// Marks the time last touched. A line of a phone's page is a few pixels
  /// high, so a slide finds the time and this marks it.
  final ValueChanged<double> onMark;

  static String _stationName(List<Station> stations, String nslc) {
    final [net, sta, ...] = nslc.split('.').followedBy(['', '']).toList();
    for (final station in stations) {
      if (station.net != net || station.sta != sta) continue;
      return station.name == sta ? '' : station.name;
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final config = controller.scope.config;
    return ListenableBuilder(
      listenable: Listenable.merge([
        controller,
        config.general,
        controller.scope.session.stations,
      ]),
      builder: (context, _) => LayoutBuilder(
        builder: (context, constraints) {
          final zone = zoneLabel(controller.offsetSeconds);
          final narrow = constraints.maxWidth < _narrowPage;
          return SizedBox(
            height: math.max(QnDensity.minTouch, context.qnDensity.control),
            child: Row(
              children: [
                if (!short && !narrow) _channel(context),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: constraints.maxWidth * (narrow ? 0.7 : 0.5),
                  ),
                  // The zone's own button is beside it where there is little
                  // room.
                  child: _stamp(context, short || narrow ? '' : ' $zone'),
                ),
                Expanded(
                  child: short
                      ? Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: _Meaning(controller),
                        )
                      : const SizedBox.shrink(),
                ),
                QnButton(
                  label: zone,
                  variant: QnButtonVariant.ghost,
                  onPressed: () => unawaited(
                    config.updateGeneral(
                      (general) => general.copyWith(
                        timezone: general.timezone == TimezoneSetting.taipei
                            ? TimezoneSetting.utc
                            : TimezoneSetting.taipei,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _channel(BuildContext context) {
    final text = context.qnText;
    final nslc = controller.view.nslc;
    final name = nslc == null
        ? ''
        : _stationName(controller.scope.session.stations.value, nslc);
    return Container(
      constraints: const BoxConstraints(maxWidth: 280),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text.rich(
        TextSpan(
          text: nslc == null
              ? AppLocalizations.of(context).heliChannelNone
              : channelText(nslc),
          style: text.monoSm,
          children: [
            if (name.isNotEmpty) TextSpan(text: '  $name', style: text.smMuted),
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _stamp(BuildContext context, String zone) => ValueListenableBuilder(
    valueListenable: controller.cursor,
    builder: (context, time, _) {
      final text = context.qnText;
      const padding = EdgeInsets.symmetric(horizontal: 8);
      if (time == null) {
        return Padding(
          padding: padding,
          child: Text(
            AppLocalizations.of(context).heliClickHint,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.smMuted,
          ),
        );
      }
      return QnPressable(
        onPressed: () => onMark(time),
        builder: (context, state) => Container(
          alignment: AlignmentDirectional.centerStart,
          padding: padding,
          color: state.lit ? context.qnColors.raised : null,
          child: Text(
            '${localStamp(time, controller.offsetSeconds)}$zone',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.monoSm,
          ),
        ),
      );
    },
  );
}
