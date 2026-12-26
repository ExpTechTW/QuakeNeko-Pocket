/// The combinations of channels, for the wave toolbar and the station panel.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/wave/domain/channel_presets.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The combinations as the window has them now.
ChannelPresets channelPresetsOf(WindowScope scope) =>
    ChannelPresets(scope.session.stations.value, scope.workspace.state.rows);

/// What the button says: none, all, the verticals, or how many.
String channelPresetLabel(AppLocalizations l10n, ChannelPresets presets) =>
    switch (presets.summary) {
      PresetSummary.none => l10n.waveChannelsNone,
      PresetSummary.all => l10n.waveAllChannels,
      PresetSummary.verticals => l10n.waveAllChannelsOnlyZ,
      PresetSummary.some => l10n.waveChannelsShown(n: presets.rows.length),
    };

/// A button that says which channels the rows show and opens the form that
/// replaces them.
class ChannelPresetMenu extends StatefulWidget {
  /// The button, in the window around it.
  const ChannelPresetMenu({this.variant = QnButtonVariant.outline, super.key});

  /// How the button looks.
  final QnButtonVariant variant;

  @override
  State<ChannelPresetMenu> createState() => _ChannelPresetMenuState();
}

class _ChannelPresetMenuState extends State<ChannelPresetMenu> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final Listenable _changes = Listenable.merge([
    _scope.session.stations,
    _scope.workspace.slice((state) => state.rows),
  ]);
  PresetChoice? _last;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _changes,
    builder: (context, _) {
      final l10n = AppLocalizations.of(context);
      final presets = channelPresetsOf(_scope);
      return QnPopover(
        width: 320,
        semanticLabel: l10n.waveChannelPresetsTip,
        content: (context, _) => ChannelPresetEditor(
          last: _last,
          onChoice: (choice) => _last = choice,
        ),
        anchor: (context, controller) => QnButton(
          label: channelPresetLabel(l10n, presets),
          trailingIcon: Icons.arrow_drop_down,
          variant: widget.variant,
          tooltip: l10n.waveChannelPresetsTip,
          reason: presets.isEmpty ? l10n.waveAllChannelsEmpty : null,
          expanded: controller.isOpen,
          onPressed: presets.isEmpty
              ? null
              : controller.isOpen
              ? controller.close
              : controller.open,
        ),
      );
    },
  );
}

/// The form as one entry of a menu.
QnMenuItem channelPresetSubmenu(AppLocalizations l10n, WindowScope scope) {
  final presets = channelPresetsOf(scope);
  return QnMenuItem.submenu(
    label: l10n.waveToolbarChannels,
    detail: channelPresetLabel(l10n, presets),
    reason: presets.isEmpty ? l10n.waveAllChannelsEmpty : null,
    children: [
      if (!presets.isEmpty)
        const QnMenuCustom(
          SizedBox(
            width: 304,
            child: Padding(
              padding: EdgeInsets.all(6),
              child: ChannelPresetEditor(),
            ),
          ),
        ),
    ],
  );
}

/// Which stations, components, sensors, bands and instruments get a row. Each
/// press replaces the rows at once.
class ChannelPresetEditor extends StatefulWidget {
  /// The form; it opens with [last] where the rows show no known combination,
  /// and reports each choice to [onChoice].
  const ChannelPresetEditor({this.last, this.onChoice, super.key});

  /// The choice it was left with.
  final PresetChoice? last;

  /// Told each new choice.
  final ValueChanged<PresetChoice>? onChoice;

  @override
  State<ChannelPresetEditor> createState() => _ChannelPresetEditorState();
}

class _ChannelPresetEditorState extends State<ChannelPresetEditor> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final Listenable _changes = Listenable.merge([
    _scope.session.stations,
    _scope.workspace.slice((state) => state.rows),
  ]);
  late PresetChoice _choice = channelPresetsOf(_scope).opening(widget.last);

  void _apply(ChannelPresets presets, PresetChoice choice) {
    setState(() => _choice = choice);
    widget.onChoice?.call(choice);
    _scope.workspace.applyPreset(presets.channels(choice));
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _changes,
    builder: (context, _) => _build(context, channelPresetsOf(_scope)),
  );

  Widget _build(BuildContext context, ChannelPresets presets) {
    final l10n = AppLocalizations.of(context);
    final spec = _choice.spec;
    final choice = (
      shownOnly: _choice.shownOnly && presets.offersShown,
      spec: spec,
    );
    // Rows changed elsewhere are no longer this combination: nothing is on.
    final inForce = presets.shows(choice);

    Widget option(String label, PresetChoice next, {int? stations}) {
      final count = stations ?? presets.channels(next).length;
      return QnButton(
        label: '$label ($count)',
        selected: inForce && next == choice,
        onPressed: count == 0 ? null : () => _apply(presets, next),
      );
    }

    PresetChoice sensor(ChannelSensor? sensor) => (
      shownOnly: choice.shownOnly,
      spec: ChannelFilterSpec(
        component: spec.component,
        sensor: sensor,
        band: spec.band,
        primaryOnly: spec.primaryOnly,
      ),
    );
    PresetChoice band(ChannelBand? band) => (
      shownOnly: choice.shownOnly,
      spec: ChannelFilterSpec(
        component: spec.component,
        sensor: spec.sensor,
        band: band,
        primaryOnly: spec.primaryOnly,
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        if (presets.offersShown)
          _Options(
            label: l10n.wavePresetGroupScope,
            children: [
              option(l10n.wavePresetsAllStations, (
                shownOnly: false,
                spec: spec,
              ), stations: presets.withChannels),
              option(l10n.wavePresetScopeShown, (
                shownOnly: true,
                spec: spec,
              ), stations: presets.shownStations.length),
            ],
          ),
        _Options(
          label: l10n.wavePresetGroupComponent,
          children: [
            for (final (component, label) in [
              (ChannelComponent.all, l10n.wavePresetOptAll),
              (ChannelComponent.z, l10n.wavePresetOptZ),
              (ChannelComponent.horizontal, l10n.wavePresetOptHorizontal),
            ])
              option(label, (
                shownOnly: choice.shownOnly,
                spec: ChannelFilterSpec(
                  component: component,
                  sensor: spec.sensor,
                  band: spec.band,
                  primaryOnly: spec.primaryOnly,
                ),
              )),
          ],
        ),
        if (presets.sensors.isNotEmpty)
          _Options(
            label: l10n.wavePresetGroupSensor,
            children: [
              option(l10n.wavePresetOptAll, sensor(null)),
              for (final value in presets.sensors)
                option(switch (value) {
                  ChannelSensor.velocity => l10n.wavePresetOptVelocity,
                  ChannelSensor.accel => l10n.wavePresetOptAccel,
                }, sensor(value)),
            ],
          ),
        if (presets.bands.length > 1)
          _Options(
            label: l10n.wavePresetGroupBand,
            children: [
              option(l10n.wavePresetOptAll, band(null)),
              for (final value in presets.bands)
                option(switch (value) {
                  ChannelBand.broadband => l10n.wavePresetOptBandB,
                  ChannelBand.high => l10n.wavePresetOptBandH,
                  ChannelBand.short => l10n.wavePresetOptBandS,
                }, band(value)),
            ],
          ),
        _Options(
          label: l10n.wavePresetGroupInstrument,
          children: [
            for (final (primaryOnly, label) in [
              (false, l10n.wavePresetOptAllInstruments),
              (true, l10n.wavePresetOptPrimaryOnly),
            ])
              option(label, (
                shownOnly: choice.shownOnly,
                spec: ChannelFilterSpec(
                  component: spec.component,
                  sensor: spec.sensor,
                  band: spec.band,
                  primaryOnly: primaryOnly,
                ),
              )),
          ],
        ),
        const Divider(height: 1),
        Wrap(
          spacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              l10n.wavePresetShownOfTotal(
                shown: presets.rows.length,
                total: presets.all.length,
              ),
              style: context.qnText.monoSmMuted,
            ),
            QnButton(
              label: l10n.waveAllChannels,
              onPressed:
                  presets.all.isEmpty || presets.summary == PresetSummary.all
                  ? null
                  : () => _apply(presets, (
                      shownOnly: false,
                      spec: const ChannelFilterSpec(),
                    )),
            ),
            QnButton(
              label: l10n.wavePresetClearShort,
              variant: QnButtonVariant.ghost,
              onPressed: presets.rows.isEmpty
                  ? null
                  : () => _scope.workspace.applyPreset(const []),
            ),
          ],
        ),
      ],
    );
  }
}

/// The choices of one question, and the question.
class _Options extends StatelessWidget {
  const _Options({required this.label, required this.children});

  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    explicitChildNodes: true,
    label: label,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(child: Text(label, style: context.qnText.smMuted)),
        Wrap(spacing: 4, children: children),
      ],
    ),
  );
}
