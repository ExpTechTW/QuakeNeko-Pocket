/// A box drawn with one finger over a map.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';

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

/// Whether [box] is one, and not a click with a tremble.
bool isMapBox(Rect box) => box.width > 4 && box.height > 4;

class _MapBoxSelectState extends State<MapBoxSelect> {
  Offset? _from;
  Offset _to = Offset.zero;

  void _end() {
    final from = _from;
    if (from == null) return;
    setState(() => _from = null);
    final box = Rect.fromPoints(from, _to);
    if (isMapBox(box)) widget.onSelect(box);
  }

  @override
  Widget build(BuildContext context) {
    final from = _from;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      supportedDevices: const {...touchKinds, ...mouseKinds},
      // From where the finger went down, not from where the drag was noticed.
      onPanDown: (details) => _to = details.localPosition,
      onPanStart: (_) => setState(() => _from = _to),
      onPanUpdate: (details) => setState(() => _to = details.localPosition),
      onPanEnd: (_) => _end(),
      onPanCancel: () {
        if (_from != null) setState(() => _from = null);
      },
      child: from == null
          ? const SizedBox.expand()
          : MapBox(Rect.fromPoints(from, _to)),
    );
  }
}

/// The box [rect] while it is drawn.
class MapBox extends StatelessWidget {
  /// A box over a map of the same size.
  const MapBox(this.rect, {super.key});

  /// In the map's pixels.
  final Rect rect;

  @override
  Widget build(BuildContext context) {
    final accent = context.qnColors.accent;
    return Stack(
      children: [
        Positioned.fromRect(
          rect: rect,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.15),
              border: Border.all(color: accent),
            ),
          ),
        ),
      ],
    );
  }
}
