/// A box drawn with one finger over a map.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';

/// Lies over a map and takes the finger away from it: a drag draws a box, and
/// [onSelect] gets it in the map's own pixels. A box that is thinner than a
/// tap is none. Put it in the tree only while the user selects.
class MapBoxSelect extends StatefulWidget {
  /// The layer.
  const MapBoxSelect({required this.onSelect, super.key});

  /// Called with the box when the finger leaves.
  final ValueChanged<Rect> onSelect;

  @override
  State<MapBoxSelect> createState() => _MapBoxSelectState();
}

class _MapBoxSelectState extends State<MapBoxSelect> {
  static const double _minSide = 4;

  Offset? _from;
  Offset _to = Offset.zero;

  void _end() {
    final from = _from;
    if (from == null) return;
    setState(() => _from = null);
    final box = Rect.fromPoints(from, _to);
    if (box.width > _minSide && box.height > _minSide) widget.onSelect(box);
  }

  @override
  Widget build(BuildContext context) {
    final from = _from;
    final accent = context.qnColors.accent;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      // From where the finger went down, not from where the drag was noticed.
      onPanDown: (details) => _to = details.localPosition,
      onPanStart: (_) => setState(() => _from = _to),
      onPanUpdate: (details) => setState(() => _to = details.localPosition),
      onPanEnd: (_) => _end(),
      onPanCancel: () {
        if (_from != null) setState(() => _from = null);
      },
      child: Stack(
        children: [
          if (from != null)
            Positioned.fromRect(
              rect: Rect.fromPoints(from, _to),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.15),
                  border: Border.all(color: accent),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
