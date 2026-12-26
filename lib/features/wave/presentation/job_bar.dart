/// The running job, over the waves.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/job.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/wave/domain/job_bar.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Stage, count and share of the job that locks the event, with a way to stop
/// it. When it ends, the event's message stays for a moment, then the bar
/// closes.
class JobBar extends StatefulWidget {
  /// The bar of the window around it. [clock] is the time the bar counts in; a
  /// running stopwatch by default.
  const JobBar({this.clock, super.key});

  /// For a test that has its own time.
  final Duration Function()? clock;

  @override
  State<JobBar> createState() => _JobBarState();
}

class _JobBarState extends State<JobBar> {
  late final WindowScope _scope = context.read<WindowScope>();
  final Stopwatch _watch = Stopwatch()..start();
  final JobBarMemory _memory = JobBarMemory();
  JobBarView _view = (progress: null, message: null, until: null);
  Timer? _wake;

  Duration get _now => widget.clock?.call() ?? _watch.elapsed;

  late final Listenable _changes = Listenable.merge([
    _scope.session.jobProgress,
    _scope.session.event,
  ]);

  @override
  void initState() {
    super.initState();
    _changes.addListener(_step);
    _read();
  }

  @override
  void dispose() {
    _changes.removeListener(_step);
    _wake?.cancel();
    super.dispose();
  }

  void _step() => setState(_read);

  void _read() {
    _view = _memory.at(
      _now,
      live: _scope.session.jobProgress.value,
      message: _scope.session.event.value?.message,
    );
    _wake?.cancel();
    final until = _view.until;
    _wake = until == null
        ? null
        // A little late: a timer that fires early would ask in vain.
        : Timer(until - _now + const Duration(milliseconds: 16), _step);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (:progress, :message, until: _) = _view;
    final Widget body;
    if (progress != null) {
      final (:stage, :figures) = jobText(progress, l10n);
      body = _Frame(
        track: QnProgressBar(fraction: figures.fraction, label: stage),
        children: [
          Expanded(
            child: QnProgressLabel(stage: stage, figures: figures),
          ),
          QnButton(
            label: l10n.jobCancel,
            variant: QnButtonVariant.ghost,
            onPressed: () =>
                _scope.events.command(const EventCommand.cancelJob()),
          ),
        ],
      );
    } else if (message != null) {
      body = _Frame(
        children: [
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(
                messageText(l10n, message) ?? message.key,
                style: context.qnText.smMuted,
              ),
            ),
          ),
        ],
      );
    } else {
      body = const SizedBox(width: double.infinity);
    }
    return AnimatedSize(
      duration: QnMotion.of(context, QnMotion.quick),
      alignment: Alignment.topCenter,
      child: body,
    );
  }
}

class _Frame extends StatelessWidget {
  const _Frame({required this.children, this.track});

  final List<Widget> children;
  final Widget? track;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.qnColors.panel,
      border: Border(bottom: BorderSide(color: context.qnColors.border)),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: context.qnDensity.listRow),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(spacing: 8, children: children),
          ),
        ),
        ?track,
      ],
    ),
  );
}
