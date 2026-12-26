/// Puts a page into the review desk on show.
library;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// [child] with the providers of [DeskHost.desk].
///
/// Another desk is another [child]: neither a widget's state nor a scroll
/// position goes from one to the next. The other desks have no page, so nothing
/// of theirs is built or drawn. There is no desk for a moment after one has
/// closed, and the page then says that it opens, with the way back.
class DeskWindow extends StatelessWidget {
  /// The page of the desk.
  const DeskWindow({required this.child, super.key});

  /// Reads that desk's `windowProviders`.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final desk = context.select((DeskHost host) => host.desk);
    if (desk == null) return const _NoDesk();
    return MultiProvider(
      // Not used again for another desk.
      key: ValueKey(desk.window.label),
      providers: windowProviders(desk),
      // The route keeps the positions, and the desks have the same route.
      child: QnOwnScroll(child: child),
    );
  }
}

class _NoDesk extends StatelessWidget {
  const _NoDesk();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // A page is not in a `Material`, and text outside one is drawn as an error.
    return Material(
      color: context.qnColors.background,
      child: SafeArea(
        child: Stack(
          children: [
            Center(child: QnEmptyState(message: l10n.reviewDeskOpening)),
            QnButton.icon(
              icon: Icons.arrow_back,
              tooltip: l10n.a11yBack,
              onPressed: () => context.go(AppRoutes.wall),
            ),
          ],
        ),
      ),
    );
  }
}
