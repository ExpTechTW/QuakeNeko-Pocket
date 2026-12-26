/// The spectrogram's colour range and window length, for every channel and for
/// single ones.
///
/// Both are engine settings, the same in every window. The parts are shared:
/// the toolbar's control and the settings page show [SpectroDbEditor], and a
/// channel's own settings show [SpectroWindowEditor] and
/// [ChannelSpectroDbEditor].
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/display/spectro_db.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/frame/frame_store.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/prefs.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/followed_draft.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// What the control shows: the colour range and the window (`dB Auto · 5s`),
/// how many channels have their own, and whether anything is not the default.
({String label, int channels, bool customised}) spectroDbSummary(
  AppLocalizations l10n,
  DisplaySettings display,
  ChannelOverrides overrides,
) {
  final range = display.spectroDb;
  final manual = range.mode == SpectroDbMode.manual;
  final db = manual
      ? l10n.waveSpectroDbRange(min: range.min.round(), max: range.max.round())
      : l10n.waveSpectroDbButtonAuto;
  final channels = _ownSettings(overrides).length;
  return (
    label: '$db · ${formatSpectroWindowS(display.spectroWindowS)}',
    channels: channels,
    customised:
        manual ||
        display.spectroWindowS != defaultSpectroWindowS ||
        channels > 0,
  );
}

/// The channels with a range or a window of their own.
Set<String> _ownSettings(ChannelOverrides overrides) => {
  ...overrides.spectroDb.keys,
  ...overrides.spectroWindowS.keys,
};

/// The toolbar button over [SpectroDbEditor]. Show it while a spectrogram is
/// on screen.
class SpectroDbControl extends StatelessWidget {
  /// A control for the wave rows, or for the one [channel] of a helicorder.
  const SpectroDbControl({this.channel, super.key});

  /// The helicorder's channel; null for the wave pane.
  final String? channel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final config = context.read<ConfigMirror>();
    return ListenableBuilder(
      listenable: Listenable.merge([config.display, config.channelOverrides]),
      builder: (context, _) {
        final summary = spectroDbSummary(
          l10n,
          config.display.value,
          config.channelOverrides.value,
        );
        return QnPopover(
          width: 348,
          padding: const EdgeInsets.all(10),
          semanticLabel: l10n.waveSpectroDb,
          content: (context, _) => SpectroDbEditor(channel: channel),
          anchor: (context, controller) => QnButton(
            label: summary.channels > 0
                ? '${summary.label} (${summary.channels})'
                : summary.label,
            semanticLabel: summary.channels > 0
                ? '${summary.label}, '
                      '${l10n.waveSpectroDbCustomCount(n: summary.channels)}'
                : null,
            tooltip: l10n.waveSpectroDbTip,
            trailingIcon: Icons.arrow_drop_down,
            variant: summary.customised
                ? QnButtonVariant.secondary
                : QnButtonVariant.ghost,
            expanded: controller.isOpen,
            onPressed: controller.isOpen ? controller.close : controller.open,
          ),
        );
      },
    );
  }
}

/// The control as one entry of a toolbar's `⋯`: a submenu holding the editor.
QnMenuItem spectroDbSubmenu(BuildContext context, {String? channel}) {
  final l10n = AppLocalizations.of(context);
  final config = context.read<ConfigMirror>();
  return QnMenuItem.submenu(
    label: l10n.waveSpectroDb,
    detail: spectroDbSummary(
      l10n,
      config.display.value,
      config.channelOverrides.value,
    ).label,
    children: [
      QnMenuCustom(
        SizedBox(
          width: 332,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: SpectroDbEditor(channel: channel),
          ),
        ),
      ),
    ],
  );
}

/// The settings of every spectrogram, and those of single channels.
class SpectroDbEditor extends StatefulWidget {
  /// An editor over the settings; [channel] as in [SpectroDbControl].
  const SpectroDbEditor({this.channel, super.key});

  /// The helicorder's channel; null lists the wave pane's spectrogram rows.
  final String? channel;

  @override
  State<SpectroDbEditor> createState() => _SpectroDbEditorState();
}

/// The parts of the top control.
enum _Tab { auto, manual, channels }

class _SpectroDbEditorState extends State<SpectroDbEditor> {
  late ConfigMirror _config;
  late WorkspaceController _workspace;
  ValueListenable<List<WaveRow>>? _rows;
  ValueListenable<FrameSlot>? _frames;
  SpectroRanges _ranges = SpectroRanges.none;
  bool _perChannel = false;
  String? _selected;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _config = context.read<ConfigMirror>();
    _workspace = context.read<WorkspaceController>();
    _rows ??= _workspace.slice((state) => state.rows);
    final store = context.read<FrameStore>();
    final frames = widget.channel == null ? store.wave : store.helicorder;
    if (!identical(frames, _frames)) {
      _frames?.removeListener(_onFrame);
      _frames = frames..addListener(_onFrame);
      _ranges = SpectroRanges.of(frames.value.frame);
    }
  }

  @override
  void dispose() {
    _frames?.removeListener(_onFrame);
    super.dispose();
  }

  /// A frame comes several times a second and its ranges seldom change.
  void _onFrame() {
    final next = SpectroRanges.of(_frames?.value.frame);
    if (!next.same(_ranges)) setState(() => _ranges = next);
  }

  /// A helicorder's rows are lines, all of the one channel.
  DbBounds? _rangeOf(String nslc) => widget.channel == null
      ? _ranges.byRow[nslc]
      : nslc == widget.channel
      ? _ranges.all
      : null;

  double? _rateOf(String nslc) => widget.channel == null
      ? _ranges.rates[nslc]
      : nslc == widget.channel
      ? _ranges.rates.values.firstOrNull
      : null;

  void _setGlobalManual(DbBounds bounds) => unawaited(
    _config.updateDisplay(
      (display) => display.copyWith(spectroDb: _manual(bounds)),
    ),
  );

  void _setGlobalMode(SpectroDbMode mode) {
    setState(() => _perChannel = false);
    final auto = _ranges.all;
    if (mode == SpectroDbMode.manual &&
        auto != null &&
        _config.view.display.spectroDb.mode != SpectroDbMode.manual) {
      // Starts from what is on screen, so that nothing jumps.
      _setGlobalManual(auto);
      return;
    }
    unawaited(
      _config.updateDisplay(
        (display) =>
            display.copyWith(spectroDb: display.spectroDb.copyWith(mode: mode)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      _config.display,
      _config.channelOverrides,
      _rows,
    ]),
    builder: (context, _) => _build(context, AppLocalizations.of(context)),
  );

  Widget _build(BuildContext context, AppLocalizations l10n) {
    final display = _config.display.value;
    final overrides = _config.channelOverrides.value;
    final own = _ownSettings(overrides);
    final manual = display.spectroDb.mode == SpectroDbMode.manual;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        _Ends(
          children: [
            QnSegmented<_Tab>(
              semanticLabel: l10n.waveSpectroDb,
              value: _perChannel
                  ? null
                  : manual
                  ? _Tab.manual
                  : _Tab.auto,
              onSelected: (tab) => _setGlobalMode(
                tab == _Tab.manual ? SpectroDbMode.manual : SpectroDbMode.auto,
              ),
              // On the channels' page the check says which one still holds for
              // the rest.
              segments: [
                QnSegment(
                  value: _Tab.auto,
                  label: l10n.waveSpectroDbAuto,
                  icon: _perChannel && !manual ? Icons.check : null,
                ),
                QnSegment(
                  value: _Tab.manual,
                  label: l10n.waveSpectroDbManual,
                  icon: _perChannel && manual ? Icons.check : null,
                ),
              ],
            ),
            QnButton(
              label: own.isEmpty
                  ? l10n.waveSpectroDbSolo
                  : '${l10n.waveSpectroDbSolo} (${own.length})',
              icon: Icons.tune,
              selected: _perChannel,
              onPressed: () => setState(() => _perChannel = true),
            ),
          ],
        ),
        if (_perChannel)
          ..._channels(context, l10n, display, overrides, own)
        else
          ..._global(context, l10n, display, own),
      ],
    );
  }

  List<Widget> _global(
    BuildContext context,
    AppLocalizations l10n,
    DisplaySettings display,
    Set<String> own,
  ) {
    final auto = _ranges.all;
    return [
      SpectroWindowEditor(
        globalWindowS: display.spectroWindowS,
        onChanged: (seconds) {
          if (seconds == null) return;
          unawaited(
            _config.updateDisplay(
              (display) => display.copyWith(spectroWindowS: seconds),
            ),
          );
        },
      ),
      const _Line(),
      Row(
        spacing: 6,
        children: [
          Expanded(
            child: Text(
              l10n.waveSpectroDbGlobalHint,
              style: context.qnText.microMuted,
            ),
          ),
          if (auto != null)
            QnButton(
              label: l10n.waveSpectroDbCapture,
              tooltip: l10n.waveSpectroDbCaptureTip,
              onPressed: () => _setGlobalManual(auto),
            ),
        ],
      ),
      SpectroDbSliders(
        palette: display.spectroPalette,
        range: _shown(display.spectroDb, auto),
        onChanged: _setGlobalManual,
      ),
      if (own.isNotEmpty) ...[
        const _Line(),
        _Ends(
          children: [
            Text(
              l10n.waveSpectroDbCustomCount(n: own.length),
              style: context.qnText.sm.copyWith(color: context.qnColors.accent),
            ),
            QnButton(
              label: l10n.waveSpectroDbManageSolo,
              onPressed: () => setState(() => _perChannel = true),
            ),
            _resetAll(l10n),
          ],
        ),
      ],
    ];
  }

  Widget _resetAll(AppLocalizations l10n) => QnButton(
    label: l10n.waveSpectroDbResetChannels,
    icon: Icons.replay,
    onPressed: () => unawaited(_config.clearChannelOverrides()),
  );

  List<Widget> _channels(
    BuildContext context,
    AppLocalizations l10n,
    DisplaySettings display,
    ChannelOverrides overrides,
    Set<String> own,
  ) {
    final onScreen = widget.channel == null
        ? {
            for (final row in _workspace.state.rows)
              if (row.kind == RowKind.spectrogram) row.nslc,
          }
        : {widget.channel!};
    // The rows shown now, then those with settings that are not shown.
    final channels = {...onScreen, ...own};
    final hint = Text(
      l10n.waveSpectroDbSoloHint,
      style: context.qnText.microMuted,
    );
    if (channels.isEmpty) {
      return [
        hint,
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            l10n.waveSpectroDbSoloEmpty,
            textAlign: TextAlign.center,
            style: context.qnText.smMuted,
          ),
        ),
      ];
    }
    final selected = channels.contains(_selected)
        ? _selected!
        : channels.firstWhere(own.contains, orElse: () => channels.first);
    return [
      hint,
      Container(
        constraints: const BoxConstraints(maxHeight: 148),
        decoration: BoxDecoration(
          borderRadius: QnRadius.all,
          border: Border.all(color: context.qnColors.border),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final nslc in channels)
                _channelRow(
                  context,
                  l10n,
                  nslc,
                  display: display,
                  db: overrides.spectroDb[nslc],
                  windowS: overrides.spectroWindowS[nslc],
                  selected: nslc == selected,
                  onScreen: onScreen.contains(nslc),
                ),
            ],
          ),
        ),
      ),
      Row(
        spacing: 8,
        children: [
          Text(rowLabel(selected), style: context.qnText.monoSm),
          Expanded(
            child: Text(
              selected,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: context.qnText.monoMicroMuted,
            ),
          ),
        ],
      ),
      SpectroWindowEditor(
        // Another channel, another draft.
        key: ValueKey(('window', selected)),
        perChannel: true,
        globalWindowS: display.spectroWindowS,
        ownWindowS: overrides.spectroWindowS[selected],
        rate: _rateOf(selected),
        onChanged: (seconds) => unawaited(
          _config.updateChannel(
            selected,
            spectroWindowS: seconds == null
                ? const Change.clear()
                : Change.set(seconds),
          ),
        ),
      ),
      const _Line(),
      ChannelSpectroDbEditor(
        key: ValueKey(('db', selected)),
        nslc: selected,
        autoRange: _rangeOf(selected),
      ),
      if (own.isNotEmpty)
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: _resetAll(l10n),
        ),
    ];
  }

  Widget _channelRow(
    BuildContext context,
    AppLocalizations l10n,
    String nslc, {
    required DisplaySettings display,
    required SpectroDbRange? db,
    required double? windowS,
    required bool selected,
    required bool onScreen,
  }) {
    final colors = context.qnColors;
    final text = context.qnText;
    final own = db != null || windowS != null;
    final range = db ?? display.spectroDb;
    final auto = _rangeOf(nslc);
    final shown = range.mode == SpectroDbMode.manual
        ? '${range.min.round()}–${range.max.round()}'
        : auto == null
        ? '—'
        : '${auto.min}–${auto.max}';
    return Row(
      children: [
        Expanded(
          child: QnListRow.custom(
            divider: false,
            selected: selected,
            onTap: () => setState(() => _selected = nslc),
            child: Row(
              spacing: 6,
              children: [
                Icon(
                  Icons.circle,
                  size: 6,
                  color: own ? colors.accent : colors.border,
                ),
                Expanded(
                  child: Text(
                    rowLabel(nslc),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.monoSm,
                  ),
                ),
                if (!onScreen)
                  Text(l10n.waveSpectroDbOffscreen, style: text.microMuted),
                Text(
                  formatSpectroWindowS(windowS ?? display.spectroWindowS),
                  style: windowS == null
                      ? text.monoMicroMuted
                      : text.monoMicro.copyWith(color: colors.accent),
                ),
                Text(shown, style: text.monoMicroMuted),
              ],
            ),
          ),
        ),
        if (own)
          QnButton.icon(
            icon: Icons.replay,
            tooltip: l10n.waveSpectroDbFollowGlobal,
            onPressed: () => unawaited(
              _config.updateChannel(
                nslc,
                spectroDb: const Change.clear(),
                spectroWindowS: const Change.clear(),
              ),
            ),
          ),
      ],
    );
  }
}

SpectroDbRange _manual(DbBounds bounds) => SpectroDbRange(
  mode: SpectroDbMode.manual,
  min: bounds.min.toDouble(),
  max: bounds.max.toDouble(),
);

/// The range in force: the user's, or the engine's where it chooses and has.
({double min, double max}) _shown(SpectroDbRange range, DbBounds? auto) =>
    range.mode == SpectroDbMode.manual || auto == null
    ? (min: range.min, max: range.max)
    : (min: auto.min.toDouble(), max: auto.max.toDouble());

/// The length of the window each spectrum is taken over.
class SpectroWindowEditor extends StatelessWidget {
  /// An editor of the common length, or with [perChannel] of one channel's.
  const SpectroWindowEditor({
    required this.globalWindowS,
    required this.onChanged,
    this.ownWindowS,
    this.perChannel = false,
    this.rate,
    super.key,
  });

  /// The common length, seconds.
  final double globalWindowS;

  /// The channel's own, null while it follows the common one.
  final double? ownWindowS;

  /// Whether this edits one channel.
  final bool perChannel;

  /// The channel's sample rate, to say what the length means.
  final double? rate;

  /// Called with a new length; null to follow the common one again.
  final ValueChanged<double?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final own = perChannel ? ownWindowS : null;
    final effective = own ?? globalWindowS;
    final hint = spectroWindowHint(effective, rate);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Ends(
          children: [
            Wrap(
              spacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(l10n.waveSpectroWindow, style: text.sm),
                if (perChannel)
                  _OwnChip(
                    own: own != null,
                    label: own != null
                        ? '${l10n.waveSpectroDbSoloBadge} '
                              '${formatSpectroWindowS(own)}'
                        : '${l10n.waveSpectroDbChannelGlobal} '
                              '${formatSpectroWindowS(globalWindowS)}',
                  ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                if (perChannel)
                  QnButton.icon(
                    icon: Icons.replay,
                    tooltip: l10n.waveSpectroDbFollowGlobal,
                    reason: l10n.waveSpectroDbChannelGlobal,
                    onPressed: own == null ? null : () => onChanged(null),
                  ),
                SizedBox(
                  width: 76,
                  child: _NumberField(
                    value: spectroNumber(effective),
                    semanticLabel: l10n.waveSpectroWindow,
                    unit: 's',
                    onNumber: (seconds) {
                      if (seconds >= minSpectroWindowS &&
                          seconds <= maxSpectroWindowS) {
                        onChanged(normalizeSpectroWindowS(seconds));
                      }
                    },
                    onLeave: (seconds) {
                      if (seconds <= 0) return false;
                      onChanged(
                        normalizeSpectroWindowS(seconds, fallback: effective),
                      );
                      return true;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
        QnSegmented<double>(
          semanticLabel: l10n.waveSpectroWindow,
          fill: true,
          // None is on while a channel follows: its own length is not set.
          value: perChannel && own == null
              ? null
              : spectroWindowPresets
                    .where((preset) => (preset - effective).abs() < 1e-6)
                    .firstOrNull,
          onSelected: onChanged,
          segments: [
            for (final preset in spectroWindowPresets)
              QnSegment(value: preset, label: formatSpectroWindowS(preset)),
          ],
        ),
        if (hint != null) Text(hint, style: text.monoMicroMuted),
      ],
    );
  }
}

/// One channel's colour range: the common one, its own bounds, or the
/// engine's choice even while the common one is manual.
class ChannelSpectroDbEditor extends StatelessWidget {
  /// The editor of channel [nslc].
  const ChannelSpectroDbEditor({
    required this.nslc,
    required this.autoRange,
    super.key,
  });

  /// The channel.
  final String nslc;

  /// What the engine chose for it; null while it is not drawn.
  final DbBounds? autoRange;

  @override
  Widget build(BuildContext context) {
    final config = context.read<ConfigMirror>();
    return ListenableBuilder(
      listenable: Listenable.merge([config.display, config.channelOverrides]),
      builder: (context, _) => _build(context, config),
    );
  }

  Widget _build(BuildContext context, ConfigMirror config) {
    final l10n = AppLocalizations.of(context);
    final display = config.display.value;
    final global = display.spectroDb;
    final own = config.channelOverrides.value.spectroDb[nslc];
    final range = _shown(own ?? global, autoRange);
    void set(SpectroDbRange? next) => unawaited(
      config.updateChannel(
        nslc,
        spectroDb: next == null ? const Change.clear() : Change.set(next),
      ),
    );
    final auto = autoRange;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Ends(
          children: [
            Wrap(
              spacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(l10n.waveSpectroDbShort, style: context.qnText.sm),
                _OwnChip(
                  own: own != null,
                  label: own != null
                      ? l10n.waveSpectroDbChannelCustom
                      : global.mode == SpectroDbMode.manual
                      ? '${l10n.waveSpectroDbChannelGlobal} '
                            '${global.min.round()}–${global.max.round()}'
                      : l10n.waveSpectroDbChannelGlobal,
                ),
              ],
            ),
            if (auto != null)
              QnButton(
                label: l10n.waveSpectroDbCapture,
                tooltip: l10n.waveSpectroDbCaptureTip,
                onPressed: () => set(_manual(auto)),
              ),
          ],
        ),
        QnSegmented<SpectroDbMode?>(
          semanticLabel: l10n.waveSpectroDbSolo,
          fill: true,
          value: own?.mode,
          onSelected: (mode) => switch (mode) {
            null => set(null),
            SpectroDbMode.auto => set(
              SpectroDbRange(
                min: range.min.roundToDouble(),
                max: range.max.roundToDouble(),
              ),
            ),
            SpectroDbMode.manual => set(
              SpectroDbRange(
                mode: SpectroDbMode.manual,
                min: auto?.min.toDouble() ?? range.min.roundToDouble(),
                max: auto?.max.toDouble() ?? range.max.roundToDouble(),
              ),
            ),
          },
          segments: [
            QnSegment(value: null, label: l10n.waveSpectroDbFollowGlobal),
            QnSegment(
              value: SpectroDbMode.manual,
              label: l10n.waveSpectroDbSoloManual,
            ),
            QnSegment(
              value: SpectroDbMode.auto,
              label: l10n.waveSpectroDbSoloAuto,
            ),
          ],
        ),
        SpectroDbSliders(
          palette: display.spectroPalette,
          range: range,
          onChanged: (bounds) => set(_manual(bounds)),
        ),
      ],
    );
  }
}

/// The colours with the range under them, and a slider and a number for each
/// end. Moving either end makes the range manual.
class SpectroDbSliders extends StatelessWidget {
  /// Sliders over [range].
  const SpectroDbSliders({
    required this.palette,
    required this.range,
    required this.onChanged,
    super.key,
  });

  /// The colours.
  final SpectroPalette palette;

  /// The range in force, dB.
  final ({double min, double max}) range;

  /// Called with the range the user makes.
  final ValueChanged<DbBounds> onChanged;

  void _emit(double min, double max) {
    final bounds = clampDbBounds(min, max);
    if (bounds != null) onChanged(bounds);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final (:min, :max) = range;
    final ends = dbSliderEnds(min, max);
    // An end that meets the other pushes it along.
    void setMin(double next) => _emit(next, math.max(max, next + 1));
    void setMax(double next) => _emit(math.min(min, next - 1), next);
    TableRow row(
      String label, {
      required double value,
      required double from,
      required double to,
      required ValueChanged<double> onNumber,
    }) => TableRow(
      children: [
        ExcludeSemantics(child: Text(label, style: text.smMuted)),
        _DbSlider(
          semanticLabel: label,
          value: value,
          min: from,
          max: to,
          onChanged: onNumber,
        ),
        _NumberField(
          value: '${value.round()}',
          semanticLabel: label,
          onNumber: onNumber,
          // Leaving the field shows the end that holds.
          onLeave: (_) => false,
        ),
      ],
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 2,
      children: [
        const SizedBox(height: 4),
        SpectroGradientBar(palette: palette),
        Row(
          spacing: 6,
          children: [
            Text('${min.round()} dB', style: text.monoMicroMuted),
            Expanded(
              child: Text(
                l10n.waveSpectroDbRef,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: text.monoMicroMuted,
              ),
            ),
            Text('${max.round()} dB', style: text.monoMicroMuted),
          ],
        ),
        Table(
          columnWidths: const {
            0: IntrinsicColumnWidth(),
            1: FlexColumnWidth(),
            2: FixedColumnWidth(64),
          },
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            row(
              l10n.waveSpectroDbMin,
              value: min,
              from: ends.min,
              to: ends.max - 1,
              onNumber: setMin,
            ),
            row(
              l10n.waveSpectroDbMax,
              value: max,
              from: ends.min + 1,
              to: ends.max,
              onNumber: setMax,
            ),
          ],
        ),
      ],
    );
  }
}

/// The colours of a spectrogram from low to high, lying or standing.
class SpectroGradientBar extends StatelessWidget {
  /// A bar [thickness] thick.
  const SpectroGradientBar({
    required this.palette,
    this.axis = Axis.horizontal,
    this.thickness = 10,
    super.key,
  });

  /// The colours.
  final SpectroPalette palette;

  /// Which way it runs: low at the start, or at the bottom.
  final Axis axis;

  /// Its size across.
  final double thickness;

  @override
  Widget build(BuildContext context) {
    final lying = axis == Axis.horizontal;
    return ExcludeSemantics(
      child: Container(
        width: lying ? null : thickness,
        height: lying ? thickness : null,
        decoration: BoxDecoration(
          borderRadius: QnRadius.allSmall,
          border: Border.all(
            color: context.qnColors.foreground.withValues(alpha: 0.2),
          ),
          gradient: LinearGradient(
            begin: lying ? Alignment.centerLeft : Alignment.bottomCenter,
            end: lying ? Alignment.centerRight : Alignment.topCenter,
            colors: [for (final argb in spectroGradient(palette)) Color(argb)],
          ),
        ),
      ),
    );
  }
}

/// Whether a value is the channel's own, in words and, when it is, in accent.
class _OwnChip extends StatelessWidget {
  const _OwnChip({required this.own, required this.label});

  final bool own;
  final String label;

  @override
  Widget build(BuildContext context) =>
      QnChip(label: label, color: own ? context.qnColors.accent : null);
}

/// A line with its first part at the start and its last at the end, on two
/// lines where the words of a language need them.
class _Ends extends StatelessWidget {
  const _Ends({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 6,
    runSpacing: 4,
    alignment: WrapAlignment.spaceBetween,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: children,
  );
}

class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) =>
      SizedBox(height: 1, child: ColoredBox(color: context.qnColors.border));
}

/// A slider of whole decibels that follows a setting.
///
/// The setting makes a round trip through the engine, so the thumb shows the
/// finger's value until the engine's next one: following at once would pull it
/// back under a moving finger.
class _DbSlider extends StatefulWidget {
  const _DbSlider({
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    required this.semanticLabel,
  });

  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;
  final String semanticLabel;

  @override
  State<_DbSlider> createState() => _DbSliderState();
}

class _DbSliderState extends State<_DbSlider> {
  late DraftState<double> _draft = initialDraft(widget.value);

  @override
  void didUpdateWidget(_DbSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    _draft = seeDraft(_draft, widget.value);
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: QnDensity.minTouch,
    child: Semantics(
      label: widget.semanticLabel,
      child: Slider(
        value: _draft.draft.clamp(widget.min, widget.max),
        min: widget.min,
        max: widget.max,
        semanticFormatterCallback: (value) => '${value.round()} dB',
        onChanged: (value) {
          final next = value.roundToDouble();
          if (_draft.dirty && _draft.draft == next) return;
          setState(() => _draft = editDraft(_draft, next));
          widget.onChanged(next);
        },
        onChangeEnd: (_) => setState(() => _draft = commitDraft(_draft)),
      ),
    ),
  );
}

/// A number that follows a setting until the user types.
class _NumberField extends StatefulWidget {
  const _NumberField({
    required this.value,
    required this.semanticLabel,
    required this.onNumber,
    required this.onLeave,
    this.unit,
  });

  /// The setting as text.
  final String value;

  final String semanticLabel;
  final String? unit;

  /// Called with every number that is typed.
  final ValueChanged<double> onNumber;

  /// Called with the number when the field is left; whether it was taken. The
  /// field shows the setting again when it was not.
  final bool Function(double number) onLeave;

  @override
  State<_NumberField> createState() => _NumberFieldState();
}

class _NumberFieldState extends State<_NumberField> {
  late DraftState<String> _draft = initialDraft(widget.value);
  late final TextEditingController _text = TextEditingController(
    text: _draft.draft,
  );

  @override
  void didUpdateWidget(_NumberField oldWidget) {
    super.didUpdateWidget(oldWidget);
    _take(seeDraft(_draft, widget.value));
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _take(DraftState<String> next) {
    _draft = next;
    if (_text.text != next.draft) _text.text = next.draft;
  }

  /// A comma is the decimal mark on half the keyboards this runs on.
  static double? _parse(String raw) {
    final value = double.tryParse(raw.trim().replaceFirst(',', '.'));
    return value != null && value.isFinite ? value : null;
  }

  void _leave() {
    if (!_draft.dirty) return;
    final number = _parse(_draft.draft);
    final taken = number != null && widget.onLeave(number);
    _take(taken ? commitDraft(_draft) : cancelDraft(_draft));
  }

  @override
  Widget build(BuildContext context) => QnTextField(
    controller: _text,
    semanticLabel: widget.semanticLabel,
    mono: true,
    keyboardType: const TextInputType.numberWithOptions(
      signed: true,
      decimal: true,
    ),
    textInputAction: TextInputAction.done,
    trailing: widget.unit == null
        ? null
        : Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: Text(widget.unit!, style: context.qnText.microMuted),
          ),
    onChanged: (raw) {
      _draft = editDraft(_draft, raw);
      final number = _parse(raw);
      if (number != null) widget.onNumber(number);
    },
    onSubmitted: (_) => _leave(),
    onBlur: _leave,
  );
}
