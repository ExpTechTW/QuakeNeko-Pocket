import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// What the engine said about the last action, a failure in the danger colour.
/// The text can be selected: it often holds the path of a file.
class EventMessageLine extends StatelessWidget {
  /// The line of [message]; nothing without one.
  const EventMessageLine(this.message, {super.key});

  /// `EventView.message`.
  final MessageView? message;

  @override
  Widget build(BuildContext context) {
    final message = this.message;
    if (message == null) return const SizedBox.shrink();
    final models = context.select<ConfigMirror, List<VelocityModelView>>(
      (config) => config.velocityModels.value,
    );
    final text = messageText(
      AppLocalizations.of(context),
      message,
      models: models,
    );
    if (text == null) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: SelectableText(
        text,
        style: context.qnText.sm.copyWith(
          color: isFailure(message.key) ? context.qnColors.danger : null,
        ),
      ),
    );
  }
}
