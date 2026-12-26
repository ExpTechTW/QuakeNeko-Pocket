/// Tabs: a strip of names, of which one shows its panel.
library;

import 'dart:ui' show SemanticsRole;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/buttons.dart';
import 'package:quakeneko_pocket/shared/ui/pressable.dart';

/// How a tab looks, by the strip it sits in.
enum QnTabLook {
  /// The tab bar of a side panel.
  bar,

  /// A list of sections beside their content.
  nav,

  /// A small switch inside a panel.
  pill,

  /// The sub-tabs of a panel.
  underline,
}

/// One tab.
@immutable
class QnTab<T> {
  /// The tab [value], called [label].
  const QnTab({
    required this.value,
    required this.label,
    this.icon,
    this.badge,
    this.reason,
  });

  /// What is selected.
  final T value;

  /// Its name.
  final String label;

  /// An icon before the name.
  final IconData? icon;

  /// A mark after the name: a count, an unread dot.
  final Widget? badge;

  /// Why it cannot be selected now; null when it can.
  final String? reason;
}

/// A strip of tabs.
///
/// Only the strip: the host shows the panel of [value]. The arrow keys move
/// between the tabs and select the one they land on.
class QnTabs<T> extends StatelessWidget {
  /// A strip over [tabs].
  const QnTabs({
    required this.tabs,
    required this.value,
    required this.onSelected,
    this.look = QnTabLook.bar,
    this.fill = false,
    super.key,
  });

  /// The tabs, in order.
  final List<QnTab<T>> tabs;

  /// The selected one.
  final T value;

  /// Called with the pressed tab, the selected one included.
  final ValueChanged<T> onSelected;

  /// How the tabs look. [QnTabLook.nav] runs down, the others across.
  final QnTabLook look;

  /// Whether the tabs share the width given, in equal parts.
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final current = tabs.indexWhere((tab) => tab.value == value);
    final down = look == QnTabLook.nav;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      role: SemanticsRole.tabBar,
      child: QnRovingFocus(
        count: tabs.length,
        current: current < 0 ? null : current,
        axis: down ? Axis.vertical : Axis.horizontal,
        onMoved: (index) => onSelected(tabs[index].value),
        builder: (context, nodes) => Flex(
          direction: down ? Axis.vertical : Axis.horizontal,
          mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
          crossAxisAlignment: down
              ? CrossAxisAlignment.stretch
              : CrossAxisAlignment.center,
          spacing: look == QnTabLook.underline ? 4 : 2,
          children: [
            for (final (index, tab) in tabs.indexed)
              if (down)
                _tab(context, tab, nodes[index], index == current)
              else
                Flexible(
                  fit: fill ? FlexFit.tight : FlexFit.loose,
                  child: _tab(context, tab, nodes[index], index == current),
                ),
          ],
        ),
      ),
    );
  }

  Widget _tab(
    BuildContext context,
    QnTab<T> tab,
    FocusNode node,
    bool active,
  ) => QnPressable(
    role: QnControlRole.tab,
    selected: active,
    reason: tab.reason,
    focusNode: node,
    fill: fill || look == QnTabLook.nav,
    onPressed: tab.reason == null ? () => onSelected(tab.value) : null,
    builder: (context, state) => switch (look) {
      QnTabLook.bar => QnButtonFace(
        state: state,
        active: active,
        icon: tab.icon,
        label: tab.label,
        badge: tab.badge,
      ),
      _ => _TabFace<T>(tab: tab, look: look, state: state, active: active),
    },
  );
}

class _TabFace<T> extends StatelessWidget {
  const _TabFace({
    required this.tab,
    required this.look,
    required this.state,
    required this.active,
  });

  final QnTab<T> tab;
  final QnTabLook look;
  final QnPressState state;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    final text = context.qnText;
    final nav = look == QnTabLook.nav;
    final color = active || state.lit
        ? colors.foreground
        : colors.mutedForeground;
    final fill = switch (look) {
      QnTabLook.nav => active || state.lit ? colors.raised : null,
      QnTabLook.pill => active ? colors.panel : null,
      _ => null,
    };
    final style = (nav ? text.ui : text.sm).copyWith(
      color: color,
      fontWeight: nav && !active ? FontWeight.w400 : FontWeight.w500,
    );
    return Opacity(
      opacity: state.enabled ? 1 : 0.5,
      child: AnimatedContainer(
        duration: QnMotion.of(context, QnMotion.quick),
        constraints: BoxConstraints(
          minHeight: switch (look) {
            QnTabLook.nav => density.control + 6,
            QnTabLook.pill => density.control - 2,
            _ => density.control,
          },
        ),
        padding: EdgeInsets.symmetric(
          horizontal: look == QnTabLook.underline ? 6 : 8,
        ),
        decoration: BoxDecoration(
          color: fill ?? Colors.transparent,
          borderRadius: switch (look) {
            QnTabLook.nav => QnRadius.all,
            QnTabLook.pill => QnRadius.allSmall,
            _ => null,
          },
          border: look == QnTabLook.underline
              ? Border(
                  bottom: BorderSide(
                    width: 2,
                    color: active ? colors.accent : Colors.transparent,
                  ),
                )
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: nav
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          spacing: nav ? 8 : 4,
          children: [
            if (tab.icon case final icon?)
              Icon(icon, size: density.icon, color: color),
            Flexible(
              child: Text(
                tab.label,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: style,
              ),
            ),
            ?tab.badge,
          ],
        ),
      ),
    );
  }
}
