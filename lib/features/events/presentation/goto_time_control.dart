/// 跳到時間, in both windows.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/events/domain/goto_time.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/shell/top_bar.dart';
import 'package:quakeneko_pocket/shared/ui/time_parse.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The group of the top bar. [controller] opens the panel from elsewhere, such
/// as a keyboard shortcut.
FittingGroup<TopBarGroup> gotoTimeGroup({MenuController? controller}) =>
    FittingGroup(
      id: TopBarGroup.time,
      child: GotoTimeControl(controller: controller),
      entries: (context) => [
        QnMenuItem.submenu(
          label: AppLocalizations.of(context).topGoto,
          icon: Icons.edit_calendar_outlined,
          children: const [
            QnMenuCustom(
              Padding(
                padding: EdgeInsets.all(8),
                child: SizedBox(width: _panelWidth, child: GotoTimePanel()),
              ),
            ),
          ],
        ),
      ],
    );

const double _panelWidth = 272;

/// The button that opens [GotoTimePanel].
class GotoTimeControl extends StatelessWidget {
  /// The button. [controller] opens the panel from elsewhere.
  const GotoTimeControl({this.controller, super.key});

  /// See [gotoTimeGroup].
  final MenuController? controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return QnPopover(
      controller: controller,
      semanticLabel: l10n.topGoto,
      width: _panelWidth + 24,
      anchor: (context, controller) => QnButton(
        label: l10n.topGoto,
        icon: Icons.edit_calendar_outlined,
        expanded: controller.isOpen,
        onPressed: controller.isOpen ? controller.close : controller.open,
      ),
      content: (context, _) => const GotoTimePanel(),
    );
  }
}

/// A time to move the waves to.
///
/// With data loaded it offers the start, middle and end of it and refuses a
/// time outside. Without, it refuses a time that has not come. On the monitor
/// wall a time leaves live follow, and `now` goes back to it.
///
/// It closes the menu it is in once the waves have moved.
class GotoTimePanel extends StatefulWidget {
  /// The panel. It starts afresh each time it is opened.
  const GotoTimePanel({super.key});

  @override
  State<GotoTimePanel> createState() => _GotoTimePanelState();
}

class _GotoTimePanelState extends State<GotoTimePanel> {
  late final WindowScope _scope;
  late final EngineSession _session;
  late final ConfigMirror _config;
  late final Listenable _outside;
  late final TimeFieldController _field;
  LoadedRange? _loaded;
  double? _target;

  int get _offset => _config.general.value.timezone.offsetSeconds;

  TimeLimits get _limits => switch (_loaded) {
    (:final t0, :final t1) => TimeLimits(min: t0, max: t1),
    null => const TimeLimits(noFuture: true),
  };

  @override
  void initState() {
    super.initState();
    _scope = context.read<WindowScope>();
    _session = _scope.session;
    _config = _scope.config;
    _outside = Listenable.merge([
      _session.mseed,
      _session.history,
      _config.general,
    ])..addListener(_follow);
    _loaded = loadedRangeOf(_session.mseed.value, _session.history.value);
    _target = gotoStart(
      _scope.workspace.state.window,
      loaded: _loaded,
      now: _scope.now,
    );
    _field = TimeFieldController(
      now: () => _scope.now,
      value: _target,
      offsetSeconds: _offset.toDouble(),
      limits: _limits,
      onCommit: _onCommit,
    );
  }

  @override
  void dispose() {
    _outside.removeListener(_follow);
    _field.dispose();
    super.dispose();
  }

  void _follow() {
    setState(() {
      _loaded = loadedRangeOf(_session.mseed.value, _session.history.value);
    });
    _field.follow(
      value: _target,
      offsetSeconds: _offset.toDouble(),
      limits: _limits,
    );
  }

  void _onCommit(double epoch, {required TimeFieldVia via, required bool now}) {
    if (via == TimeFieldVia.blur) {
      // Leaving the field keeps its time for the button; only enter goes.
      _target = epoch;
      _field.follow(
        value: epoch,
        offsetSeconds: _offset.toDouble(),
        limits: _limits,
      );
    } else if (now && _scope.mode == WindowMode.live) {
      _scope.events.returnToLive();
      _close();
    } else {
      _goTo(epoch);
    }
  }

  void _goTo(double epoch) {
    _scope.workspace.goTo(epoch);
    _close();
  }

  void _close() => MenuController.maybeOf(context)?.close();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        if (_loaded case final loaded?)
          _Loaded(loaded, offsetSeconds: _offset, onGoTo: _goTo),
        TimeField(
          controller: _field,
          label: l10n.topGotoTime,
          // The keyboard would cover the buttons of the loaded data.
          autofocus: _loaded == null,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: 6,
          children: [
            QnButton(
              label: l10n.confirmCancel,
              variant: QnButtonVariant.ghost,
              onPressed: _close,
            ),
            QnButton(
              label: l10n.topGotoApply,
              variant: QnButtonVariant.primary,
              // Never disabled: pressed with a time that cannot be used, the
              // field says why, and offers the nearest one that can.
              onPressed: () => _field.commit(TimeFieldVia.submit),
            ),
          ],
        ),
      ],
    );
  }
}

/// The span of the loaded data, and three ways into it.
class _Loaded extends StatelessWidget {
  const _Loaded(
    this.range, {
    required this.offsetSeconds,
    required this.onGoTo,
  });

  final LoadedRange range;
  final int offsetSeconds;
  final ValueChanged<double> onGoTo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (:t0, :t1) = range;
    final from = epochToDateTimeParts(t0, offsetSeconds.toDouble());
    final to = epochToDateTimeParts(t1, offsetSeconds.toDouble());
    Widget jump(String label, double time) => Expanded(
      child: QnButton(label: label, fill: true, onPressed: () => onGoTo(time)),
    );
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.qnColors.panel,
        borderRadius: QnRadius.all,
        border: Border.all(color: context.qnColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          Text(l10n.topGotoRange, style: context.qnText.microMuted),
          if (from != null && to != null)
            Text(
              '${from.date} ${from.time} \u2013 '
              '${from.date == to.date ? '' : '${to.date} '}${to.time}',
              style: context.qnText.monoMicro,
            ),
          Row(
            spacing: 4,
            children: [
              jump(l10n.topGotoStart, t0),
              jump(l10n.topGotoMid, (t0 + t1) / 2),
              jump(l10n.topGotoEnd, t1),
            ],
          ),
        ],
      ),
    );
  }
}
