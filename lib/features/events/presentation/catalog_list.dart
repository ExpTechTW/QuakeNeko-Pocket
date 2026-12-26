/// The catalogue's earthquakes.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Fetches the catalogue again.
void refreshCatalog(BuildContext context) =>
    context.read<EventActions>().command(const EventCommand.refreshCatalog());

/// The catalogue as slivers: its source, its state, then the rows.
class CatalogSlivers extends StatelessWidget {
  /// The list. [onReview] hands the open event to the review desk.
  const CatalogSlivers({required this.onReview, super.key});

  /// See [OnReviewEvent].
  final OnReviewEvent onReview;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        session.catalog,
        session.event,
        context.read<ConfigMirror>().general,
      ]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final catalog = session.catalog.value;
        final items = catalog?.items ?? const <CatalogItem>[];
        return SliverMainAxisGroup(
          slivers: [
            PinnedHeaderSliver(
              child: ListHeader(
                line: false,
                children: [
                  Expanded(
                    child: Text(
                      l10n.catalogSource,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.qnText.smMuted,
                    ),
                  ),
                  const CatalogRefreshButton(),
                ],
              ),
            ),
            SliverToBoxAdapter(child: CatalogStatus(catalog)),
            if (isEmptyCatalog(catalog))
              SliverFillRemaining(
                hasScrollBody: false,
                child: QnEmptyState(message: l10n.catalogNone),
              )
            else
              SliverList.builder(
                itemCount: items.length,
                itemBuilder: (context, index) =>
                    CatalogRow(items[index], onReview: onReview),
              ),
          ],
        );
      },
    );
  }
}

/// Whether the fetch came back with no earthquake.
bool isEmptyCatalog(CatalogView? catalog) =>
    catalog?.state == CatalogState.ready && catalog!.items.isEmpty;

/// Fetches again; its icon turns while a fetch runs.
class CatalogRefreshButton extends StatelessWidget {
  /// The button. The caller listens to the catalogue.
  const CatalogRefreshButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loading =
        context.read<EngineSession>().catalog.value?.state ==
        CatalogState.loading;
    return QnButton.icon(
      icon: Icons.refresh,
      tooltip: l10n.catalogRefresh,
      busy: loading,
      reason: loading ? l10n.catalogLoading : null,
      onPressed: loading ? null : () => refreshCatalog(context),
    );
  }
}

/// One line on the catalogue: being fetched, why the fetch failed with a way to
/// retry, or when it was fetched.
class CatalogStatus extends StatelessWidget {
  /// The state of [catalog].
  const CatalogStatus(this.catalog, {super.key});

  /// Null before the engine said anything.
  final CatalogView? catalog;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final catalog = this.catalog;
    final message = catalog?.message;
    final waiting =
        catalog == null ||
        (catalog.state == CatalogState.loading && catalog.items.isEmpty);
    final failed = message != null;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 2, 4, 4),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: context.qnColors.border)),
      ),
      child: Row(
        spacing: 6,
        children: [
          if (failed && !waiting) const StatusIcon(StatusLevel.danger),
          Expanded(
            child: Text(
              waiting
                  ? l10n.catalogLoading
                  : failed
                  ? desktopText(l10n, message.key, message.args) ?? message.key
                  : l10n.catalogUpdatedAt(
                      time: localStamp(
                        catalog.fetchedAt,
                        zoneOffsetOf(context),
                      ),
                    ),
              style: failed && !waiting
                  ? text.sm.copyWith(color: context.qnColors.danger)
                  : text.smMuted,
            ),
          ),
          if (failed)
            QnButton(
              label: l10n.catalogRetry,
              onPressed: () => refreshCatalog(context),
            ),
        ],
      ),
    );
  }
}

/// One earthquake.
///
/// On the monitor wall a tap opens it. On the review desk it gives the history
/// query its time instead: the desk works on what the user loads. Either way
/// the map looks at its epicentre.
class CatalogRow extends StatelessWidget {
  /// The row of [item]. Without [onReview], Enter does what a tap does.
  const CatalogRow(this.item, {this.onReview, this.onPickTime, super.key});

  /// The earthquake.
  final CatalogItem item;

  /// See [OnReviewEvent].
  final OnReviewEvent? onReview;

  /// Takes the time around it, `t0`–`t1`, for the desk's history query. With
  /// it a tap opens nothing.
  final void Function(double t0, double t1)? onPickTime;

  void _open(BuildContext context) {
    context.read<WorkspaceController>().focusMap((
      lat: item.lat,
      lon: item.lon,
    ));
    if (onPickTime case final onPickTime?) {
      final (:t0, :t1) = reviewWindow(item.time);
      onPickTime(t0, t1);
    } else {
      context.read<EventActions>().open(OpenAction.catalogEvent(item.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final l10n = AppLocalizations.of(context);
    final onReview = this.onReview;
    final depth = switch (item.depthKm) {
      final km? when km.isFinite => fixed(km, 1),
      _ => null,
    };
    return EventRow(
      selected:
          context.read<EngineSession>().event.value?.reference?.catalogId ==
          item.id,
      onOpen: () => _open(context),
      onReview: onReview == null
          ? null
          : () => reviewOpenEvent(context, onReview),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 2,
        children: [
          EventRowLine(
            magnitude: magnitudeLabel(item.magnitude, item.magType),
            time: originStamp(item.time, zoneOffsetOf(context)),
            trailing: [
              if (depth != null)
                Text(
                  '$depth km',
                  maxLines: 1,
                  semanticsLabel: l10n.catalogDepth(km: depth),
                  style: text.monoSmMuted,
                ),
            ],
          ),
          Text(
            item.place,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.sm,
          ),
        ],
      ),
    );
  }
}
