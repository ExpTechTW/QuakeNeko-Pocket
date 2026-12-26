/// The banner of an alert nobody has dealt with, over the waves.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/events/domain/alert_queue.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/features/events/presentation/monitor_alerts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Hands an alert's event to the review desk, and ends once the desk has it: true,
/// or false when the user or the engine refused.
typedef OnReviewAlert = Future<bool> Function(ReviewRef event);

/// The newest waiting alert, `ML 3.4 自動定位 花蓮秀林 深 12 km 03:43:20`, with
/// `+n` for the ones behind it; nothing while none waits.
///
/// Reviewing, or Enter while the banner has the focus, hands the event over and
/// dismisses it. A hand-off that fails keeps it.
class AlertBanner extends StatelessWidget {
  /// The banner of [alerts].
  const AlertBanner({required this.alerts, required this.onReview, super.key});

  /// The window's alerts.
  final MonitorAlerts alerts;

  /// See [OnReviewAlert].
  final OnReviewAlert onReview;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        alerts,
        session.autoEvents,
        context.read<ConfigMirror>().general,
      ]),
      builder: (context, _) {
        final view = alertBannerOf(alerts.queue, session.autoEvents.value);
        if (view == null) return const SizedBox.shrink();
        return _Banner(view: view, alerts: alerts, onReview: onReview);
      },
    );
  }
}

class _Banner extends StatefulWidget {
  const _Banner({
    required this.view,
    required this.alerts,
    required this.onReview,
  });

  final AlertBannerView view;
  final MonitorAlerts alerts;
  final OnReviewAlert onReview;

  @override
  State<_Banner> createState() => _BannerState();
}

class _BannerState extends State<_Banner> {
  /// The event on its way to the desk: a second tap must not send it twice.
  String? _handing;

  /// Below this width the buttons stand under the text.
  static const double _stacked = 380;

  AutoEventItem get _item => widget.view.item;

  Future<void> _review() async {
    final item = _item;
    if (_handing == item.id) return;
    setState(() => _handing = item.id);
    final alerts = widget.alerts;
    try {
      final taken = await widget.onReview(
        alertReviewRef(item, context.read<EngineSession>().monitorPicks.value),
      );
      if (taken) alerts.dismiss(item.id);
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'alert hand-off');
    }
    if (mounted) setState(() => _handing = null);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    // Only for the banner itself: Enter on one of its buttons is the button's.
    if (!node.hasPrimaryFocus ||
        event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.enter) {
      return KeyEventResult.ignored;
    }
    unawaited(_review());
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: QnMotion.of(context, QnMotion.progress),
      builder: (context, opacity, child) =>
          Opacity(opacity: opacity, child: child),
      child: Focus(
        onKeyEvent: _onKey,
        child: Builder(
          builder: (context) => Semantics(
            container: true,
            explicitChildNodes: true,
            label: l10n.liveAlertLabel,
            child: Container(
              constraints: BoxConstraints(minHeight: context.qnDensity.toolbar),
              decoration: BoxDecoration(
                color: Color.alphaBlend(
                  colors.warn.withValues(alpha: 0.1),
                  colors.background,
                ),
                border: Border(
                  bottom: BorderSide(color: colors.warn.withValues(alpha: 0.4)),
                ),
              ),
              foregroundDecoration: BoxDecoration(
                border: Focus.of(context).hasPrimaryFocus
                    ? Border.all(color: colors.ring, width: 2)
                    : BorderDirectional(
                        start: BorderSide(color: colors.warn, width: 3),
                      ),
              ),
              padding: const EdgeInsetsDirectional.only(start: 10, end: 4),
              child: LayoutBuilder(
                builder: (context, constraints) =>
                    _content(context, l10n, constraints.maxWidth),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The text beside the buttons. In a pane as narrow as an upright phone the
  /// buttons go below: the place and the time are what the alert is for.
  Widget _content(BuildContext context, AppLocalizations l10n, double width) {
    final more = widget.view.more;
    void showOnMap() => context.read<WorkspaceController>().showOnMap((
      lat: _item.origin.lat,
      lon: _item.origin.lon,
    ));
    final text = [
      ExcludeSemantics(
        child: Icon(
          Icons.notifications_active_outlined,
          size: context.qnDensity.icon,
          color: context.qnColors.warn,
        ),
      ),
      Expanded(child: _AlertText(_item, offsetSeconds: zoneOffsetOf(context))),
      if (more > 0)
        QnChip(
          label: '+$more',
          color: context.qnColors.warn,
          mono: true,
          tooltip: l10n.liveAlertMoreTip(n: more),
        ),
    ];
    final buttons = [
      QnButton(
        label: l10n.liveAlertReview,
        variant: QnButtonVariant.primary,
        tooltip: l10n.liveAlertReviewTip,
        busy: _handing == _item.id,
        onPressed: () => unawaited(_review()),
      ),
      if (width >= 480 || width < _stacked)
        QnButton(
          label: l10n.panelMap,
          icon: Icons.map_outlined,
          tooltip: l10n.waveShowMap,
          onPressed: showOnMap,
        )
      else
        QnButton.icon(
          icon: Icons.map_outlined,
          tooltip: l10n.waveShowMap,
          onPressed: showOnMap,
        ),
      QnButton.icon(
        icon: Icons.close,
        tooltip: l10n.monitorToastClose,
        onPressed: () => widget.alerts.dismiss(_item.id),
      ),
    ];
    if (width >= _stacked) {
      return Row(spacing: 6, children: [...text, ...buttons]);
    }
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(spacing: 6, children: text),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 6,
            children: buttons,
          ),
        ],
      ),
    );
  }
}

/// What the alert says, in one line, or in two where one would cut off the
/// time.
class _AlertText extends StatelessWidget {
  const _AlertText(this.item, {required this.offsetSeconds});

  final AutoEventItem item;
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final title = TextSpan(
      text: alertTitle(l10n, item),
      semanticsLabel: (item.magnitude?.lowerBound ?? false)
          ? '${alertTitle(l10n, item)}. ${l10n.eventMagLowerBound}'
          : null,
      style: const TextStyle(fontWeight: FontWeight.w600),
    );
    final place = TextSpan(text: ' ${placeText(item)}');
    final rest = [
      TextSpan(text: '${alertDepth(l10n, item)} '),
      TextSpan(
        text: clockText(item.origin.time, offsetSeconds),
        style: TextStyle(fontFamily: text.mono.fontFamily),
      ),
      if (item.status == AutoEventStatus.withdrawn)
        TextSpan(
          text: ' ${l10n.monitorStatusWithdrawn}',
          style: TextStyle(color: context.qnColors.mutedForeground),
        ),
    ];
    Widget line(List<InlineSpan> spans, TextStyle style) => Text.rich(
      TextSpan(children: spans),
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: style,
    );
    final whole = TextSpan(
      style: text.ui,
      children: [
        title,
        place,
        const TextSpan(text: ' '),
        ...rest,
      ],
    );
    return Semantics(
      liveRegion: true,
      container: true,
      child: MergeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) =>
              _widthOf(context, whole) <= constraints.maxWidth
              ? line([whole], text.ui)
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    line([title, place], text.sm),
                    line(rest, text.micro),
                  ],
                ),
        ),
      ),
    );
  }

  static double _widthOf(BuildContext context, InlineSpan span) {
    final painter = TextPainter(
      text: span,
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width;
  }
}
