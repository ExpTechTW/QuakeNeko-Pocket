/// The mark beside a magnitude that may be inaccurate.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The mark of a magnitude the engine says may be inaccurate; nothing without
/// a reason. A tap shows the reasons, a line for each.
///
/// Its semantic label says all of them, so that the colour is never the only
/// sign.
class MagnitudeWarning extends StatelessWidget {
  /// The mark for a value's [warnings]: `magnitudeWarnings` of a
  /// `MagnitudeView`, or a `HeadlineMagnitude`'s own.
  const MagnitudeWarning(this.warnings, {this.inControl = false, super.key});

  /// Why the value may be inaccurate.
  final List<MessageView> warnings;

  /// Whether it stands inside a row or button that has the tap already: then
  /// it is only a labelled picture.
  final bool inControl;

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final lines = magnitudeWarningLines(l10n, warnings);
    final label = magnitudeWarningLabel(l10n, lines);
    if (inControl) {
      return Semantics(
        image: true,
        label: label,
        child: const StatusIcon(StatusLevel.warn),
      );
    }
    return QnPopover(
      semanticLabel: l10n.eventMagWarningTitle,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      anchor: (context, controller) => QnPressable(
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
        expanded: controller.isOpen,
        semanticLabel: label,
        // As tall as the table row it stands in.
        minTouch: context.qnDensity.listRow,
        builder: (context, state) => const StatusIcon(StatusLevel.warn),
      ),
      content: (context, _) => _Reasons(lines),
    );
  }
}

class _Reasons extends StatelessWidget {
  const _Reasons(this.lines);

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 3,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              const StatusIcon(StatusLevel.warn),
              Flexible(
                child: Text(
                  AppLocalizations.of(context).eventMagWarningTitle,
                  style: text.sm.copyWith(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          for (final line in lines) Text(line, style: text.sm),
        ],
      ),
    );
  }
}
