/// Puts a page into the review desk.
library;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// [child] with the providers of the open desk.
///
/// Another desk is another [child]: nothing of the one that was replaced stays.
/// There is none for a moment while it is replaced or closed, and the page then
/// says that it opens, with the way back.
class DeskWindow extends StatelessWidget {
  /// The page of the desk.
  const DeskWindow({required this.child, super.key});

  /// Reads the desk's `windowProviders`.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final desk = context.select((DeskHost host) => host.desk);
    if (desk == null) return const _NoDesk();
    return MultiProvider(
      key: ObjectKey(desk),
      providers: windowProviders(desk),
      child: child,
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
