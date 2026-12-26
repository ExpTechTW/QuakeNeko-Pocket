/// The helicorder as a page over a window.
library;

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/keys/key_rules.dart';
import 'package:quakeneko_pocket/app/keys/window_keys.dart';
import 'package:quakeneko_pocket/app/window/app_windows.dart';
import 'package:quakeneko_pocket/core/keys/key_bindings.dart';
import 'package:quakeneko_pocket/core/keys/key_stroke.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/helicorder_page.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff_prompts.dart';

/// The helicorder of [channel] in the window above it, with its keys and what
/// leaves it: a time goes to the waves of the window, and from the monitor wall
/// a range goes to the desk.
class HelicorderRoute extends StatefulWidget {
  /// The page of [channel], or of the one shown last.
  const HelicorderRoute({this.channel, super.key});

  /// `NET.STA.LOC.CHA`.
  final String? channel;

  @override
  State<HelicorderRoute> createState() => _HelicorderRouteState();
}

class _HelicorderRouteState extends State<HelicorderRoute> {
  final GlobalKey<HelicorderPageState> _page = GlobalKey();

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  bool _onKey(KeyEvent event) {
    if (event is KeyUpEvent || !(ModalRoute.of(context)?.isCurrent ?? true)) {
      return false;
    }
    final stroke = KeyStroke.of(event, HardwareKeyboard.instance);
    final config = context.read<WindowScope>().config;
    final key = stroke == null
        ? null
        : helicorderKeyOf(stroke, KeyOverrides.of(config.view.keybindings));
    final page = _page.currentState;
    if (key == null || page == null || isTyping()) return false;
    switch (key) {
      case HelicorderKey.earlier:
        page.earlier();
      case HelicorderKey.later:
        page.later();
      case HelicorderKey.now:
        page.showNow();
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final windows = context.read<AppWindows>();
    final scope = context.read<WindowScope>();
    return ReviewHandoffPrompts(
      handoff: windows.handoff,
      host: windows.host,
      child: HelicorderPage(
        key: _page,
        channel: widget.channel,
        onGoTo: (time) {
          context.pop();
          scope.workspace.goTo(time, at: 0.25);
        },
        // The desk's helicorder is already over the data it would open.
        onAnalyze: scope.mode == WindowMode.live
            ? windows.handoff.openRange
            : null,
      ),
    );
  }
}
