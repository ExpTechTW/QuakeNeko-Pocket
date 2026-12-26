/// A spinner, for work that takes a moment and has no measure.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';

/// A small turning ring. Work that reports how far it is gets a progress bar.
///
/// It stands still under reduced motion: an open ring beside words such as
/// "loading" still says it.
class QnSpinner extends StatelessWidget {
  /// A ring of [size].
  const QnSpinner({this.size = 12, this.color, super.key});

  /// The diameter.
  final double size;

  /// The colour, the ambient icon colour by default.
  final Color? color;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: CircularProgressIndicator(
        value: QnMotion.reduced(context) ? 0.75 : null,
        strokeWidth: 1.5,
        color: color ?? IconTheme.of(context).color,
      ),
    ),
  );
}
