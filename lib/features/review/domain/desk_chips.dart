/// The text of the review desk's two top-bar chips: the role chip
/// `審閱 #1 ML 3.4 ● 未儲存` and the data chip
/// `自動事件 qn-a · 8 站 · 03:42:50–03:45:50`.
///
/// Every part comes from the engine or the desk; one that does not exist is
/// left out.
library;

import 'package:quakeneko_pocket/core/display/job.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

const String _separator = ' · ';

/// `manual-3` is 3: the desk's number. Null for any other window [label].
int? windowNumber(String? label) {
  final digits = RegExp(r'^manual-(\d+)$').firstMatch(label ?? '')?.group(1);
  final n = digits == null ? null : int.tryParse(digits);
  return n != null && n > 0 ? n : null;
}

/// The current event's magnitude: its row's, else the one the engine marks as
/// the headline. Null without one.
HeadlineMagnitude? currentMagnitude(EventView? event) {
  if (event == null) return null;
  for (final item in event.events) {
    if (item.id != event.currentId) continue;
    final own = item.magnitude;
    if (own != null && own.value.isFinite) return own;
  }
  final marked = preferredMagnitude(event.magnitudes);
  final value = marked?.value;
  return marked == null || value == null
      ? null
      : HeadlineMagnitude(
          value: value,
          type: marked.magType,
          lowerBound: marked.lowerBound,
          warnings: marked.warnings,
        );
}

/// The role chip.
final class RoleChipView {
  const RoleChipView._({
    required this.role,
    required this.magnitude,
    required this.lowerBound,
    required this.warnings,
    required this.fromReference,
    required this.unsaved,
  });

  /// The chip of desk [number]. The magnitude is the current event's, else the
  /// one the catalogue gives the [reference] earthquake; never mixed.
  factory RoleChipView.of(
    AppLocalizations l10n, {
    required int? number,
    required HeadlineMagnitude? magnitude,
    required bool dirty,
    ({double? value, String? type})? reference,
  }) {
    final own = magnitude != null && magnitude.value.isFinite
        ? magnitude
        : null;
    final published = own == null && (reference?.value?.isFinite ?? false)
        ? reference
        : null;
    final role = l10n.reviewShellRole;
    return RoleChipView._(
      role: number == null ? role : '$role #$number',
      magnitude: own != null
          ? magnitudeBadge(own)
          : published != null
          ? magnitudeLabel(published.value, published.type)
          : null,
      // A catalogue's magnitude carries no bound and no warning.
      lowerBound: own?.lowerBound ?? false,
      warnings: own?.warnings ?? const [],
      fromReference: published != null,
      unsaved: dirty ? l10n.eventpanelUnsaved : null,
    );
  }

  /// `審閱 #1`, or `審閱` when the number is not known.
  final String role;

  /// `ML 3.4`, `Mw ≥6.6` for a lower bound; null without a magnitude.
  final String? magnitude;

  /// Whether the method saturates here, so that the true value may be larger.
  final bool lowerBound;

  /// Why the magnitude may be inaccurate.
  final List<MessageView> warnings;

  /// Whether the magnitude is the catalogue's and not one of the desk's.
  final bool fromReference;

  /// `未儲存` while the desk has unsaved edits.
  final String? unsaved;

  /// Which desk it is, `審閱 #1 ML 3.4`.
  String get name => [role, ?magnitude].join(' ');

  /// `● 未儲存` while the desk has unsaved edits.
  String? get mark => unsaved == null ? null : '● $unsaved';

  /// The whole chip.
  String get text => [name, ?mark].join(' ');
}

/// Where the desk's data stands.
enum ScopeState {
  /// Nothing was loaded.
  none,

  /// A fetch was asked for; the engine has not reported it yet.
  requested,

  /// The engine reports the fetch.
  loading,

  /// It landed, or files are loaded.
  ready,

  /// The fetch failed.
  error,
}

/// The data chip.
final class ScopeChipView {
  const ScopeChipView._({
    required this.state,
    required this.label,
    this.status,
    this.fraction,
  });

  /// The chip of a desk that asked for [scope] last.
  ///
  /// The scope names the data. The engine's fetch over that window gives its
  /// state, and its progress while loading; before the engine reports the fetch
  /// no progress shows. A fetch over another window, one the desk did not ask
  /// for here, is shown as a history query. Once landed, the station count is of
  /// those that loaded.
  factory ScopeChipView.of(
    AppLocalizations l10n, {
    required DeskScope? scope,
    required HistoryView? history,
    required MseedLoadedView? mseed,
    required num offsetSeconds,
  }) {
    final fetch = _Fetch.of(history);

    ScopeChipView view(ScopeState state, List<String?> parts) {
      String? status;
      double? fraction;
      if (state == ScopeState.loading) {
        final progress = historyProgressDisplay(history?.progress, l10n);
        fraction = progress.fraction;
        status = switch (progress.percent) {
          final percent? => l10n.reviewShellScopeLoading(
            done: '${progress.done}',
            total: '${progress.total}',
            percent: '$percent',
          ),
          null => l10n.historyLoadingShort,
        };
      } else if (state == ScopeState.error) {
        status = l10n.reviewShellScopeFailed;
      }
      return ScopeChipView._(
        state: state,
        label: parts.nonNulls.join(_separator),
        status: status,
        fraction: fraction,
      );
    }

    String? stations(int? n) =>
        n == null || n <= 0 ? null : l10n.channelsStationCount(n: '$n');
    String? range(double t0, double t1) => t0.isFinite && t1.isFinite && t1 > t0
        ? windowText(t0, t1, offsetSeconds)
        : null;

    ScopeChipView files(MseedLoadedView mseed) => view(ScopeState.ready, [
      l10n.fileLoadedSummary(
        files: '${mseed.files.length}',
        channels: '${mseed.channels.length}',
      ),
      range(mseed.t0, mseed.t1),
    ]);

    final asked = switch (scope) {
      DeskEventScope(:final kind, :final id, :final t0, :final t1) => (
        name: switch (kind) {
          ReviewKind.auto => l10n.reviewShellScopeAuto(id: id),
          ReviewKind.catalog => l10n.reviewShellScopeCatalog(id: id),
          ReviewKind.saved => l10n.reviewShellScopeSaved(id: id),
        },
        t0: t0,
        t1: t1,
        stations: scope.stations,
      ),
      DeskQueryScope(:final t0, :final t1, stations: final n) => (
        name: l10n.reviewShellScopeQuery,
        t0: t0,
        t1: t1,
        stations: n,
      ),
      DeskFileScope() || null => null,
    };

    if (scope is DeskFileScope && mseed != null) return files(mseed);
    if (asked != null) {
      final own = fetch != null && fetch.t0 == asked.t0 && fetch.t1 == asked.t1;
      if (own || fetch == null) {
        return view(own ? fetch.state : ScopeState.requested, [
          asked.name,
          stations((own ? fetch.loaded : null) ?? asked.stations),
          range(asked.t0, asked.t1),
        ]);
      }
    }
    if (fetch != null) {
      return view(fetch.state, [
        l10n.reviewShellScopeQuery,
        stations(fetch.loaded),
        range(fetch.t0, fetch.t1),
      ]);
    }
    if (mseed != null) return files(mseed);
    return view(ScopeState.none, [l10n.reviewShellScopeNone]);
  }

  /// Where the data stands.
  final ScopeState state;

  /// What was loaded.
  final String label;

  /// `撈取中 3 / 8 · 38%`, `撈取中…`, `撈取失敗`; null when there is nothing to
  /// add.
  final String? status;

  /// How much of the fetch is done, 0 to 1, while the engine reports a total.
  final double? fraction;

  /// The whole chip.
  String get text => status == null ? label : '$label$_separator$status';
}

/// A fetch the engine reports over a window.
final class _Fetch {
  const _Fetch(this.state, this.t0, this.t1, this.loaded);

  static _Fetch? of(HistoryView? history) {
    final (t0, t1) = (history?.t0, history?.t1);
    if (history == null || t0 == null || t1 == null) return null;
    return switch (history.state) {
      HistoryState.idle => null,
      HistoryState.loading => _Fetch(ScopeState.loading, t0, t1, null),
      HistoryState.error => _Fetch(ScopeState.error, t0, t1, null),
      HistoryState.ready => _Fetch(ScopeState.ready, t0, t1, switch ({
        for (final channel in history.channels) channel.station,
      }.length) {
        0 => null,
        final n => n,
      }),
    };
  }

  final ScopeState state;
  final double t0;
  final double t1;

  /// How many stations it gave.
  final int? loaded;
}
