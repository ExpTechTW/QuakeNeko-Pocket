/// The settings of one wave row, as a dialog.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/display/spectro_db.dart';
import 'package:quakeneko_pocket/core/engine/frame/frame_store.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/channel/domain/channel_report.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_db_control.dart';

/// Opens the settings of the wave row [nslc] over the page of [context], which
/// is in a window's `windowProviders`.
///
/// [onOpenHelicorder] opens the helicorder of the channel; the dialog has
/// closed by then.
Future<void> showChannelSettings(
  BuildContext context,
  String nslc, {
  required ValueChanged<String> onOpenHelicorder,
}) {
  final scope = context.read<WindowScope>();
  return showQnModal<void>(
    context,
    // The dialog's route is beside the page and not under its providers.
    builder: (context, close) => MultiProvider(
      providers: windowProviders(scope),
      child: ChannelSettingsDialog(
        nslc: nslc,
        onClose: close,
        onOpenHelicorder: onOpenHelicorder,
      ),
    ),
  );
}

/// How the wave row [nslc] is drawn, and what else there is to do with it.
///
/// The view type is the page's; the spectrogram's window and colour range are
/// the channel's own, in every window. Reads the `windowProviders`, and closes
/// when the row is gone.
class ChannelSettingsDialog extends StatefulWidget {
  /// The settings of [nslc].
  const ChannelSettingsDialog({
    required this.nslc,
    required this.onClose,
    required this.onOpenHelicorder,
    super.key,
  });

  /// `NET.STA.LOC.CHA`.
  final String nslc;

  /// Closes it.
  final VoidCallback onClose;

  /// Opens the helicorder of the channel.
  final ValueChanged<String> onOpenHelicorder;

  @override
  State<ChannelSettingsDialog> createState() => _ChannelSettingsDialogState();
}

class _ChannelSettingsDialogState extends State<ChannelSettingsDialog> {
  late final ConfigMirror _config = context.read<ConfigMirror>();
  late final EngineSession _session = context.read<EngineSession>();
  late final WorkspaceController _workspace = context
      .read<WorkspaceController>();
  late final ValueListenable<List<WaveRow>> _rows = _workspace.slice(
    (state) => state.rows,
  );
  late final ValueListenable<FrameSlot> _frames = context
      .read<FrameStore>()
      .wave;
  late SpectroRanges _ranges = SpectroRanges.of(_frames.value.frame);
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    _frames.addListener(_onFrame);
    _rows.addListener(_onRows);
  }

  @override
  void dispose() {
    _frames.removeListener(_onFrame);
    _rows.removeListener(_onRows);
    super.dispose();
  }

  /// A frame comes several times a second and its ranges seldom change.
  void _onFrame() {
    final next = SpectroRanges.of(_frames.value.frame);
    if (!next.same(_ranges)) setState(() => _ranges = next);
  }

  void _onRows() {
    if (_kindOf(_rows.value) == null) _close();
  }

  /// Once: removing the row closes it, and so does the row's absence.
  void _close() {
    if (_closed) return;
    _closed = true;
    widget.onClose();
  }

  RowKind? _kindOf(List<WaveRow> rows) =>
      rows.where((row) => row.nslc == widget.nslc).firstOrNull?.kind;

  /// Where the station is; null without coordinates.
  ({double lat, double lon})? get _position {
    final key = stationKey(widget.nslc);
    final station = _session.stations.value
        .where((s) => netStaKey(s.net, s.sta) == key)
        .firstOrNull;
    final lat = station?.lat;
    final lon = station?.lon;
    return lat == null || lon == null || !lat.isFinite || !lon.isFinite
        ? null
        : (lat: lat, lon: lon);
  }

  void _setOwn({
    Change<SpectroDbRange>? spectroDb,
    Change<double>? spectroWindowS,
  }) => unawaited(
    _config.updateChannel(
      widget.nslc,
      spectroDb: spectroDb,
      spectroWindowS: spectroWindowS,
    ),
  );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      _rows,
      _config.display,
      _config.channelOverrides,
      _session.stations,
    ]),
    builder: (context, _) => _build(context, AppLocalizations.of(context)),
  );

  Widget _build(BuildContext context, AppLocalizations l10n) {
    final nslc = widget.nslc;
    final overrides = _config.channelOverrides.value;
    final custom =
        overrides.spectroDb.containsKey(nslc) ||
        overrides.spectroWindowS.containsKey(nslc);
    final kind = _kindOf(_rows.value) ?? RowKind.wave;
    final rate = _ranges.rates[nslc];
    // What is drawn keeps its settings, even while the frame of a new view
    // type is still on its way.
    final spectrogram =
        kind == RowKind.spectrogram || _ranges.byRow.containsKey(nslc);
    final screen = MediaQuery.sizeOf(context);
    final phone = screen.shortestSide < 600;
    return QnModalFrame(
      title: rowLabel(nslc),
      subtitle: rate == null
          ? nslc
          : '$nslc · ${hertzText((rate * 10).roundToDouble() / 10)}',
      size: phone ? QnModalSize.md : QnModalSize.sm,
      fillHeight: phone,
      onClose: _close,
      headerActions: [
        if (custom) ...[
          if (screen.width >= 480)
            QnChip(
              label: l10n.waveChannelSettingsCustomized,
              color: context.qnColors.accent,
            ),
          QnButton(
            icon: Icons.replay,
            label: l10n.waveChannelSettingsReset,
            variant: QnButtonVariant.ghost,
            onPressed: () => _setOwn(
              spectroDb: const Change.clear(),
              spectroWindowS: const Change.clear(),
            ),
          ),
        ],
      ],
      child: LayoutBuilder(
        builder: (context, constraints) {
          final view = _view(context, l10n, kind);
          final last = _actions(l10n);
          final parts = spectrogram ? _spectrogram(rate) : null;
          if (constraints.maxWidth < 560) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [view, ...?parts, last],
            );
          }
          // Side by side everything fits a phone in landscape, and the view
          // type stays under the finger that changes it.
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: [view, if (parts != null) last],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: parts ?? [last],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _view(BuildContext context, AppLocalizations l10n, RowKind kind) {
    QnSegmented<RowKind> choice(List<RowKind> kinds) => QnSegmented(
      semanticLabel: l10n.waveView,
      fill: true,
      value: kinds.contains(kind) ? kind : null,
      onSelected: (kind) => _workspace.setKind([widget.nslc], kind),
      segments: [
        for (final kind in kinds)
          QnSegment(
            value: kind,
            label: switch (kind) {
              RowKind.wave => l10n.waveKindWave,
              RowKind.spectra => l10n.waveKindSpectra,
              RowKind.spectrogram => l10n.waveKindSpectrogram,
              RowKind.particleMotion => l10n.waveKindParticle,
            },
          ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 6,
          children: [
            Text(l10n.waveView, style: context.qnText.sm),
            if (_rows.value.length > 1)
              QnButton(
                label: l10n.waveViewApplyAll,
                variant: QnButtonVariant.link,
                onPressed: () => _workspace.setAllKind(kind),
              ),
          ],
        ),
        // Two and two: the four names do not fit one line in English.
        choice(const [RowKind.wave, RowKind.spectra]),
        choice(const [RowKind.spectrogram, RowKind.particleMotion]),
      ],
    );
  }

  List<Widget> _spectrogram(double? rate) => [
    SpectroWindowEditor(
      perChannel: true,
      globalWindowS: _config.display.value.spectroWindowS,
      ownWindowS: _config.channelOverrides.value.spectroWindowS[widget.nslc],
      rate: rate,
      onChanged: (seconds) => _setOwn(
        spectroWindowS: seconds == null
            ? const Change.clear()
            : Change.set(seconds),
      ),
    ),
    ChannelSpectroDbEditor(
      nslc: widget.nslc,
      autoRange: _ranges.byRow[widget.nslc],
    ),
  ];

  Widget _actions(AppLocalizations l10n) {
    final position = _position;
    void leave(VoidCallback then) {
      _close();
      then();
    }

    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [
        QnButton(
          icon: Icons.view_headline,
          label: l10n.waveChannelActionHeli,
          onPressed: () => leave(() => widget.onOpenHelicorder(widget.nslc)),
        ),
        QnButton(
          icon: Icons.place_outlined,
          label: l10n.waveChannelActionMap,
          reason: position == null ? l10n.waveStatusDescNoLocation : null,
          onPressed: position == null
              ? null
              : () => leave(() => _workspace.showOnMap(position)),
        ),
        QnButton(
          icon: Icons.delete_outline,
          label: l10n.waveRemoveRow,
          variant: QnButtonVariant.destructive,
          onPressed: () => leave(() => _workspace.removeRows([widget.nslc])),
        ),
      ],
    );
  }
}
