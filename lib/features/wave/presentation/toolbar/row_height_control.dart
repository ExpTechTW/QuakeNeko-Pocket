/// How tall the wave rows are.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';
import 'package:quakeneko_pocket/features/wave/presentation/save_display.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/followed_draft.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The setting, and the height the rows have without one.
@immutable
final class RowHeights {
  /// The height kept in [config]. [drawn] is what a row takes now, null while
  /// none is drawn.
  const RowHeights(this.config, {required this.drawn});

  /// Where it is kept.
  final ConfigMirror config;

  /// See [effective].
  final double? Function() drawn;

  /// The height set, or null while the rows share the room there is.
  int? get px => config.display.value.rowHeightPx;

  /// The height a row has now.
  int get effective => px ?? clampRowHeightPx(drawn() ?? _unknown);

  static const double _unknown = 96;

  /// Whether it is as low as it goes.
  bool get atLeast => px != null && px! <= rowMinPx;

  /// Whether it is as tall as it goes.
  bool get atMost => px != null && px! >= rowMaxPx;

  /// `96px`, or automatic.
  String label(AppLocalizations l10n) =>
      px == null ? l10n.waveRowHeightAuto : '${px}px';

  /// Sets the height, or back to automatic.
  void set(int? px) => unawaited(
    saveDisplay(
      config,
      (display) => display.copyWith(rowHeightPx: px),
      what: 'the row height',
    ),
  );

  /// One step taller or lower, on the grid of steps.
  void nudge(int steps) {
    final onGrid = (effective / rowStepPx).round() * rowStepPx;
    set(clampRowHeightPx(onGrid + steps * rowStepPx));
  }
}

/// Lower, the height, taller.
class RowHeightControl extends StatelessWidget {
  /// The control of [heights].
  const RowHeightControl({required this.heights, super.key});

  /// What it changes.
  final RowHeights heights;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        QnButton.icon(
          icon: Icons.unfold_less,
          tooltip: l10n.waveRowHeightDecrease,
          onPressed: heights.atLeast ? null : () => heights.nudge(-1),
        ),
        QnPopover(
          width: 260,
          semanticLabel: l10n.waveRowHeight,
          content: (context, _) => RowHeightEditor(heights: heights),
          anchor: (context, controller) => QnButton(
            label: heights.label(l10n),
            icon: Icons.height,
            semanticLabel: '${l10n.waveRowHeight}: ${heights.label(l10n)}',
            tooltip: l10n.waveRowHeightTip,
            variant: heights.px == null
                ? QnButtonVariant.ghost
                : QnButtonVariant.secondary,
            expanded: controller.isOpen,
            onPressed: controller.isOpen ? controller.close : controller.open,
          ),
        ),
        QnButton.icon(
          icon: Icons.unfold_more,
          tooltip: l10n.waveRowHeightIncrease,
          onPressed: heights.atMost ? null : () => heights.nudge(1),
        ),
      ],
    );
  }
}

/// The same inside `⋯`.
QnMenuItem rowHeightSubmenu(AppLocalizations l10n, RowHeights heights) =>
    QnMenuItem.submenu(
      label: l10n.waveRowHeight,
      detail: heights.label(l10n),
      children: [
        QnMenuItem(
          label: l10n.waveRowHeightDecrease,
          icon: Icons.unfold_less,
          keepOpen: true,
          onPressed: heights.atLeast ? null : () => heights.nudge(-1),
        ),
        QnMenuItem(
          label: l10n.waveRowHeightIncrease,
          icon: Icons.unfold_more,
          keepOpen: true,
          onPressed: heights.atMost ? null : () => heights.nudge(1),
        ),
        const QnMenuDivider(),
        QnMenuItem(
          label: l10n.waveRowHeightAuto,
          checked: heights.px == null,
          onPressed: () => heights.set(null),
        ),
        for (final px in rowHeightPresets)
          QnMenuItem(
            label: '${px}px',
            checked: heights.px == px,
            onPressed: () => heights.set(px),
          ),
      ],
    );

/// The slider, the presets, and back to automatic.
class RowHeightEditor extends StatefulWidget {
  /// The editor of [heights].
  const RowHeightEditor({required this.heights, super.key});

  /// What it changes.
  final RowHeights heights;

  @override
  State<RowHeightEditor> createState() => _RowHeightEditorState();
}

class _RowHeightEditorState extends State<RowHeightEditor> {
  static const int _sliderStep = 4;

  late DraftState<int> _draft = initialDraft(widget.heights.effective);

  RowHeights get _heights => widget.heights;

  @override
  void initState() {
    super.initState();
    _heights.config.display.addListener(_follow);
  }

  @override
  void dispose() {
    _heights.config.display.removeListener(_follow);
    super.dispose();
  }

  void _follow() => setState(() {
    _draft = seeDraft(_draft, _heights.effective);
  });

  void _set(int? px) {
    setState(() => _draft = commitDraft(_draft));
    _heights.set(px);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final px = _heights.px;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(l10n.waveRowHeight, style: text.sm)),
            QnButton(
              label: l10n.waveRowHeightAuto,
              selected: px == null,
              tooltip: l10n.waveRowHeightAutoTip,
              onPressed: () => _set(null),
            ),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: SizedBox(
                height: QnDensity.minTouch,
                child: Semantics(
                  label: l10n.waveRowHeight,
                  child: Slider(
                    value: _draft.draft.toDouble().clamp(rowMinPx, rowMaxPx),
                    min: rowMinPx,
                    max: rowMaxPx,
                    divisions: (rowMaxPx - rowMinPx) ~/ _sliderStep,
                    semanticFormatterCallback: (value) => '${value.round()}px',
                    onChanged: (value) {
                      final next = clampRowHeightPx(value);
                      if (_draft.dirty && _draft.draft == next) return;
                      setState(() => _draft = editDraft(_draft, next));
                      _heights.set(next);
                    },
                    onChangeEnd: (_) =>
                        setState(() => _draft = commitDraft(_draft)),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 44,
              child: Text(
                px == null && !_draft.dirty
                    ? l10n.waveRowHeightAuto
                    : '${_draft.draft}px',
                textAlign: TextAlign.end,
                style: text.monoSm,
              ),
            ),
          ],
        ),
        Wrap(
          spacing: 4,
          children: [
            for (final preset in rowHeightPresets)
              QnButton(
                label: '$preset',
                semanticLabel: '${preset}px',
                selected: px == preset,
                onPressed: () => _set(preset),
              ),
          ],
        ),
      ],
    );
  }
}
