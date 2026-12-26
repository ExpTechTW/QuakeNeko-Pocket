/// The main page of a window: the monitor wall, or the review desk.
///
/// The features do not know each other. This is where they meet: what leaves
/// one of them is a callback here.
library;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/keys/window_keys.dart';
import 'package:quakeneko_pocket/app/router/window_nav.dart';
import 'package:quakeneko_pocket/app/window/app_windows.dart';
import 'package:quakeneko_pocket/app/window/window_modals.dart';
import 'package:quakeneko_pocket/app/window/window_waves.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/intensity_layer.dart';
import 'package:quakeneko_pocket/features/events/presentation/desk_event_lists.dart';
import 'package:quakeneko_pocket/features/events/presentation/events_column.dart';
import 'package:quakeneko_pocket/features/events/presentation/goto_time_control.dart';
import 'package:quakeneko_pocket/features/events/presentation/status_bar.dart';
import 'package:quakeneko_pocket/features/events/presentation/window_top_bar.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/event_detail_cards.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/inspector_panel.dart';
import 'package:quakeneko_pocket/features/map/presentation/map_tab.dart';
import 'package:quakeneko_pocket/features/review/data/system_wave_files.dart';
import 'package:quakeneko_pocket/features/review/presentation/data_tab.dart';
import 'package:quakeneko_pocket/features/review/presentation/desk_drops.dart';
import 'package:quakeneko_pocket/features/review/presentation/desk_top_bar.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_station_map.dart';
import 'package:quakeneko_pocket/features/review/presentation/open_desks.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_desk_controller.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff_prompts.dart';
import 'package:quakeneko_pocket/features/review/presentation/workspace_events.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/features/stations/presentation/stations_tab.dart';
import 'package:quakeneko_pocket/features/wave/presentation/toolbar/channel_preset_menu.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_mode.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/shell/workspace_shell.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The page of the [WindowScope] above it.
class WindowPage extends StatefulWidget {
  /// The page.
  const WindowPage({super.key});

  @override
  State<WindowPage> createState() => _WindowPageState();
}

class _WindowPageState extends State<WindowPage> {
  final EventsColumnController _events = EventsColumnController();
  final MenuController _gotoTime = MenuController();

  late final AppWindows _windows = context.read<AppWindows>();
  late final WindowScope _scope = context.read<WindowScope>();
  late final WindowNav _nav = WindowNav(context, _scope.mode);
  late final WindowWaves _waves = WindowWaves(_scope, _nav, _windows);

  bool get _desk => _scope.mode == WindowMode.desk;

  @override
  void dispose() {
    _waves.dispose();
    _events.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => WindowKeys(
    scope: _scope,
    onWaveKey: _waves.onKey,
    onEscape: _waves.escape,
    onGoTo: _gotoTime.open,
    onSettings: _nav.settings,
    onShortcuts: () => _nav.settings(SettingsSection.shortcuts),
    child: ReviewHandoffPrompts(
      handoff: _windows.handoff,
      host: _windows.host,
      // The monitor wall takes no files, as on the desktop.
      child: _desk
          ? DeskDropRegion(child: _deskShell(context))
          : _liveShell(context),
    ),
  );

  Widget _liveShell(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final handoff = _windows.handoff;
    return WorkspaceShell(
      workspace: _scope.workspace,
      topBar: OpenDesks(
        host: _windows.host,
        builder: (context) => LiveTopBar(
          role: const LiveRoleChip(),
          onOpenReview: handoff.openDesk,
          desks: _windows.host.desks.isEmpty
              ? null
              : (context) => [
                  ...openDeskEntries(
                    context,
                    _windows.host,
                    onShow: handoff.show,
                  ),
                  const QnMenuDivider(),
                  QnMenuItem(
                    label: l10n.desksNew,
                    icon: Icons.add,
                    onPressed: handoff.openDesk,
                  ),
                ],
          onManageSources: () => _nav.settings(SettingsSection.sources),
          onOpenLog: _nav.log,
          onOpenSettings: _nav.settings,
          gotoTime: _gotoTime,
        ),
      ),
      leftTabs: _placeTabs(l10n),
      center: _waves.build(context),
      right: eventsShellTab(
        l10n: l10n,
        controller: _events,
        onReview: (event) => _windows.handoff.reviewView(event, _scope),
        detailsBuilder: (_) => const EventDetailCards(),
      ),
      rightBar: (_) => EventsColumnBar(controller: _events),
      statusBar: StatusBar(onOpenLog: _nav.log, detail: _waves.readout),
      modal: windowModal,
    );
  }

  Widget _deskShell(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locate = _windows.autoLocateOf(_scope);
    return WorkspaceShell(
      workspace: _scope.workspace,
      topBar: OpenDesks(
        host: _windows.host,
        builder: (context) => ReviewTopBar(
          onClose: () => _windows.handoff.close(_scope),
          desks: _windows.host.desks.length < 2
              ? null
              : (context) => openDeskEntries(
                  context,
                  _windows.host,
                  onShow: _windows.handoff.show,
                  ticked: true,
                ),
          // The desk stays open: only its page is left.
          brand: QnButton.icon(
            icon: Icons.arrow_back,
            tooltip: l10n.a11yBack,
            onPressed: () => context.go(AppRoutes.wall),
          ),
          time: gotoTimeGroup(controller: _gotoTime),
          problems: problemsGroup(context, onOpenLog: _nav.log),
          tools: toolsGroup(
            context,
            onOpenLog: _nav.log,
            onOpenSettings: _nav.settings,
          ),
        ),
      ),
      leftTabs: [
        ShellTab(
          id: LeftTab.data,
          label: l10n.reviewShellDataTab,
          icon: Icons.storage,
          // What is being typed stays while another tab shows.
          keepAlive: true,
          builder: (_, {required visible}) => DataTab(
            pickFiles: pickWaveFiles,
            map: (_, query) => HistoryStationMap(query: query),
          ),
        ),
        ..._placeTabs(l10n),
      ],
      center: _waves.build(context),
      right: locate == null
          ? null
          : ShellTab(
              id: RightTab.event,
              label: l10n.eventpanelTitle,
              icon: Icons.fact_check_outlined,
              builder: (_, {required visible}) => InspectorPanel(
                autoLocate: locate,
                events: LayoutBuilder(
                  builder: (context, room) => SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        WorkspaceEvents(maxHeight: room.maxHeight * 0.6),
                        DeskEventLists(
                          onPickTime: ReviewDeskController.attach(_scope)
                              .pickTime,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      statusBar: StatusBar(onOpenLog: _nav.log, detail: _waves.readout),
      modal: windowModal,
    );
  }

  List<ShellTab<LeftTab>> _placeTabs(AppLocalizations l10n) => [
    ShellTab(
      id: LeftTab.channels,
      label: l10n.panelChannels,
      icon: Icons.sensors,
      builder: (_, {required visible}) => StationsTab(
        visible: visible,
        presets: const ChannelPresetMenu(),
        onOpenAnalysis: _nav.analysis,
        onOpenHelicorder: _nav.helicorder,
      ),
    ),
    ShellTab(
      id: LeftTab.map,
      label: l10n.panelMap,
      icon: Icons.map_outlined,
      // The map is dear to build and keeps its camera.
      keepAlive: true,
      builder: (_, {required visible}) => MapTab(
        visible: visible,
        onOpenAnalysis: _nav.analysis,
        onOpenHelicorder: _nav.helicorder,
        intensity: _intensity,
      ),
    ),
  ];

  /// The map's second mode, which another feature draws.
  static Widget _intensity(
    BuildContext context, {
    required QnMapController map,
    required bool visible,
    required Widget Function(BuildContext context, MapModeView mode) page,
  }) => IntensityLayer(
    map: map,
    visible: visible,
    builder: (context, mode) => page(
      context,
      MapModeView(
        active: mode.active,
        overlay: mode.overlay,
        onTap: mode.onTap,
        onHover: mode.onHover,
        tip: mode.tip,
        caption: mode.caption,
        legend: mode.legend,
        picker: MapTool(
          child: mode.scaleMenu(context),
          entries: mode.scaleEntries,
        ),
        action: MapTool(
          child: mode.shareButton(context),
          entries: (context) => [mode.shareEntry(context)],
        ),
      ),
    ),
  );
}
