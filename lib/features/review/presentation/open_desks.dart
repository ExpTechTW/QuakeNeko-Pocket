/// The open review desks in a list: which there are, and what each is.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/review/domain/desk_chips.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// What the role chip of [desk] says now.
RoleChipView roleChipOf(AppLocalizations l10n, WindowScope desk) {
  final event = desk.session.event.value;
  final origin = desk.desk?.reference?.origin;
  return RoleChipView.of(
    l10n,
    number: windowNumber(desk.window.label),
    magnitude: currentMagnitude(event),
    reference: origin == null
        ? null
        : (value: origin.magnitude, type: origin.magType),
    dirty: hasUnsavedEdits(event),
  );
}

/// What [roleChipOf] reads.
Listenable roleChipSource(WindowScope desk) =>
    Listenable.merge([desk.session.event, desk.desk]);

/// Builds again when a desk opens or closes, when another one is on the desk's
/// page, and when what a desk's chip says may be another.
class OpenDesks extends StatelessWidget {
  /// The desks of [host], drawn by [builder].
  const OpenDesks({required this.host, required this.builder, super.key});

  /// Their owner.
  final DeskHost host;

  /// Draws them.
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: host,
    builder: (context, _) => ListenableBuilder(
      listenable: Listenable.merge([
        for (final desk in host.desks) roleChipSource(desk),
      ]),
      builder: (context, _) => builder(context),
    ),
  );
}

/// The open desks of [host] in a menu: `審閱 #2 ML 3.4  ● 未儲存` shows that desk
/// with [onShow]. The one on the page is ticked when [ticked] is set.
List<QnMenuEntry> openDeskEntries(
  BuildContext context,
  DeskHost host, {
  required ValueChanged<WindowScope> onShow,
  bool ticked = false,
}) {
  final l10n = AppLocalizations.of(context);
  return [
    for (final desk in host.desks)
      if (roleChipOf(l10n, desk) case final chip)
        QnMenuItem(
          label: chip.name,
          detail: chip.mark,
          checked: ticked ? identical(desk, host.desk) : null,
          onPressed: () => onShow(desk),
        ),
  ];
}
