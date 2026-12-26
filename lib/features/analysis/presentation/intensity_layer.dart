/// The map's intensity mode, for the page that owns the map.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/analysis/domain/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/intensity_controller.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/intensity_marks.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/intensity_widgets.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The closest the map goes by itself, as for an event.
const double _maxZoom = 6.8;

/// The intensity mode, as [IntensityLayer] gives it to the map's page.
class IntensityModeView {
  /// Everything the page puts on and around its map.
  const IntensityModeView({
    required this.active,
    required this.overlay,
    required this.scale,
    required this.onScale,
    required this.shareReason,
    required this.onShare,
    required this.onTap,
    required this.onHover,
    required this.tip,
    required this.caption,
    required this.legend,
  });

  /// Whether the map is in this mode. Its other layers are then empty, but for
  /// the open event's epicentre.
  final bool active;

  /// The marks, to be drawn over everything else. In the other mode the layer
  /// is there without a mark: adding and removing it would build the map's
  /// style again.
  final MapOverlay overlay;

  /// The scale on the map.
  final IntensityScaleId scale;

  /// Changes it, for every window.
  final ValueChanged<IntensityScaleId> onScale;

  /// What the share button says, or why it is off.
  final String shareReason;

  /// Shares the map that is shown; null while it has no station.
  final VoidCallback? onShare;

  /// A touch of the map. It opens the tip of the station there, and closes the
  /// one that is open anywhere else.
  final ValueChanged<MapTouch> onTap;

  /// A mouse on the map. The tip is then of the station it stands on.
  final ValueChanged<MapTouch?> onHover;

  /// The open tip, and the station it belongs to.
  final ({LatLon at, Widget child})? tip;

  /// What was read, for the map's upper left corner.
  final Widget caption;

  /// The legend, without a frame.
  final Widget legend;

  /// The entries of the scale's menu.
  List<QnMenuEntry> scaleEntries(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      for (final id in IntensityScaleId.values)
        QnMenuItem(
          label: intensityScaleName(id, l10n),
          checked: id == scale,
          onPressed: () => onScale(id),
        ),
    ];
  }

  /// The scale's menu for a toolbar.
  Widget scaleMenu(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = intensityScaleName(scale, l10n);
    return QnMenuButton(
      label: name,
      semanticLabel: '${l10n.mapScale}: $name',
      tooltip: l10n.mapScale,
      entries: scaleEntries,
    );
  }

  /// The share button for a toolbar.
  Widget shareButton(BuildContext context) => QnButton(
    label: AppLocalizations.of(context).mapShareIntensity,
    icon: Icons.ios_share,
    variant: QnButtonVariant.ghost,
    onPressed: onShare,
    reason: shareReason,
  );

  /// The share button in a toolbar's menu.
  QnMenuItem shareEntry(BuildContext context) => QnMenuItem(
    label: AppLocalizations.of(context).mapShareIntensity,
    icon: Icons.ios_share,
    onPressed: onShare,
    reason: onShare == null ? shareReason : null,
  );
}

/// Reads the intensities while the map is in that mode, moves the map to the
/// stations that were read, and builds the page around both.
///
/// The map stays the page's own, one for both modes. Reads the window's
/// providers.
class IntensityLayer extends StatefulWidget {
  /// The mode on the map that [map] moves. Nothing is read while the map is
  /// not [visible].
  const IntensityLayer({
    required this.map,
    required this.visible,
    required this.builder,
    super.key,
  });

  /// The map's controller.
  final QnMapController map;

  /// Whether anybody can see the map.
  final bool visible;

  /// Builds the page.
  final Widget Function(BuildContext context, IntensityModeView mode) builder;

  @override
  State<IntensityLayer> createState() => _IntensityLayerState();
}

class _IntensityLayerState extends State<IntensityLayer> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final ConfigMirror _config = context.read<ConfigMirror>();
  late final WorkspaceController _workspace = context
      .read<WorkspaceController>();
  late final IntensityController _reader = IntensityController(
    engine: _scope.window,
    progress: _scope.session.intensityProgress,
    window: () => measuredWindow(_workspace.state.window, _scope.now),
  );

  /// The set of stations the map last went to.
  String? _framed;

  /// The station whose tip is open.
  String? _touched;

  /// The station under a mouse.
  String? _hovered;

  /// The marks on the map and what they were made of. The map writes them
  /// again only when they are another object.
  IntensityMarks? _marks;
  Object? _marksOf;

  @override
  void initState() {
    super.initState();
    _config.map.addListener(_follow);
    _reader.addListener(_follow);
    _follow();
  }

  @override
  void didUpdateWidget(IntensityLayer old) {
    super.didUpdateWidget(old);
    _follow();
  }

  @override
  void dispose() {
    _config.map.removeListener(_follow);
    _reader.dispose();
    super.dispose();
  }

  void _follow() {
    final active = _config.map.value.mode == MapMode.intensity;
    if (!active) {
      _framed = null;
      _touched = _hovered = null;
    }
    _reader.setShown(shown: active && widget.visible);
    if (!active || !widget.visible) return;
    final frame = intensityFrame(_reader.view);
    if (frame == null || frame.key == _framed) return;
    _framed = frame.key;
    widget.map.fit(
      MapBounds.of(frame.places)!,
      maxZoom: _maxZoom,
      duration: const Duration(milliseconds: 400),
    );
  }

  IntensityMarks _marksFor(BuildContext context, IntensityScaleId scale) {
    final view = _reader.view;
    final colors = context.qnColors;
    final micro = context.qnText.micro;
    final text = micro.copyWith(
      fontSize: MediaQuery.textScalerOf(context).scale(micro.fontSize!),
    );
    final key = (
      identityHashCode(view),
      scale,
      colors.brightness,
      text.fontSize,
      text.fontFamily,
    );
    final marks = _marks;
    if (marks != null && _marksOf == key) return marks;
    _marksOf = key;
    return _marks = IntensityMarks(
      intensityPoints(view, scale),
      colors: colors,
      text: text,
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([_config.map, _config.general, _reader]),
    builder: (context, _) {
      final l10n = AppLocalizations.of(context);
      final settings = _config.map.value;
      final scale = settings.intensityScale;
      final active = settings.mode == MapMode.intensity;
      final marks = active ? _marksFor(context, scale) : null;
      final view = _reader.view;
      final share = intensityShareState(
        measured: view?.measured,
        pending: _reader.pending,
        error: _reader.error,
      );
      final touched = marks?.points
          .where((point) => point.code == (_hovered ?? _touched))
          .firstOrNull;
      final station = touched == null
          ? null
          : view?.stations.where((s) => s.station == touched.code).firstOrNull;
      return widget.builder(
        context,
        IntensityModeView(
          active: active,
          overlay: marks?.overlay ?? noIntensityMarks,
          scale: scale,
          onScale: (scale) => unawaited(
            _config.updateMap((map) => map.copyWith(intensityScale: scale)),
          ),
          shareReason: switch (share) {
            IntensityShareState.ready => l10n.mapShareIntensityTip,
            IntensityShareState.reading => l10n.mapShareIntensityReading,
            IntensityShareState.empty => l10n.mapShareIntensityEmpty,
          },
          onShare: share != IntensityShareState.ready || view == null
              ? null
              : () => _workspace.openModal(
                  WorkspaceModal.shareIntensity(
                    scale: scale.wire,
                    t0: view.t0,
                    t1: view.t1,
                  ),
                ),
          // A mouse has its tip already, and takes it along when it leaves.
          onTap: (touch) => setState(
            () => _touched = touch.mouse ? null : marks?.hit(touch)?.code,
          ),
          onHover: (touch) {
            final code = touch == null ? null : marks?.hit(touch)?.code;
            if (code != _hovered) setState(() => _hovered = code);
          },
          tip: touched == null || station == null
              ? null
              : (
                  at: touched.at,
                  child: IntensityTip(station: station, scale: scale),
                ),
          caption: IntensityCaption(
            scale: scale,
            view: view,
            pending: _reader.pending,
            done: _reader.done,
            error: _reader.error,
            offsetSeconds: _config.general.value.timezone.offsetSeconds
                .toDouble(),
          ),
          legend: IntensityLegend(scale: scale),
        ),
      );
    },
  );
}
