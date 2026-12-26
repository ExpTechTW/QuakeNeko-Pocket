/// Settings › Display.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Density, the span a live window starts with, and the spectrogram.
class DisplaySection extends StatelessWidget {
  /// The section.
  const DisplaySection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final config = context.read<ConfigMirror>();
    final density = context.select<ConfigMirror, Density>(
      (config) => config.density.value,
    );
    final display = context.select<ConfigMirror, DisplaySettings>(
      (config) => config.display.value,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingBlock(
          children: [
            SettingLabel(l10n.settingsDensity),
            SettingHint(l10n.settingsDensityTip),
            SettingChoices<Density>(
              semanticLabel: l10n.settingsDensity,
              value: density,
              onSelected: (density) => unawaited(
                config.updateDisplay((d) => d.copyWith(density: density)),
              ),
              options: [
                (Density.compact, l10n.settingsDensityCompact),
                (Density.standard, l10n.settingsDensityStandard),
                (Density.spacious, l10n.settingsDensitySpacious),
              ],
            ),
          ],
        ),
        SettingBlock(
          line: true,
          children: [
            SettingLabel(l10n.settingsStartupSpan),
            SettingHint(l10n.settingsStartupSpanTip),
            SettingChoices<double>(
              semanticLabel: l10n.settingsStartupSpan,
              value: startupSpanPresets
                  .where((span) => (display.startupSpanS - span).abs() < 1)
                  .firstOrNull,
              onSelected: (span) {
                unawaited(
                  config.updateDisplay((d) => d.copyWith(startupSpanS: span)),
                );
                final workspace = context.read<WorkspaceController>();
                if (workspace.isLive) workspace.setWindow(LiveWindow(span));
              },
              options: [
                for (final span in startupSpanPresets)
                  (span, _spanLabel(l10n, span)),
              ],
            ),
          ],
        ),
        SettingBlock(
          line: true,
          children: [
            SettingLabel(l10n.settingsSpectroPalette),
            SettingHint(l10n.settingsSpectroPaletteTip),
            _Palettes(
              value: display.spectroPalette,
              onSelected: (palette) => unawaited(
                config.updateDisplay(
                  (d) => d.copyWith(spectroPalette: palette),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Every preset is a whole number of minutes or hours.
String _spanLabel(AppLocalizations l10n, double seconds) => seconds >= 3600
    ? l10n.heliHours(n: '${seconds ~/ 3600}')
    : l10n.heliMinutes(n: '${seconds ~/ 60}');

/// The palettes as swatches, two in a row.
class _Palettes extends StatelessWidget {
  const _Palettes({required this.value, required this.onSelected});

  final SpectroPalette value;
  final ValueChanged<SpectroPalette> onSelected;

  static const double _gap = 6;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.settingsSpectroPalette,
      child: LayoutBuilder(
        builder: (context, constraints) => Wrap(
          spacing: _gap,
          runSpacing: _gap,
          children: [
            for (final palette in SpectroPalette.values)
              SizedBox(
                width: (constraints.maxWidth - _gap) / 2,
                child: QnPressable(
                  role: QnControlRole.choice,
                  fill: true,
                  selected: palette == value,
                  onPressed: () => onSelected(palette),
                  builder: (context, state) => _Swatch(
                    palette: palette,
                    label:
                        desktopText(l10n, 'settings.palette_${palette.wire}') ??
                        palette.wire,
                    selected: palette == value,
                    lit: state.lit,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.palette,
    required this.label,
    required this.selected,
    required this.lit,
  });

  final SpectroPalette palette;
  final String label;
  final bool selected;
  final bool lit;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: selected || lit ? colors.raised : null,
        borderRadius: QnRadius.all,
        border: Border.all(color: selected ? colors.accent : colors.border),
      ),
      child: Column(
        spacing: 6,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.qnText.sm.copyWith(
                    color: selected || lit
                        ? colors.foreground
                        : colors.mutedForeground,
                  ),
                ),
              ),
              if (selected)
                Icon(
                  Icons.check,
                  size: context.qnDensity.icon,
                  color: colors.accent,
                ),
            ],
          ),
          Container(
            height: 10,
            decoration: BoxDecoration(
              borderRadius: QnRadius.allSmall,
              gradient: LinearGradient(
                colors: [
                  for (final argb in spectroGradient(palette)) Color(argb),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
