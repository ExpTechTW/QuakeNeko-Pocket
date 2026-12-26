/// The display filter's menu: the presets, and a form for any other
/// Butterworth filter.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_motion.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/filter_text.dart';

/// The button that shows the filter in force and opens its menu.
class FilterControl extends StatelessWidget {
  /// A control over [filter].
  const FilterControl({
    required this.filter,
    required this.onFilter,
    this.allowZeroPhase = false,
    this.tooltip,
    super.key,
  });

  /// The filter in force.
  final WaveFilter filter;

  /// Called with the chosen one.
  final ValueChanged<WaveFilter> onFilter;

  /// Whether two-way filtering is offered: only over a window that does not
  /// follow now, because the backward pass needs samples a live one lacks.
  final bool allowZeroPhase;

  /// What it filters, when that is not the wave pane.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 240),
      child: QnMenuButton(
        label: filterLabel(filter, l10n, allowZeroPhase: allowZeroPhase),
        tooltip: tooltip ?? l10n.waveFilter,
        variant: filter.isNone
            ? QnButtonVariant.ghost
            : QnButtonVariant.secondary,
        entries: (context) => filterMenuEntries(
          context,
          filter: filter,
          onFilter: onFilter,
          allowZeroPhase: allowZeroPhase,
        ),
      ),
    );
  }
}

/// The filter as one entry of a toolbar's `⋯`: a submenu with what
/// [FilterControl] opens.
QnMenuItem filterSubmenu(
  BuildContext context, {
  required WaveFilter filter,
  required ValueChanged<WaveFilter> onFilter,
  bool allowZeroPhase = false,
}) {
  final l10n = AppLocalizations.of(context);
  return QnMenuItem.submenu(
    label: l10n.waveToolbarFilter,
    detail: filterLabel(filter, l10n, allowZeroPhase: allowZeroPhase),
    children: filterMenuEntries(
      context,
      filter: filter,
      onFilter: onFilter,
      allowZeroPhase: allowZeroPhase,
    ),
  );
}

/// The presets, then the way into the form.
List<QnMenuEntry> filterMenuEntries(
  BuildContext context, {
  required WaveFilter filter,
  required ValueChanged<WaveFilter> onFilter,
  bool allowZeroPhase = false,
}) {
  final l10n = AppLocalizations.of(context);
  return [
    for (final preset in filterPresets)
      QnMenuItem(
        label: filterLabel(preset, l10n),
        checked: preset == filter,
        onPressed: () => onFilter(preset),
      ),
    const QnMenuDivider(),
    QnMenuCustom(
      _CustomFilter(
        filter: filter,
        onFilter: onFilter,
        allowZeroPhase: allowZeroPhase,
      ),
    ),
  ];
}

/// The last entry and the form it unfolds.
///
/// It holds the form's state, so the form starts from the active filter each
/// time the menu opens, wherever the menu is.
class _CustomFilter extends StatefulWidget {
  const _CustomFilter({
    required this.filter,
    required this.onFilter,
    required this.allowZeroPhase,
  });

  final WaveFilter filter;
  final ValueChanged<WaveFilter> onFilter;
  final bool allowZeroPhase;

  @override
  State<_CustomFilter> createState() => _CustomFilterState();
}

class _CustomFilterState extends State<_CustomFilter> {
  late bool _open = !widget.filter.isPreset;
  late final TextEditingController _low;
  late final TextEditingController _high;
  late final TextEditingController _order;
  late FilterKind _kind;
  late bool _zeroPhase;
  CustomFilterError? _error;

  @override
  void initState() {
    super.initState();
    final form = filterFormState(widget.filter);
    _kind = form.kind;
    _zeroPhase = form.zeroPhase;
    _low = TextEditingController(text: form.low);
    _high = TextEditingController(text: form.high);
    _order = TextEditingController(text: form.order);
    if (_open) _reveal();
  }

  /// Scrolls the menu to the form. A phone's menu is as low as its screen, so
  /// the form unfolds below its edge, where nobody sees that it did.
  void _reveal() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;
    unawaited(
      Scrollable.ensureVisible(
        context,
        duration: QnMotion.of(context, QnMotion.quick),
      ),
    );
  });

  @override
  void dispose() {
    _low.dispose();
    _high.dispose();
    _order.dispose();
    super.dispose();
  }

  void _clearError([String? _]) => setState(() => _error = null);

  void _apply() {
    final (:filter, :error) = customFilter(
      _low.text,
      _high.text,
      kind: _kind,
      orderText: _order.text,
      zeroPhase: widget.allowZeroPhase && _zeroPhase,
    );
    if (filter == null) {
      setState(() => _error = error);
      return;
    }
    MenuController.maybeOf(context)?.close();
    widget.onFilter(filter);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return QnMenuList(
      entries: [
        QnMenuItem(
          label: l10n.waveFilterCustom,
          checked: !widget.filter.isPreset,
          keepOpen: true,
          // Unfolds the form; only its button changes the filter.
          onPressed: () {
            setState(() => _open = !_open);
            if (_open) _reveal();
          },
        ),
        if (_open) QnMenuCustom(_form(context, l10n)),
      ],
    );
  }

  Widget _form(BuildContext context, AppLocalizations l10n) {
    final text = context.qnText;
    final order = int.tryParse(_order.text.trim());
    Widget caption(String label) =>
        ExcludeSemantics(child: Text(label, style: text.microMuted));
    Widget corner(TextEditingController controller, String label) => Expanded(
      child: QnTextField(
        controller: controller,
        label: label,
        mono: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.done,
        onChanged: _clearError,
        onSubmitted: (_) => _apply(),
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              caption(l10n.waveFilterType),
              QnSegmented<FilterKind>(
                semanticLabel: l10n.waveFilterType,
                value: _kind,
                fill: true,
                onSelected: (kind) => setState(() {
                  _kind = kind;
                  _error = null;
                }),
                segments: [
                  QnSegment(
                    value: FilterKind.highpass,
                    label: l10n.waveFilterTypeHighpass,
                  ),
                  QnSegment(
                    value: FilterKind.lowpass,
                    label: l10n.waveFilterTypeLowpass,
                  ),
                  QnSegment(
                    value: FilterKind.bandpass,
                    label: l10n.waveFilterTypeBandpass,
                  ),
                ],
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              if (_kind != FilterKind.lowpass) corner(_low, l10n.waveFilterLow),
              if (_kind != FilterKind.highpass)
                corner(_high, l10n.waveFilterHigh),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              caption(l10n.waveFilterOrder),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: QnSegmented<int>(
                      semanticLabel: l10n.waveFilterOrder,
                      value: order,
                      fill: true,
                      onSelected: (value) => setState(() {
                        _order.text = '$value';
                        _error = null;
                      }),
                      segments: [
                        for (final n in filterOrderPresets)
                          QnSegment(value: n, label: '$n'),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 64,
                    child: QnTextField(
                      controller: _order,
                      semanticLabel: l10n.waveFilterOrder,
                      mono: true,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(2),
                      ],
                      onChanged: _clearError,
                      onSubmitted: (_) => _apply(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              caption(l10n.waveFilterDirection),
              QnSegmented<bool>(
                semanticLabel: l10n.waveFilterDirection,
                value: widget.allowZeroPhase && _zeroPhase,
                fill: true,
                onSelected: (value) => setState(() => _zeroPhase = value),
                segments: [
                  QnSegment(value: false, label: l10n.waveFilterCausal),
                  QnSegment(
                    value: true,
                    label: l10n.waveFilterZeroPhase,
                    reason: widget.allowZeroPhase
                        ? null
                        : l10n.waveFilterZeroPhaseStaticOnly,
                  ),
                ],
              ),
              if (!widget.allowZeroPhase)
                Text(
                  l10n.waveFilterZeroPhaseStaticOnly,
                  style: text.microMuted,
                ),
            ],
          ),
          if (_error case final error?)
            QnFieldNote(
              message: switch (error) {
                CustomFilterError.empty => l10n.waveFilterEmpty,
                CustomFilterError.number => l10n.waveFilterBadNumber,
                CustomFilterError.order => l10n.waveFilterBadOrder,
                CustomFilterError.filterOrder => l10n.waveFilterBadFilterOrder,
              },
            ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: QnButton(
              label: l10n.waveFilterApply,
              variant: QnButtonVariant.primary,
              onPressed: _apply,
            ),
          ),
        ],
      ),
    );
  }
}
