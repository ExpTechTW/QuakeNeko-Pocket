/// What stands over the monitor wall, for what has to bring the wall forward.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The pages and dialogs of a router.
final class WallFront {
  /// Of [_router].
  const WallFront(this._router);

  final GoRouter _router;

  GlobalKey<NavigatorState> get _navigator =>
      _router.routerDelegate.navigatorKey;

  /// Whether the review desk or a page over it is in front.
  bool get onDesk => _router.state.uri.path.startsWith(AppRoutes.desk);

  /// Closes every page and dialog over the monitor wall.
  void clear() {
    // The dialogs shown from code are not the router's, so `go` leaves them.
    _navigator.currentState?.popUntil((route) => route.isFirst);
    _router.go(AppRoutes.wall);
  }

  /// Says [text] in a dialog called [title], over whatever is in front.
  void say({
    required String Function(AppLocalizations l10n) title,
    required String Function(AppLocalizations l10n) text,
  }) {
    final context = _navigator.currentContext;
    if (context == null) return;
    unawaited(
      showQnModal<void>(
        context,
        builder: (context, close) {
          final l10n = AppLocalizations.of(context);
          return QnModalFrame(
            title: title(l10n),
            onClose: close,
            child: Text(text(l10n)),
          );
        },
      ),
    );
  }
}
