/// The monitor wall: the shell around the waveform, with the channel list as
/// its left panel.
///
/// The panes are slots. Home does not import the waveform feature; the router
/// is what fills them.
library;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/app_time.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/shell/top_bar.dart';
import 'package:quakeneko_pocket/shared/shell/workspace_shell.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Home: status, channels, waveform.
class HomePage extends StatefulWidget {
  /// [statusTrailing] is the connection summary. [sidePanel] is the channel
  /// list. [mainPanel] is the waveform.
  const HomePage({
    super.key,
    required this.statusTrailing,
    required this.sidePanel,
    required this.mainPanel,
  });

  /// Connection summary, supplied by the router.
  final Widget statusTrailing;

  /// Channel list, supplied by the router.
  final Widget sidePanel;

  /// Waveform, supplied by the router.
  final Widget mainPanel;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  WorkspaceController? _workspace;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Once: after that the folds are the user's, and turning the screen does
    // not change them. A phone starts with the waves alone; three columns do
    // not fit it.
    _workspace ??= WorkspaceController(
      initial: WorkspaceState.monitor(
        folded: ShellMode.of(MediaQuery.sizeOf(context)) == ShellMode.phone,
      ).copyWith.left(tab: LeftTab.channels),
      now: () => AppTime.utc.microsecondsSinceEpoch / 1e6,
    );
  }

  @override
  void dispose() {
    _workspace?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    void openSettings() => context.pushNamed(AppRoutes.settings);
    return WorkspaceShell(
      workspace: _workspace!,
      labels: ShellLabels(
        collapseLeft: l10n.panelCollapse,
        expandLeft: l10n.panelExpand,
        collapseRight: l10n.eventpanelCollapse,
        expandRight: l10n.eventpanelExpand,
      ),
      topBar: TopBarFrame(
        moreLabel: l10n.waveToolbarMore,
        brand: Text(l10n.appName, maxLines: 1, style: text.uiStrong),
        role: widget.statusTrailing,
        tools: FittingGroup(
          id: TopBarGroup.tools,
          child: QnButton.icon(
            icon: Icons.settings_outlined,
            tooltip: l10n.actionSettings,
            onPressed: openSettings,
          ),
          entries: (context) => [
            QnMenuItem(
              label: l10n.actionSettings,
              icon: Icons.settings_outlined,
              onPressed: openSettings,
            ),
          ],
        ),
      ),
      statusBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            l10n.engineVersion(
              version: context.watch<EngineInfo>().engineVersion,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.microMuted,
          ),
        ),
      ),
      leftTabs: [
        ShellTab(
          id: LeftTab.channels,
          label: l10n.panelChannels,
          icon: Icons.sensors,
          builder: (context, {required visible}) => widget.sidePanel,
        ),
      ],
      center: widget.mainPanel,
    );
  }
}
