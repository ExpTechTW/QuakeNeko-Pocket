/// Every component in every state, for a look at them side by side.
///
/// Debug builds only: the router registers it behind `kDebugMode`, so a
/// release build does not contain it.
///
/// l10n-ignore-file: sample words in both scripts, to see how they are drawn.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/debug/shell_demo_page.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The component gallery, with its own theme and density.
class GalleryPage extends StatefulWidget {
  /// Starts at [brightness] and [density].
  const GalleryPage({
    this.brightness = Brightness.dark,
    this.density = Density.compact,
    super.key,
  });

  /// The theme it opens in.
  final Brightness brightness;

  /// The density it opens in.
  final Density density;

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  late Brightness _brightness = widget.brightness;
  late Density _density = widget.density;

  @override
  Widget build(BuildContext context) => Theme(
    data: qnThemeData(brightness: _brightness, density: _density),
    child: Builder(
      builder: (context) => Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              QnBar(
                spacing: 6,
                children: [
                  if (Navigator.of(context).canPop())
                    QnButton.icon(
                      icon: Icons.arrow_back,
                      tooltip: 'Back',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 6,
                        children: [
                          QnSegmented<Brightness>(
                            semanticLabel: 'Theme',
                            segments: const [
                              QnSegment(value: Brightness.dark, label: 'Dark'),
                              QnSegment(
                                value: Brightness.light,
                                label: 'Light',
                              ),
                            ],
                            value: _brightness,
                            onSelected: (value) =>
                                setState(() => _brightness = value),
                          ),
                          QnSegmented<Density>(
                            semanticLabel: 'Density',
                            segments: [
                              for (final density in Density.values)
                                QnSegment(value: density, label: density.name),
                            ],
                            value: _density,
                            onSelected: (value) =>
                                setState(() => _density = value),
                          ),
                          QnButton(
                            label: 'Shell',
                            icon: Icons.view_column_outlined,
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => ShellDemoPage(
                                  brightness: _brightness,
                                  density: _density,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const Expanded(child: GalleryBody()),
            ],
          ),
        ),
      ),
    ),
  );
}

/// The sections of the gallery, in columns when there is room.
class GalleryBody extends StatelessWidget {
  /// All of them.
  const GalleryBody({super.key});

  @override
  Widget build(BuildContext context) {
    const sections = [
      _Buttons(),
      _Choices(),
      _Status(),
      _Progress(),
      _Lists(),
      _Fields(),
      _Floating(),
      _Text(),
      _Colors(),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = (constraints.maxWidth / 330).floor().clamp(1, 4);
        return SingleChildScrollView(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              for (var column = 0; column < columns; column++)
                Expanded(
                  child: Column(
                    spacing: 8,
                    children: [
                      for (final (index, section) in sections.indexed)
                        if (index % columns == column) section,
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => QnCard(
    padding: EdgeInsets.zero,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QnSectionHeader(title: title),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: children,
          ),
        ),
      ],
    ),
  );
}

void _nothing() {}

class _Buttons extends StatefulWidget {
  const _Buttons();

  @override
  State<_Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<_Buttons> {
  bool _on = true;

  @override
  Widget build(BuildContext context) => _Group(
    title: 'Buttons',
    children: [
      Wrap(
        spacing: 6,
        children: [
          for (final variant in QnButtonVariant.values)
            QnButton(
              label: variant.name,
              variant: variant,
              onPressed: _nothing,
            ),
        ],
      ),
      Wrap(
        spacing: 6,
        children: [
          for (final variant in QnButtonVariant.values)
            QnButton(
              label: variant.name,
              variant: variant,
              onPressed: null,
              reason: 'There is no event to act on',
            ),
        ],
      ),
      Wrap(
        spacing: 2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          QnButton.icon(
            icon: Icons.chevron_left,
            tooltip: 'Earlier',
            onPressed: _nothing,
          ),
          QnButton.icon(
            icon: Icons.chevron_right,
            tooltip: 'Later',
            onPressed: null,
            reason: 'Already live',
          ),
          QnButton.icon(
            icon: Icons.push_pin_outlined,
            tooltip: 'Pin',
            selected: _on,
            onPressed: () => setState(() => _on = !_on),
          ),
          const QnSeparator(),
          QnButton(
            label: 'Follow',
            variant: QnButtonVariant.ghost,
            selected: _on,
            onPressed: () => setState(() => _on = !_on),
          ),
          const QnButton(
            label: 'Saving',
            busy: true,
            variant: QnButtonVariant.primary,
            onPressed: null,
            reason: 'Saving the event',
          ),
          const QnButton(
            label: 'Review 事件 #3',
            icon: Icons.edit_outlined,
            variant: QnButtonVariant.primary,
            onPressed: _nothing,
          ),
        ],
      ),
    ],
  );
}

class _Choices extends StatefulWidget {
  const _Choices();

  @override
  State<_Choices> createState() => _ChoicesState();
}

class _ChoicesState extends State<_Choices> {
  String? _view = 'W';
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    const names = ['Auto 12', 'Catalog 4', 'Saved'];
    return _Group(
      title: 'Exclusive choices',
      children: [
        QnSegmented<String>(
          segments: const [
            QnSegment(value: 'W', label: 'W'),
            QnSegment(value: 'S', label: 'S'),
            QnSegment(value: 'G', label: 'G'),
            QnSegment(value: 'O', label: 'O', reason: 'Needs two components'),
          ],
          value: _view,
          onSelected: (value) => setState(() => _view = value),
        ),
        QnSegmented<String>(
          fill: true,
          segments: const [
            QnSegment(value: 'W', label: 'Waveform'),
            QnSegment(value: 'S', label: 'Spectrogram'),
            QnSegment(value: '-', label: 'Neither'),
          ],
          value: _view,
          onSelected: (value) => setState(() => _view = value),
        ),
        for (final look in QnTabLook.values)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(look == QnTabLook.pill ? 1 : 0),
            decoration: BoxDecoration(
              color: look == QnTabLook.pill ? context.qnColors.raised : null,
              borderRadius: QnRadius.all,
            ),
            child: QnTabs<int>(
              look: look,
              tabs: [
                for (final (index, name) in names.indexed)
                  QnTab(
                    value: index,
                    label: name,
                    badge: index == 1
                        ? const QnDot(semanticLabel: 'Unread')
                        : null,
                  ),
              ],
              value: _tab,
              onSelected: (value) => setState(() => _tab = value),
            ),
          ),
      ],
    );
  }
}

class _Status extends StatelessWidget {
  const _Status();

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return _Group(
      title: 'Status',
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final level in StatusLevel.values)
              QnChip(label: level.name, level: level),
          ],
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            QnChip(
              label: '即時 Live',
              color: colors.live,
              icon: Icons.fiber_manual_record,
            ),
            QnChip(label: '審閱 #1', color: colors.accent),
            const QnChip(label: 'r3', mono: true),
            const QnCount('12'),
            const QnDot(semanticLabel: 'Unread'),
            const QnSpinner(),
          ],
        ),
        Wrap(
          spacing: 6,
          children: [
            QnChip(
              label: 'Monitor 5 of 8',
              level: StatusLevel.warn,
              onPressed: _nothing,
              tooltip: 'Three stations are silent',
            ),
            const QnChip(
              label: 'Off',
              level: StatusLevel.none,
              reason: 'The monitor is off',
            ),
          ],
        ),
      ],
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress();

  @override
  Widget build(BuildContext context) => _Group(
    title: 'Progress',
    children: [
      QnProgressLabel(
        stage: 'Picking',
        figures: ProgressFigures.of(3, 8, counted: '3 / 8 stations'),
      ),
      const QnProgressBar(fraction: 3 / 8, label: 'Picking'),
      const QnProgressLabel(stage: 'Locating', figures: ProgressFigures()),
      const QnProgressBar(fraction: null, label: 'Locating'),
    ],
  );
}

class _Lists extends StatefulWidget {
  const _Lists();

  @override
  State<_Lists> createState() => _ListsState();
}

class _ListsState extends State<_Lists> {
  int _row = 1;
  bool _open = true;

  @override
  Widget build(BuildContext context) => QnCard(
    padding: EdgeInsets.zero,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QnSectionHeader(
          title: 'Lists',
          number: 2,
          count: '3',
          level: StatusLevel.ok,
          open: _open,
          onToggle: () => setState(() => _open = !_open),
          actions: [
            QnButton.icon(
              icon: Icons.add,
              tooltip: 'New event',
              onPressed: _nothing,
            ),
          ],
        ),
        if (_open)
          for (final (index, (title, place)) in const [
            ('ML 4.2  03:43:20', '花蓮縣近海 · 12.4 km'),
            ('ML 3.1  02:11:07', '嘉義縣大埔 · 8.0 km'),
            ('ML 2.8  01:02:55', '宜蘭縣南澳 · 21.5 km'),
          ].indexed)
            QnContextMenu(
              entries: (context, _) => [
                const QnMenuItem(
                  label: 'Review',
                  icon: Icons.edit_outlined,
                  onPressed: _nothing,
                ),
                const QnMenuItem(
                  label: 'Delete',
                  icon: Icons.delete_outline,
                  destructive: true,
                  onPressed: _nothing,
                ),
              ],
              child: QnListRow(
                title: title,
                subtitle: place,
                mono: true,
                selected: index == _row,
                onTap: () => setState(() => _row = index),
                trailing: const QnChip(label: 'final'),
              ),
            ),
        const QnListRow(
          title: 'IU.TATO.00.BHZ',
          mono: true,
          reason: 'This station sends no data',
          trailing: StatusIcon(StatusLevel.danger),
          divider: false,
        ),
        const SizedBox(
          height: 110,
          child: QnEmptyState(
            message: 'The catalogue did not answer',
            level: StatusLevel.danger,
            actionLabel: 'Retry',
            onAction: _nothing,
          ),
        ),
        const SizedBox(
          height: 56,
          child: Stack(children: [PageNote('Reading the files', busy: true)]),
        ),
        const SizedBox(
          height: 56,
          child: Stack(
            children: [
              PageNote('Could not read a.xml', level: StatusLevel.danger),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Fields extends StatefulWidget {
  const _Fields();

  @override
  State<_Fields> createState() => _FieldsState();
}

class _FieldsState extends State<_Fields> {
  static const double _t = 1794282200;

  final TextEditingController _search = TextEditingController();
  final TextEditingController _port = TextEditingController(text: '99999');
  late final TimeFieldController _start = _time();
  late final TimeFieldController _outside = _time()
    ..edit('2026-11-10 05:00:00')
    ..commit(TimeFieldVia.enter);
  late final TimeFieldController _wrong = _time()
    ..edit('yesterday')
    ..commit(TimeFieldVia.enter);

  TimeFieldController _time() => TimeFieldController(
    now: () => _t + 3600,
    value: _t,
    offsetSeconds: 8 * 3600,
    limits: const TimeLimits(min: _t - 600, max: _t + 600),
    onCommit: (_, {required via, required now}) {},
  );

  @override
  void dispose() {
    _search.dispose();
    _port.dispose();
    _start.dispose();
    _outside.dispose();
    _wrong.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _Group(
      title: 'Input',
      children: [
        QnTextField(
          controller: _search,
          placeholder: 'Search stations',
          leading: Icon(
            Icons.search,
            size: context.qnDensity.icon,
            color: context.qnColors.mutedForeground,
          ),
        ),
        QnTextField(
          controller: _port,
          label: 'Port',
          mono: true,
          error: 'A port is 1 to 65535',
        ),
        TimeField(controller: _start, label: 'Start'),
        TimeField(controller: _outside, label: 'End'),
        TimeField(controller: _wrong, label: 'Origin'),
      ],
    );
  }
}

class _Floating extends StatefulWidget {
  const _Floating();

  @override
  State<_Floating> createState() => _FloatingState();
}

class _FloatingState extends State<_Floating> {
  String _filter = 'Highpass 1 Hz';

  @override
  Widget build(BuildContext context) => _Group(
    title: 'Menus and dialogs',
    children: [
      Wrap(
        spacing: 6,
        children: [
          QnMenuButton(
            label: _filter,
            icon: Icons.filter_alt_outlined,
            entries: (context) => [
              const QnMenuHeading('Filter'),
              for (final name in const [
                'None',
                'Highpass 1 Hz',
                'Bandpass 1–10 Hz',
              ])
                QnMenuItem(
                  label: name,
                  checked: name == _filter,
                  onPressed: () => setState(() => _filter = name),
                ),
              const QnMenuDivider(),
              const QnMenuItem.submenu(
                label: 'Row height',
                detail: 'auto',
                children: [
                  QnMenuItem(label: 'Taller', onPressed: _nothing),
                  QnMenuItem(
                    label: 'Shorter',
                    reason: 'The rows are as short as they get',
                  ),
                ],
              ),
            ],
          ),
          QnPopover(
            width: 260,
            anchor: (context, controller) => QnButton(
              label: 'Popover',
              expanded: controller.isOpen,
              onPressed: controller.isOpen ? controller.close : controller.open,
            ),
            content: (context, _) => Text(
              'Part of the page: it rebuilds with it.',
              style: context.qnText.sm,
            ),
          ),
          QnButton(
            label: 'Dialog',
            onPressed: () => showQnModal<void>(
              context,
              builder: (context, close) => demoConfirm(close),
            ),
          ),
        ],
      ),
    ],
  );
}

/// A question, as a dialog.
Widget demoConfirm(VoidCallback close) => QnModalFrame(
  title: 'Unsaved changes',
  onClose: close,
  actions: [
    QnButton(label: 'Cancel', variant: QnButtonVariant.ghost, onPressed: close),
    QnButton(
      label: 'Discard',
      variant: QnButtonVariant.destructive,
      onPressed: close,
    ),
    QnButton(
      label: 'Save and go on',
      variant: QnButtonVariant.primary,
      onPressed: close,
    ),
  ],
  child: const Text('事件 #3 有未儲存的變更。Closing the desk loses them.'),
);

class _Text extends StatelessWidget {
  const _Text();

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return _Group(
      title: 'Text',
      children: [
        Text('lg 花蓮縣近海 Hualien', style: text.lg),
        Text('ui 即時波形 Live waves', style: text.ui),
        Text('uiStrong 開啟審閱台', style: text.uiStrong),
        Text('sm 測站與通道', style: text.sm),
        Text('smMuted 延遲 2.1 s', style: text.smMuted),
        Text('micro 目錄 catalogue', style: text.micro),
        Text('4.2', style: text.monoFigure),
        Text('03:43:20.125 mono', style: text.mono),
        Text('IU.TATO.00.BHZ monoSm', style: text.monoSmMuted),
        Text('−60  −40  −20 monoMicro', style: text.monoMicroMuted),
      ],
    );
  }
}

class _Colors extends StatelessWidget {
  const _Colors();

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return _Group(
      title: 'Tokens',
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final (name, color) in [
              ('background', colors.background),
              ('panel', colors.panel),
              ('raised', colors.raised),
              ('border', colors.border),
              ('input', colors.input),
              ('foreground', colors.foreground),
              ('muted', colors.mutedForeground),
              ('dim', colors.dim),
              ('accent', colors.accent),
              ('live', colors.live),
              ('warn', colors.warn),
              ('danger', colors.danger),
              ('P', colors.phaseP),
              ('S', colors.phaseS),
              ('P pred', colors.phasePPred),
              ('S pred', colors.phaseSPred),
              ('trace', colors.trace),
              ('traceAlt', colors.traceAlt),
              ('model', colors.chartModel),
              ('NS', colors.compNs),
              ('EW', colors.compEw),
              ('UD', colors.compUd),
            ])
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 4,
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: QnRadius.allSmall,
                      border: Border.all(color: colors.border),
                    ),
                  ),
                  Text(name, style: context.qnText.microMuted),
                ],
              ),
          ],
        ),
      ],
    );
  }
}
