/// The shell with made-up content, for a look at its three arrangements.
///
/// Debug builds only, like the gallery that opens it.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/shell/top_bar.dart';
import 'package:quakeneko_pocket/shared/shell/workspace_shell.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// A window with a real workspace and no engine.
class ShellDemoPage extends StatefulWidget {
  /// Starts at [initial], or as the monitor wall opens on this screen.
  const ShellDemoPage({
    this.brightness = Brightness.dark,
    this.density = QnDensity.compact,
    this.initial,
    this.review = false,
    super.key,
  });

  /// The theme.
  final Brightness brightness;

  /// The density.
  final QnDensity density;

  /// The page as it opens.
  final WorkspaceState? initial;

  /// Whether the toolbar has the review desk's controls.
  final bool review;

  @override
  State<ShellDemoPage> createState() => _ShellDemoPageState();
}

class _ShellDemoPageState extends State<ShellDemoPage> {
  WorkspaceController? _workspace;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _workspace ??= WorkspaceController(
      initial:
          widget.initial ??
          WorkspaceState.monitor(
            folded:
                ShellMode.of(MediaQuery.sizeOf(context)) != ShellMode.tablet,
          ),
      now: () => 1794282200,
    );
  }

  @override
  void dispose() {
    _workspace?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final workspace = _workspace!;
    return Theme(
      data: qnThemeData(brightness: widget.brightness, density: widget.density),
      child: Builder(
        builder: (context) => WorkspaceShell(
          workspace: workspace,
          labels: const ShellLabels(
            collapseLeft: 'Fold the panel',
            expandLeft: 'Unfold the panel',
            collapseRight: 'Fold the events',
            expandRight: 'Unfold the events',
          ),
          topBar: _TopBar(review: widget.review),
          statusBar: const _StatusBar(),
          center: _Waves(workspace: workspace, review: widget.review),
          leftTabs: [
            ShellTab(
              id: LeftTab.channels,
              label: '測站',
              icon: Icons.sensors,
              builder: (context, {required visible}) => const _Stations(),
            ),
            ShellTab(
              id: LeftTab.map,
              label: '地圖',
              icon: Icons.map_outlined,
              keepAlive: true,
              builder: (context, {required visible}) =>
                  const QnEmptyState(message: 'The map goes here'),
            ),
          ],
          right: ShellTab(
            id: RightTab.event,
            label: '事件',
            icon: Icons.list,
            badge: const QnDot(semanticLabel: '2 unread'),
            builder: (context, {required visible}) => const _Events(),
          ),
          modal: (context, _) => QnModalFrame(
            title: 'Unsaved changes',
            onClose: workspace.closeModal,
            actions: [
              QnButton(
                label: 'Cancel',
                variant: QnButtonVariant.ghost,
                onPressed: workspace.closeModal,
              ),
              QnButton(
                label: 'Discard',
                variant: QnButtonVariant.destructive,
                onPressed: workspace.closeModal,
              ),
              QnButton(
                label: 'Save and go on',
                variant: QnButtonVariant.primary,
                onPressed: workspace.closeModal,
              ),
            ],
            child: const Text('事件 #3 有未儲存的變更。Closing the desk loses them.'),
          ),
        ),
      ),
    );
  }
}

void _nothing() {}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.review});

  final bool review;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final canPop = Navigator.of(context).canPop();
    return TopBarFrame(
      moreLabel: 'More',
      brand: canPop
          ? QnButton.icon(
              icon: Icons.arrow_back,
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).pop(),
            )
          : null,
      role: review
          ? QnChip(label: '審閱 #1 ML 3.4 ● 未儲存', color: colors.accent)
          : QnChip(
              label: '即時',
              color: colors.live,
              icon: Icons.fiber_manual_record,
            ),
      data: FittingGroup(
        id: TopBarGroup.data,
        child: const QnChip(
          label: 'FDSN + GDMS · 8/8',
          level: StatusLevel.ok,
          onPressed: _nothing,
        ),
        entries: (context) => const [
          QnMenuItem(label: 'FDSN + GDMS', onPressed: _nothing),
        ],
      ),
      monitor: review
          ? null
          : FittingGroup(
              id: TopBarGroup.monitor,
              child: const QnMenuButton(
                label: 'Monitor',
                variant: QnButtonVariant.ghost,
                entries: _none,
              ),
              entries: (context) => const [
                QnMenuItem(label: 'Monitor', onPressed: _nothing),
              ],
            ),
      time: FittingGroup(
        id: TopBarGroup.time,
        child: const QnButton(
          label: '跳到時間',
          variant: QnButtonVariant.ghost,
          onPressed: _nothing,
        ),
        entries: (context) => const [
          QnMenuItem(label: '跳到時間', onPressed: _nothing),
        ],
      ),
      problems: FittingGroup(
        id: TopBarGroup.problems,
        child: const QnChip(
          label: '2',
          level: StatusLevel.warn,
          onPressed: _nothing,
        ),
        entries: (context) => const [
          QnMenuItem(label: '2 problems', onPressed: _nothing),
        ],
      ),
      actions: FittingGroup(
        id: TopBarGroup.actions,
        child: review
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  QnButton.icon(
                    icon: Icons.undo,
                    tooltip: 'Undo',
                    onPressed: _nothing,
                  ),
                  QnButton.icon(
                    icon: Icons.redo,
                    tooltip: 'Redo',
                    onPressed: null,
                    reason: 'Nothing to redo',
                  ),
                  const QnButton(
                    label: '儲存',
                    variant: QnButtonVariant.primary,
                    onPressed: _nothing,
                  ),
                ],
              )
            : const QnButton(
                label: '開啟審閱台',
                variant: QnButtonVariant.primary,
                onPressed: _nothing,
              ),
        entries: (context) => const [
          QnMenuItem(label: '開啟審閱台', onPressed: _nothing),
        ],
      ),
      tools: FittingGroup(
        id: TopBarGroup.tools,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            QnButton.icon(
              icon: Icons.receipt_long_outlined,
              tooltip: 'Log',
              onPressed: _nothing,
            ),
            QnButton.icon(
              icon: Icons.settings_outlined,
              tooltip: 'Settings',
              onPressed: _nothing,
            ),
          ],
        ),
        entries: (context) => const [
          QnMenuItem(label: 'Log', onPressed: _nothing),
          QnMenuItem(label: 'Settings', onPressed: _nothing),
        ],
      ),
    );
  }

  static List<QnMenuEntry> _none(BuildContext context) => const [
    QnMenuItem(label: 'Stop', onPressed: _nothing),
  ];
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        spacing: 10,
        children: [
          const StatusIcon(StatusLevel.ok),
          Expanded(
            child: Text(
              '延遲 2.1 s · 8 channels',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.microMuted,
            ),
          ),
          Text('11:43:20 UTC+8', style: text.monoMicroMuted),
        ],
      ),
    );
  }
}

class _Stations extends StatelessWidget {
  const _Stations();

  @override
  Widget build(BuildContext context) => ListView(
    padding: EdgeInsets.zero,
    children: [
      for (var i = 0; i < 14; i++)
        QnListRow(
          title: 'TW.${const ['NACB', 'YHNB', 'SSLB', 'TPUB'][i % 4]}',
          subtitle: const ['花蓮寧安橋', '宜蘭英士', '南投水里', '嘉義大埔'][i % 4],
          mono: true,
          selected: i == 1,
          onTap: _nothing,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Text(
                '${(1.8 + i / 10).toStringAsFixed(1)} s',
                style: context.qnText.monoMicroMuted,
              ),
              StatusIcon(i == 5 ? StatusLevel.warn : StatusLevel.ok),
            ],
          ),
        ),
    ],
  );
}

class _Events extends StatelessWidget {
  const _Events();

  @override
  Widget build(BuildContext context) => ListView(
    padding: EdgeInsets.zero,
    children: [
      for (var i = 0; i < 12; i++)
        QnListRow(
          title: 'ML ${(4.8 - i / 4).toStringAsFixed(1)}  03:${40 + i}:20',
          subtitle: '花蓮縣近海 · ${12 + i} km',
          mono: true,
          selected: i == 0,
          onTap: _nothing,
          trailing: QnChip(label: i == 0 ? '更新中 r3' : '定案'),
        ),
    ],
  );
}

class _Waves extends StatelessWidget {
  const _Waves({required this.workspace, required this.review});

  final WorkspaceController workspace;
  final bool review;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Container(
        decoration: BoxDecoration(
          color: context.qnColors.panel,
          border: Border(bottom: BorderSide(color: context.qnColors.border)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ListenableBuilder(
          listenable: workspace,
          builder: (context, _) =>
              _WaveToolbar(workspace: workspace, review: review),
        ),
      ),
      Expanded(
        child: CustomPaint(
          painter: _DemoTraces(context.qnColors, context.qnText),
        ),
      ),
    ],
  );
}

class _WaveToolbar extends StatelessWidget {
  const _WaveToolbar({required this.workspace, required this.review});

  final WorkspaceController workspace;
  final bool review;

  @override
  Widget build(BuildContext context) {
    final state = workspace.state;
    final (figure, unit) = spanFigure(state.window.span);
    final span = '$figure ${unit.name}';
    final kind = state.rows.isEmpty ? null : state.rows.first.kind;
    List<QnMenuEntry> views(BuildContext context) => [
      for (final value in RowKind.values)
        QnMenuItem(
          label: value.name,
          checked: kind == value,
          onPressed: () => workspace.setAllKind(value),
        ),
    ];
    List<QnMenuEntry> filters(BuildContext context) => [
      for (final filter in [WaveFilter.none, ...WaveFilter.presets])
        QnMenuItem(
          label: _filterName(filter),
          checked: state.filter == filter,
          onPressed: () => workspace.setFilter(filter),
        ),
    ];
    return FittingRow<WaveToolbarGroup>(
      semanticLabel: 'Wave toolbar',
      moreLabel: 'More',
      priority: WaveToolbarGroup.values,
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          QnButton.icon(
            icon: Icons.chevron_left,
            tooltip: 'Earlier',
            onPressed: () => workspace.pan(-1),
          ),
          QnButton.icon(
            icon: Icons.chevron_right,
            tooltip: 'Later',
            onPressed: workspace.isLive ? null : () => workspace.pan(1),
            reason: 'Already live',
          ),
          QnButton.icon(
            icon: Icons.remove,
            tooltip: 'Zoom out',
            onPressed: () => workspace.zoom(zoomStep.toDouble()),
          ),
          Flexible(
            child: QnMenuButton(
              label: span,
              variant: QnButtonVariant.ghost,
              entries: (context) => [
                for (final preset in spanPresets)
                  QnMenuItem(
                    label:
                        '${spanFigure(preset).$1} ${spanFigure(preset).$2.name}',
                    checked: state.window.span == preset,
                    onPressed: () => workspace.setSpan(preset),
                  ),
              ],
            ),
          ),
          QnButton.icon(
            icon: Icons.add,
            tooltip: 'Zoom in',
            onPressed: () => workspace.zoom(1 / zoomStep),
          ),
          QnButton.icon(
            icon: Icons.undo,
            tooltip: 'Previous window',
            onPressed: state.history.isEmpty ? null : workspace.back,
            reason: 'No earlier window',
          ),
        ],
      ),
      primary: review
          ? FittingPrimary(
              after: WaveToolbarGroup.picks,
              whole: const QnButton(
                label: '自動挑選',
                icon: Icons.auto_fix_high,
                variant: QnButtonVariant.primary,
                onPressed: _nothing,
              ),
              icon: QnButton.icon(
                icon: Icons.auto_fix_high,
                tooltip: '自動挑選',
                variant: QnButtonVariant.primary,
                onPressed: _nothing,
              ),
            )
          : null,
      groups: [
        FittingGroup(
          id: WaveToolbarGroup.live,
          child: workspace.isLive
              ? QnChip(
                  label: '即時',
                  color: context.qnColors.live,
                  icon: Icons.fiber_manual_record,
                )
              : QnButton(label: '回到即時', onPressed: workspace.goLive),
          entries: (context) => [
            QnMenuItem(
              label: '回到即時',
              onPressed: workspace.isLive ? null : workspace.goLive,
              reason: workspace.isLive ? 'Already live' : null,
            ),
          ],
        ),
        FittingGroup(
          id: WaveToolbarGroup.view,
          child: QnSegmented<RowKind>(
            segments: [
              for (final value in RowKind.values)
                QnSegment(value: value, label: value.name[0].toUpperCase()),
            ],
            value: kind,
            onSelected: workspace.setAllKind,
          ),
          entries: views,
        ),
        FittingGroup(
          id: WaveToolbarGroup.filter,
          child: QnMenuButton(
            label: _filterName(state.filter),
            variant: QnButtonVariant.ghost,
            entries: filters,
          ),
          entries: (context) => [
            QnMenuItem.submenu(
              label: 'Filter',
              detail: _filterName(state.filter),
              children: filters(context),
            ),
          ],
        ),
        if (review)
          FittingGroup(
            id: WaveToolbarGroup.picks,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final phase in Phase.values)
                  QnButton(
                    label: phase.name.toUpperCase(),
                    variant: QnButtonVariant.ghost,
                    selected: state.armed == phase,
                    onPressed: () =>
                        workspace.setArmed(state.armed == phase ? null : phase),
                  ),
              ],
            ),
            entries: (context) => [
              for (final phase in Phase.values)
                QnMenuItem(
                  label: phase.name.toUpperCase(),
                  checked: state.armed == phase,
                  onPressed: () => workspace.setArmed(phase),
                ),
            ],
          ),
        for (final (id, name) in const [
          (WaveToolbarGroup.sort, '排序'),
          (WaveToolbarGroup.channels, '通道 (8)'),
        ])
          FittingGroup(
            id: id,
            child: QnMenuButton(
              label: name,
              variant: QnButtonVariant.ghost,
              entries: (context) => const [
                QnMenuItem(label: 'By distance', onPressed: _nothing),
              ],
            ),
            entries: (context) => [
              QnMenuItem.submenu(
                label: name,
                children: const [
                  QnMenuItem(label: 'By distance', onPressed: _nothing),
                ],
              ),
            ],
          ),
        FittingGroup(
          id: WaveToolbarGroup.legend,
          separator: false,
          alignEnd: true,
          child: const _Legend(),
          entries: (context) => const [
            QnMenuCustom(Padding(padding: EdgeInsets.all(8), child: _Legend())),
          ],
        ),
      ],
    );
  }

  static String _filterName(WaveFilter filter) => filter.isNone
      ? 'No filter'
      : filter.toJson().values.map((value) => '$value').take(3).join(' ');
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: [
        for (final (name, color) in [
          ('P', colors.phaseP),
          ('S', colors.phaseS),
          ('理論 P', colors.phasePPred),
          ('理論 S', colors.phaseSPred),
        ])
          Text(name, style: context.qnText.micro.copyWith(color: color)),
      ],
    );
  }
}

/// Lines that look like waves, so the proportions can be judged.
class _DemoTraces extends CustomPainter {
  _DemoTraces(this.colors, this.text);

  final QnColors colors;
  final QnText text;

  @override
  void paint(Canvas canvas, Size size) {
    const rows = 6;
    final height = size.height / rows;
    final label = text.density.labelColumn;
    final line = Paint()..color = colors.border;
    final trace = Paint()
      ..color = colors.trace
      ..style = PaintingStyle.stroke;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, label, size.height),
      Paint()..color = colors.panel,
    );
    for (var row = 0; row < rows; row++) {
      final middle = height * (row + 0.5);
      final path = Path();
      for (var x = label; x < size.width; x += 1) {
        final t = (x - label) / math.max(1, size.width - label);
        final onset = 0.35 + row * 0.03;
        final strength = t < onset ? 0.04 : math.exp(-(t - onset) * 5);
        final y =
            middle +
            math.sin(x * 0.9 + row) *
                math.sin(x * 0.37) *
                height *
                0.45 *
                strength;
        x == label ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      canvas
        ..drawPath(path, trace)
        ..drawLine(
          Offset(0, height * (row + 1)),
          Offset(size.width, height * (row + 1)),
          line,
        );
      final name = TextPainter(
        text: TextSpan(text: 'TW.NACB\nHHZ · 1.8 s', style: text.monoMicro),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: label - 12);
      if (name.height < height) {
        name.paint(canvas, Offset(6, height * row + 4));
      }
      name.dispose();
    }
  }

  @override
  bool shouldRepaint(_DemoTraces oldDelegate) => oldDelegate.colors != colors;
}
