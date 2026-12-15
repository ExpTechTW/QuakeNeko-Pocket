/// Waveform pane: the stack, gestures, and the live / stale chrome.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_view.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

const WaveFilter _highpass = HighpassFilter(1);
const WaveFilter _bandpass = BandpassFilter(1, 10);

/// Plot, span and filter controls, and the stale banner.
///
/// This is the widget that follows [WaveController.frame]. The status chip
/// and the channel list do not.
class WavePlotPanel extends StatefulWidget {
  /// Reads [WaveController] from the context.
  const WavePlotPanel({super.key});

  @override
  State<WavePlotPanel> createState() => _WavePlotPanelState();
}

class _WavePlotPanelState extends State<WavePlotPanel> {
  int _pointers = 0;
  double _lastScale = 1;

  void _onScaleStart(ScaleStartDetails details) {
    _pointers = details.pointerCount;
    _lastScale = 1;
  }

  void _onScaleUpdate(ScaleUpdateDetails details, double width) {
    final controller = context.read<WaveController>();
    if (details.pointerCount >= 2) {
      final current = details.horizontalScale;
      if (_pointers < 2) {
        _pointers = details.pointerCount;
        if (current.isFinite && current > 0) _lastScale = current;
        return;
      }
      final previous = _lastScale;
      _pointers = details.pointerCount;
      if (!current.isFinite || current <= 0) return;
      _lastScale = current;
      if (previous > 0 && current != previous) {
        controller.zoom(previous / current);
      }
      return;
    }
    _pointers = details.pointerCount;
    if (!(width > 0)) return;
    final dx = details.focalPointDelta.dx;
    if (dx == 0) return;
    controller.panBy(dx / width * controller.spanS);
  }

  @override
  Widget build(BuildContext context) {
    final frame = context.select<WaveController, QnfrFrame?>(
      (controller) => controller.frame,
    );
    final displayLive = context.select<WaveController, bool>(
      (controller) => controller.displayLive,
    );
    final spanS = context.select<WaveController, double>(
      (controller) => controller.spanS,
    );
    final fixedT1 = context.select<WaveController, double?>(
      (controller) => controller.displayFixedT1,
    );
    final live = context.select<WaveController, bool>(
      (controller) => controller.live,
    );
    final stale = context.select<WaveController, bool>(
      (controller) => controller.isStale,
    );
    final phase = context.select<WaveController, ConnectionPhase>(
      (controller) => controller.connection.phase,
    );
    final detail = context.select<WaveController, String>(
      (controller) => controller.connection.detail,
    );
    final age = context.select<WaveController, Duration?>(
      (controller) => controller.frameAge,
    );
    final filter = context.select<WaveController, WaveFilter>(
      (controller) => controller.filter,
    );
    final l10n = AppLocalizations.of(context);
    final showEmpty = stale && frame == null;
    final showBanner = stale && frame != null;
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          fit: StackFit.expand,
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onScaleStart: _onScaleStart,
              onScaleUpdate: (details) =>
                  _onScaleUpdate(details, constraints.maxWidth),
              onDoubleTap: () => context.read<WaveController>().goLive(),
              child: WaveStackView(
                frame: frame,
                live: displayLive,
                spanS: spanS,
                fixedT1: fixedT1,
                onSize: context.read<WaveController>().onCanvasSize,
              ),
            ),
            if (showEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: phase == ConnectionPhase.error
                      ? _ErrorMessage(
                          title: l10n.wavePhaseError,
                          detail: detail,
                        )
                      : Text(
                          l10n.wavePhaseConnecting,
                          textAlign: TextAlign.center,
                        ),
                ),
              ),
            if (showBanner)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: _StaleBanner(
                  message: l10n.waveStaleBanner(
                    _ageLabel(l10n, age ?? Duration.zero),
                  ),
                ),
              ),
            Positioned(
              top: 8,
              right: 8,
              child: _Controls(
                spanLabel: _spanLabel(l10n, spanS),
                filter: filter,
                displayLive: displayLive,
                live: live,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Controls extends StatelessWidget {
  const _Controls({
    required this.spanLabel,
    required this.filter,
    required this.displayLive,
    required this.live,
  });

  final String spanLabel;
  final WaveFilter filter;
  final bool displayLive;
  final bool live;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerHigh.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(spanLabel),
            const SizedBox(width: 4),
            PopupMenuButton<WaveFilter>(
              tooltip: l10n.waveFilterTooltip,
              icon: const Icon(Icons.tune),
              initialValue: filter,
              onSelected: context.read<WaveController>().setFilter,
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: const NoFilter(),
                  child: _FilterItem(
                    label: l10n.waveFilterNone,
                    selected: filter is NoFilter,
                  ),
                ),
                PopupMenuItem(
                  value: _highpass,
                  child: _FilterItem(
                    label: l10n.waveFilterHighpass(1),
                    selected: filter == _highpass,
                  ),
                ),
                PopupMenuItem(
                  value: _bandpass,
                  child: _FilterItem(
                    label: l10n.waveFilterBandpass(1, 10),
                    selected: filter == _bandpass,
                  ),
                ),
              ],
            ),
            if (displayLive) ...[
              const SizedBox(width: 4),
              SizedBox(
                width: 8,
                height: 8,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Text(l10n.waveLive),
            ],
            if (!live)
              TextButton.icon(
                onPressed: context.read<WaveController>().goLive,
                icon: const Icon(Icons.skip_next),
                label: Text(l10n.waveGoLive),
              ),
          ],
        ),
      ),
    );
  }
}

class _FilterItem extends StatelessWidget {
  const _FilterItem({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label)),
        if (selected) const Icon(Icons.check),
      ],
    );
  }
}

class _ErrorMessage extends StatelessWidget {
  const _ErrorMessage({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(title, textAlign: TextAlign.center),
        if (detail.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            detail,
            textAlign: TextAlign.center,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }
}

class _StaleBanner extends StatelessWidget {
  const _StaleBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Text(
          message,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: scheme.onErrorContainer),
        ),
      ),
    );
  }
}

String _spanLabel(AppLocalizations l10n, double spanS) {
  if (spanS >= 120) return l10n.waveMinutes(_quantity(spanS / 60));
  return l10n.waveSeconds(_quantity(spanS));
}

String _ageLabel(AppLocalizations l10n, Duration age) {
  if (age < const Duration(seconds: 60)) {
    return l10n.waveSeconds('${age.inSeconds}');
  }
  return l10n.waveMinutes('${age.inMinutes}');
}

String _quantity(double value) {
  if (!value.isFinite) return '0';
  if (value == value.roundToDouble()) return '${value.round()}';
  return value.toStringAsFixed(1);
}
