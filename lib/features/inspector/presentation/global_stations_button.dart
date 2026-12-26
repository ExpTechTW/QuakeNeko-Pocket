import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Adds the global broadband stations around the epicentre, for the
/// teleseismic magnitudes.
class GlobalStationsButton extends StatelessWidget {
  /// The button for [event].
  const GlobalStationsButton({required this.event, super.key});

  /// The current event.
  final EventView event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final action = globalStationsAction(l10n, event);
    final actions = context.read<EventActions>();
    return QnButton(
      label: l10n.eventAddGlobalStations,
      icon: Icons.public,
      busy: action.running,
      tooltip: l10n.eventAddGlobalStationsTip,
      reason: action.reason ?? l10n.eventAddGlobalStationsTip,
      onPressed: action.enabled
          ? () => actions.command(const EventCommand.addGlobalStations())
          : null,
    );
  }
}
