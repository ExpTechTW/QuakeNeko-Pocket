/// The runtime log.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/log/domain/log_entry.dart';
import 'package:quakeneko_pocket/features/log/domain/log_share.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// How often the engine is asked for new lines while the page is shown. It
/// sends none by itself, so a line costs nothing while nobody reads.
const Duration _pause = Duration(milliseconds: 700);

/// How near to the last line counts as being there.
const double _bottom = 28;

/// From this width on the search stands beside the levels, and a line's text
/// beside its time.
const double _wideWidth = 640;

/// How long "copied" is said.
const Duration _said = Duration(milliseconds: 1500);

/// The engine's log as it grows: by level, searched, copied, shared.
///
/// It follows the newest line. Scrolling up stops that, and the lines then
/// stay as they are: new ones would push away what is being read. They come
/// once the end is reached again.
class LogPage extends StatefulWidget {
  /// The page.
  const LogPage({super.key});

  @override
  State<LogPage> createState() => _LogPageState();
}

class _LogPageState extends State<LogPage> {
  late final EngineWindow _engine;
  late final AppLifecycleListener _lifecycle;
  final TextEditingController _query = TextEditingController();
  final ScrollController _scroll = ScrollController();
  Timer? _timer;
  Timer? _forget;

  List<LogEntry> _entries = const [];
  List<LogEntry> _shown = const [];
  Map<LogFilter, int> _counts = logCounts(const []);
  LogFilter _filter = LogFilter.all;

  /// The last line read, also after the page was cleared.
  int? _last;

  /// Whether the newest line is followed, and the last one shown when not.
  bool _follow = true;
  int? _until;

  /// Nothing was read yet.
  bool _loading = true;
  bool _asking = false;
  bool _sharing = false;
  int _cleared = 0;
  String? _error;
  String? _note;

  /// The line just copied, 0 for all that are shown.
  int? _copied;

  @override
  void initState() {
    super.initState();
    _engine = context.read<WindowScope>().window;
    _lifecycle = AppLifecycleListener(onShow: _start, onHide: _stop);
    _start();
  }

  @override
  void dispose() {
    _stop();
    _forget?.cancel();
    _lifecycle.dispose();
    _query.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _start() {
    _timer ??= Timer.periodic(_pause, (_) => unawaited(_read()));
    unawaited(_read());
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _read() async {
    if (_asking) return;
    _asking = true;
    final cleared = _cleared;
    try {
      final reply = await _engine.logEntries(after: _last);
      if (!mounted || cleared != _cleared) return;
      final batch = [
        if (reply is List)
          for (final entry in reply) LogEntry.fromJson(entry),
      ];
      if (batch.isEmpty && !_loading && _error == null) return;
      setState(() {
        _loading = false;
        _error = null;
        _last = batch.lastOrNull?.seq ?? _last;
        _entries = appendLogEntries(_entries, batch);
        _counts = logCounts(_entries);
        _refilter();
      });
      _toEnd();
    } on Object catch (error) {
      if (!mounted) return;
      final text = maskSecrets('$error');
      // The next try is under a second away: one line in the log is enough.
      if (_error != text) Log.warning('log_entries: $text');
      setState(() {
        _loading = false;
        _error = text;
      });
    } finally {
      _asking = false;
    }
  }

  void _refilter() {
    final until = _follow ? null : _until;
    _shown = filterLog(
      until == null
          ? _entries
          : [
              for (final entry in _entries)
                if (entry.seq <= until) entry,
            ],
      _filter,
      _query.text,
    );
  }

  /// Shows the newest line, once the list has it.
  void _toEnd() {
    if (!_follow) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_follow && _scroll.hasClients && _scroll.offset != 0) {
        _scroll.jumpTo(0);
      }
    });
  }

  void _setFollow(bool follow) {
    if (follow == _follow) return;
    setState(() {
      _follow = follow;
      _until = _entries.lastOrNull?.seq;
      _refilter();
    });
    _toEnd();
  }

  bool _onScroll(ScrollUpdateNotification notification) {
    // The list runs from its end, so that is where the offset is 0.
    _setFollow(notification.metrics.pixels < _bottom);
    return false;
  }

  void _search() {
    setState(_refilter);
    _toEnd();
  }

  Future<void> _copy(String text, int which) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'copy failed');
      return;
    }
    if (!mounted) return;
    setState(() => _copied = which);
    _forget?.cancel();
    _forget = Timer(_said, () => setState(() => _copied = null));
  }

  void _clear() {
    setState(() {
      _cleared += 1;
      _entries = const [];
      _counts = logCounts(const []);
      _follow = true;
      _refilter();
    });
    unawaited(
      _engine.logClear().catchError(
        (Object error) => Log.warning('log_clear: ${maskSecrets('$error')}'),
      ),
    );
  }

  /// [anchor] is the pressed button, which a tablet's share sheet points at.
  Future<void> _share(BuildContext anchor, LogShare share) async {
    final l10n = AppLocalizations.of(context);
    final box = anchor.findRenderObject()! as RenderBox;
    final at = box.localToGlobal(Offset.zero) & box.size;
    setState(() {
      _sharing = true;
      _note = null;
    });
    String? note;
    try {
      final folder = await _engine.logDir();
      final found =
          folder != null &&
          await share.newest(
            folder,
            origin: (
              left: at.left,
              top: at.top,
              width: at.width,
              height: at.height,
            ),
          );
      if (!found) note = l10n.logShareNone;
    } on Object catch (error) {
      note = l10n.filesShareFailed(error: maskSecrets('$error'));
      Log.warning('log share: ${maskSecrets('$error')}');
    }
    if (!mounted) return;
    setState(() {
      _sharing = false;
      _note = note;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: context.qnColors.panel,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= _wideWidth;
          return QnPanelFrame(
            bar: _bar(),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _filters(wide: wide),
                if (_note case final note?)
                  QnFieldNote(
                    message: note,
                    level: StatusLevel.warn,
                    action: QnButton.icon(
                      icon: Icons.close,
                      tooltip: AppLocalizations.of(context).actionClose,
                      onPressed: () => setState(() => _note = null),
                    ),
                  ),
                // The lines that are there stay, but they are not current.
                if (_error case final error? when _entries.isNotEmpty)
                  QnFieldNote(
                    message: AppLocalizations.of(context)
                        .logFailed(error: error),
                  ),
                Expanded(child: _list(wide: wide)),
              ],
            ),
          );
        },
      ),
    ),
  );

  Widget _bar() {
    final l10n = AppLocalizations.of(context);
    final share = context.watch<LogShare?>();
    return QnBar(
      children: [
        QnButton.icon(
          icon: Icons.arrow_back,
          tooltip: l10n.a11yBack,
          onPressed: () => unawaited(Navigator.of(context).maybePop()),
        ),
        Flexible(
          child: Semantics(
            header: true,
            child: Text(
              l10n.logHeader,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.qnText.uiStrong,
            ),
          ),
        ),
        const SizedBox(width: 4),
        QnCount('${_shown.length}/${_entries.length}'),
        const Spacer(),
        QnButton.icon(
          icon: Icons.vertical_align_bottom,
          tooltip: l10n.logAutoscroll,
          selected: _follow,
          onPressed: () => _setFollow(!_follow),
        ),
        QnButton.icon(
          icon: _copied == 0 ? Icons.check : Icons.copy,
          tooltip: _copied == 0 ? l10n.logCopied : l10n.logCopy,
          reason: l10n.logEmpty,
          onPressed: _shown.isEmpty
              ? null
              : () => unawaited(
                  _copy(_shown.map((entry) => entry.line).join('\n'), 0),
                ),
        ),
        QnButton.icon(
          icon: Icons.delete_outline,
          tooltip: l10n.logClear,
          reason: l10n.logEmpty,
          onPressed: _entries.isEmpty ? null : _clear,
        ),
        if (share != null)
          Builder(
            builder: (button) => QnButton.icon(
              icon: Icons.ios_share,
              tooltip: l10n.filesShareLog,
              busy: _sharing,
              reason: l10n.filesReading,
              onPressed: _sharing
                  ? null
                  : () => unawaited(_share(button, share)),
            ),
          ),
      ],
    );
  }

  Widget _filters({required bool wide}) {
    final l10n = AppLocalizations.of(context);
    final pills = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 4,
        children: [
          for (final filter in LogFilter.values)
            QnButton(
              label: '${filter.code ?? l10n.logAll} ${_counts[filter]}',
              variant: QnButtonVariant.ghost,
              selected: filter == _filter,
              onPressed: () {
                _filter = filter;
                _search();
              },
            ),
        ],
      ),
    );
    final search = QnTextField(
      controller: _query,
      semanticLabel: l10n.logSearch,
      placeholder: l10n.logSearch,
      leading: Icon(
        Icons.search,
        size: context.qnDensity.icon,
        color: context.qnColors.mutedForeground,
      ),
      trailing: _query.text.isEmpty
          ? null
          : QnButton.icon(
              icon: Icons.close,
              tooltip: l10n.a11yClearSearch,
              onPressed: () {
                _query.clear();
                _search();
              },
            ),
      onChanged: (_) => _search(),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: wide
          ? Row(
              spacing: 8,
              children: [
                Expanded(child: pills),
                SizedBox(width: 220, child: search),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 2,
              children: [pills, search],
            ),
    );
  }

  Widget _list({required bool wide}) {
    final l10n = AppLocalizations.of(context);
    if (_error case final error? when _entries.isEmpty) {
      return QnEmptyState(
        message: l10n.logFailed(error: error),
        level: StatusLevel.danger,
        actionLabel: l10n.catalogRetry,
        onAction: () => unawaited(_read()),
      );
    }
    if (_loading) return QnEmptyState(message: l10n.logHeader, busy: true);
    if (_shown.isEmpty) return QnEmptyState(message: l10n.logEmpty);
    // From its end, so that following the newest line needs no measuring of
    // the lines above it; at the top while there are few.
    return Align(
      alignment: Alignment.topCenter,
      child: NotificationListener<ScrollUpdateNotification>(
        onNotification: _onScroll,
        child: ListView.builder(
          controller: _scroll,
          reverse: true,
          shrinkWrap: true,
          itemCount: _shown.length + 1,
          itemBuilder: (context, index) {
            if (index == _shown.length) {
              return Padding(
                padding: const EdgeInsets.all(8),
                child: Text(l10n.logHint, style: context.qnText.microMuted),
              );
            }
            final entry = _shown[_shown.length - 1 - index];
            return _LogRow(
              key: ValueKey(entry.seq),
              entry: entry,
              wide: wide,
              copied: entry.seq == _copied,
              onCopy: () => unawaited(_copy(entry.line, entry.seq)),
            );
          },
        ),
      ),
    );
  }
}

/// One line. Only errors and warnings have a colour; the code says the rest.
class _LogRow extends StatelessWidget {
  const _LogRow({
    required this.entry,
    required this.wide,
    required this.copied,
    required this.onCopy,
    super.key,
  });

  final LogEntry entry;
  final bool wide;
  final bool copied;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final (tint, ink) = switch (entry.level) {
      LogLevel.error => (colors.danger, colors.danger),
      LogLevel.warn => (colors.warn, colors.warn),
      LogLevel.info => (null, colors.foreground),
      LogLevel.debug || LogLevel.trace => (null, colors.mutedForeground),
    };
    final head = [
      Text(entry.time, style: text.monoMicroMuted),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: ink.withValues(alpha: 0.1),
          borderRadius: QnRadius.allSmall,
          border: Border.all(color: ink.withValues(alpha: 0.4)),
        ),
        child: Text(
          entry.level.short,
          style: text.monoMicro.copyWith(color: ink),
        ),
      ),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 168),
        child: Text(
          entry.shortTarget,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: text.monoMicroMuted,
        ),
      ),
      if (copied) QnChip(label: l10n.logCopied, level: StatusLevel.ok),
    ];
    final message = Text(
      entry.message,
      style: text.monoSm.copyWith(color: ink),
    );
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPress: onCopy,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: tint?.withValues(alpha: 0.06),
          border: BorderDirectional(
            start: BorderSide(color: tint ?? Colors.transparent, width: 2),
            bottom: BorderSide(color: colors.border.withValues(alpha: 0.35)),
          ),
        ),
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  ...head,
                  Expanded(child: message),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: head,
                  ),
                  message,
                ],
              ),
      ),
    );
  }
}
