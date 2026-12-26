/// The dialogs that show a picture in either theme and give it to the system's
/// share sheet: the location report, the intensity map and the analysis.
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_panels.dart';
import 'package:quakeneko_pocket/features/analysis/domain/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/domain/share_names.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_controller.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_share_image.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/share_file.dart';
import 'package:quakeneko_pocket/shared/files/share_png.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Draws a picture in one theme.
typedef DrawPicture = Future<Uint8List> Function(ReportTheme theme);

/// A picture, the choice of its theme, and the button that shares it.
class ShareImageDialog extends StatefulWidget {
  /// The dialog [title] of a picture of [size].
  const ShareImageDialog({
    required this.title,
    required this.size,
    required this.rendering,
    required this.initialTheme,
    required this.drawKey,
    required this.draw,
    required this.fileName,
    required this.onClose,
    this.hint,
    this.ready = true,
    this.share = sharePng,
    super.key,
  });

  /// What the picture is.
  final String title;

  /// Its size, px.
  final Size size;

  /// Said over the preview while it is drawn.
  final String rendering;

  /// How the picture was made.
  final String? hint;

  /// The theme it is drawn in first.
  final ReportTheme initialTheme;

  /// Another key draws it again. What [draw] depends on belongs in here.
  final Object drawKey;

  /// False while what it shows is not there yet: it waits.
  final bool ready;

  /// Draws it.
  final DrawPicture draw;

  /// The name of its file.
  final String Function(ReportTheme theme) fileName;

  /// Closes the dialog.
  final VoidCallback onClose;

  /// The way out of the app.
  final SharePng share;

  @override
  State<ShareImageDialog> createState() => _ShareImageDialogState();
}

class _ShareImageDialogState extends State<ShareImageDialog> {
  late ReportTheme _theme = widget.initialTheme;

  /// The last picture. It stays, faint, until the next one is there.
  Uint8List? _png;
  String? _error;
  String? _failure;
  bool _drawing = true;
  bool _sharing = false;
  int _latest = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_draw());
  }

  @override
  void didUpdateWidget(ShareImageDialog old) {
    super.didUpdateWidget(old);
    if (old.drawKey != widget.drawKey || old.ready != widget.ready) {
      unawaited(_draw());
    }
  }

  /// Starts a drawing. The caller builds: this runs inside a build too.
  Future<void> _draw() async {
    final request = ++_latest;
    _drawing = true;
    _error = null;
    _failure = null;
    if (!widget.ready) return;
    Uint8List? png;
    String? error;
    try {
      png = await widget.draw(_theme);
    } on Object catch (failure) {
      error = engineErrorText(failure);
    }
    if (!mounted || request != _latest) return;
    setState(() {
      _drawing = false;
      _png = png;
      _error = error;
    });
  }

  void _choose(ReportTheme theme) {
    if (theme == _theme) return;
    setState(() {
      _theme = theme;
      unawaited(_draw());
    });
  }

  Future<void> _share(BuildContext button, Uint8List png) async {
    final origin = shareOrigin(button);
    final l10n = AppLocalizations.of(context);
    setState(() {
      _sharing = true;
      _failure = null;
    });
    String? failure;
    try {
      await widget.share(png, widget.fileName(_theme), origin: origin);
    } on Object catch (error, stack) {
      Log.handle(error, stack, 'share a picture');
      failure = l10n.filesShareFailed(error: '$error');
    }
    if (!mounted) return;
    setState(() {
      _sharing = false;
      _failure = failure;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final png = _png;
    final size = widget.size;
    final note = _failure ?? widget.hint;
    return QnModalFrame(
      title: widget.title,
      onClose: widget.onClose,
      size: QnModalSize.full,
      scrollable: false,
      padding: const EdgeInsets.all(8),
      actions: [
        Builder(
          builder: (context) => QnButton(
            label: l10n.filesShareImage,
            icon: Icons.ios_share,
            variant: QnButtonVariant.primary,
            busy: _sharing,
            reason: _error ?? widget.rendering,
            onPressed: png == null || _drawing || _sharing
                ? null
                : () => unawaited(_share(context, png)),
          ),
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              QnSegmented<ReportTheme>(
                semanticLabel: l10n.shareTheme,
                value: _theme,
                onSelected: _choose,
                segments: [
                  QnSegment(
                    value: ReportTheme.dark,
                    label: l10n.shareThemeDark,
                    icon: Icons.dark_mode_outlined,
                  ),
                  QnSegment(
                    value: ReportTheme.light,
                    label: l10n.shareThemeLight,
                    icon: Icons.light_mode_outlined,
                  ),
                ],
              ),
              Text(
                '${size.width.round()} × ${size.height.round()} PNG',
                style: text.monoMicroMuted,
              ),
            ],
          ),
          Flexible(
            child: Center(
              heightFactor: 1,
              child: AspectRatio(
                aspectRatio: size.aspectRatio,
                child: DecoratedBox(
                  position: DecorationPosition.foreground,
                  decoration: BoxDecoration(
                    border: Border.all(color: colors.border),
                  ),
                  child: ColoredBox(
                    color: colors.background,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (png != null)
                          AnimatedOpacity(
                            opacity: _drawing ? 0.5 : 1,
                            duration: QnMotion.of(context, QnMotion.quick),
                            child: _Preview(png: png, label: widget.title),
                          ),
                        if (_drawing)
                          _Over(
                            children: [
                              const QnSpinner(),
                              Flexible(
                                child: Text(
                                  widget.rendering,
                                  style: text.smMuted,
                                ),
                              ),
                            ],
                          )
                        else if (_error case final error?)
                          _Over(
                            children: [
                              Flexible(
                                child: Text(
                                  error,
                                  textAlign: TextAlign.center,
                                  style: text.sm.copyWith(color: colors.danger),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (note != null)
            Semantics(
              liveRegion: _failure != null,
              child: Text(
                note,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.smMuted.copyWith(
                  color: _failure == null ? null : colors.danger,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The picture. It is larger than the screen, so two fingers bring it closer.
class _Preview extends StatelessWidget {
  const _Preview({required this.png, required this.label});

  final Uint8List png;
  final String label;

  @override
  Widget build(BuildContext context) => ClipRect(
    child: InteractiveViewer(
      maxScale: 6,
      child: Image.memory(
        png,
        fit: BoxFit.contain,
        gaplessPlayback: true,
        filterQuality: FilterQuality.medium,
        semanticLabel: label,
        errorBuilder: (context, error, _) => Center(
          child: Text(
            '$error',
            style: context.qnText.sm.copyWith(color: context.qnColors.danger),
          ),
        ),
      ),
    ),
  );
}

/// Something said over the preview.
class _Over extends StatelessWidget {
  const _Over({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.qnColors.background.withValues(alpha: 0.4),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: children,
      ),
    ),
  );
}

/// What the engine draws: 1920 × 1080.
const Size _engineSize = Size(1920, 1080);

/// The engine's picture starts light only where the app is set to light: a
/// phone that follows its system gets the dark one, as on the desktop.
ReportTheme _themeOf(GeneralSettings general) =>
    general.theme == ThemeSetting.light ? ReportTheme.light : ReportTheme.dark;

/// The location report of the open event, drawn by the engine.
class ShareReportDialog extends StatelessWidget {
  /// Shares the open event. With [waitAutoId] it waits until that automatic
  /// event is open and located.
  const ShareReportDialog({
    required this.onClose,
    this.waitAutoId,
    this.share = sharePng,
    super.key,
  });

  /// The automatic event to wait for.
  final String? waitAutoId;

  /// Closes the dialog.
  final VoidCallback onClose;

  /// The way out of the app.
  final SharePng share;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final engine = context.read<WindowScope>().window;
    final config = context.read<ConfigMirror>();
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: Listenable.merge([session.event, config.general]),
      builder: (context, _) {
        final EventView? event = session.event.value;
        final zone = config.general.value.timezone.offsetSeconds;
        final wait = waitAutoId;
        return ShareImageDialog(
          title: l10n.shareTitle,
          size: _engineSize,
          hint: l10n.shareHint,
          rendering: l10n.shareRendering,
          initialTheme: _themeOf(config.general.value),
          ready:
              wait == null || (event?.autoId == wait && event?.origin != null),
          drawKey: (event?.revision, zone),
          draw: (theme) => engine.renderReportPng(theme.wire, zone),
          fileName: (theme) => reportFileName(event, theme, zone),
          onClose: onClose,
          share: share,
        );
      },
    );
  }
}

/// The intensity map as it was shown, drawn by the engine.
class ShareIntensityDialog extends StatelessWidget {
  /// Shares the window [t0]–[t1] on [scale], a wire name.
  const ShareIntensityDialog({
    required this.scale,
    required this.t0,
    required this.t1,
    required this.onClose,
    this.share = sharePng,
    super.key,
  });

  /// The scale.
  final String scale;

  /// Start of the window.
  final double t0;

  /// End of the window.
  final double t1;

  /// Closes the dialog.
  final VoidCallback onClose;

  /// The way out of the app.
  final SharePng share;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final engine = context.read<WindowScope>().window;
    return ValueListenableBuilder(
      valueListenable: context.read<ConfigMirror>().general,
      builder: (context, general, _) {
        final zone = general.timezone.offsetSeconds;
        return ShareImageDialog(
          title: l10n.mapShareTitle,
          size: _engineSize,
          hint: l10n.mapShareHint,
          rendering: l10n.mapShareRendering,
          initialTheme: _themeOf(general),
          drawKey: (scale, t0, t1, zone),
          draw: (theme) =>
              engine.renderIntensityPng(theme.wire, zone, scale, t0, t1),
          fileName: (_) => intensityFileName(t1, zone),
          onClose: onClose,
          share: share,
        );
      },
    );
  }
}

/// The analysis that is on the page, drawn here from the same [view].
class ShareAnalysisDialog extends StatelessWidget {
  /// Shares [view]. It starts in the page's theme.
  const ShareAnalysisDialog({
    required this.view,
    required this.onClose,
    this.share = sharePng,
    super.key,
  });

  /// What the page shows.
  final AnalysisView view;

  /// Closes the dialog.
  final VoidCallback onClose;

  /// The way out of the app.
  final SharePng share;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final family = context.qnText.family;
    return ShareImageDialog(
      title: l10n.analysisShareTitle,
      size: analysisShareSize,
      rendering: l10n.shareRendering,
      initialTheme: context.qnColors.brightness == Brightness.light
          ? ReportTheme.light
          : ReportTheme.dark,
      drawKey: view,
      draw: (theme) => renderAnalysisShare(view, theme: theme, family: family),
      fileName: (theme) => analysisFileName(view, theme),
      onClose: onClose,
      share: share,
    );
  }
}
