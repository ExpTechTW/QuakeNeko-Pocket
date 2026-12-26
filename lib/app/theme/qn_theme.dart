/// The app theme: the tokens, and Material dressed to match them.
///
/// The app's own components (`lib/shared/ui`) read the tokens directly. The
/// Material themes below are for the widgets that are still Material's (a text
/// field's handles, a page route, a widget from a package): dense, quiet, 1 px
/// lines, no elevation. An unthemed Material widget is easy to spot, which is
/// exactly what it should not be.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/app/theme/qn_density.dart';
import 'package:quakeneko_pocket/app/theme/qn_text.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';

export 'package:quakeneko_pocket/app/theme/qn_colors.dart';
export 'package:quakeneko_pocket/app/theme/qn_density.dart';
export 'package:quakeneko_pocket/app/theme/qn_motion.dart';
export 'package:quakeneko_pocket/app/theme/qn_text.dart';
export 'package:quakeneko_pocket/core/engine/model/config.dart'
    show ThemeSetting;

/// Corner radii. Two sizes: the app has square corners that are not sharp.
abstract final class QnRadius {
  const QnRadius._();

  /// Controls, panels, menus, dialogs.
  static const Radius medium = Radius.circular(3);

  /// Marks inside a control.
  static const Radius small = Radius.circular(2);

  /// [medium] on every corner.
  static const BorderRadius all = BorderRadius.all(medium);

  /// [small] on every corner.
  static const BorderRadius allSmall = BorderRadius.all(small);
}

/// The one shadow, under menus and dialogs only.
const List<BoxShadow> qnFloatingShadow = [
  BoxShadow(color: Color(0x59000000), offset: Offset(0, 8), blurRadius: 24),
];

/// What a dialog is drawn over.
const Color qnBackdrop = Color(0x66000000);

/// The tokens, from any widget.
extension QnThemeContext on BuildContext {
  /// The colours of the theme in force.
  ///
  /// Falls back to the set for the ambient brightness: a widget under a bare
  /// `MaterialApp` (a test, a system overlay) still draws.
  QnColors get qnColors {
    final theme = Theme.of(this);
    return theme.extension<QnColors>() ?? QnColors.of(theme.brightness);
  }

  /// The sizes of the density in force.
  QnDensity get qnDensity =>
      Theme.of(this).extension<QnDensity>() ?? QnDensity.compact;

  /// The text styles for both.
  QnText get qnText => QnText(
    qnColors,
    qnDensity,
    family: Theme.of(this).textTheme.bodyMedium?.fontFamily,
  );
}

/// The theme the user chose, as Flutter's own setting.
extension ThemeSettingMode on ThemeSetting {
  /// Follows the system, or not.
  ThemeMode get mode => switch (this) {
    ThemeSetting.system => ThemeMode.system,
    ThemeSetting.light => ThemeMode.light,
    ThemeSetting.dark => ThemeMode.dark,
  };
}

/// The theme for one [brightness] and [density].
ThemeData qnThemeData({
  required Brightness brightness,
  Density density = Density.compact,
}) {
  final colors = QnColors.of(brightness);
  final sizes = QnDensity.of(density);
  final text = QnText(colors, sizes);
  final scheme = ColorScheme(
    brightness: brightness,
    primary: colors.accent,
    onPrimary: colors.accentForeground,
    primaryContainer: colors.raised,
    onPrimaryContainer: colors.accent,
    secondary: colors.raised,
    onSecondary: colors.foreground,
    secondaryContainer: colors.raised,
    onSecondaryContainer: colors.foreground,
    error: colors.danger,
    onError: colors.background,
    surface: colors.background,
    onSurface: colors.foreground,
    onSurfaceVariant: colors.mutedForeground,
    surfaceContainerLowest: colors.background,
    surfaceContainerLow: colors.panel,
    surfaceContainer: colors.panel,
    surfaceContainerHigh: colors.raised,
    surfaceContainerHighest: colors.raised,
    surfaceTint: Colors.transparent,
    outline: colors.input,
    outlineVariant: colors.border,
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: colors.raised,
    onInverseSurface: colors.foreground,
    inversePrimary: colors.accent,
  );
  final line = BorderSide(color: colors.border);
  const shape = RoundedRectangleBorder(borderRadius: QnRadius.all);
  final outlined = RoundedRectangleBorder(
    borderRadius: QnRadius.all,
    side: line,
  );

  final buttonBase = ButtonStyle(
    minimumSize: WidgetStatePropertyAll(Size(sizes.control, sizes.control)),
    padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 10)),
    shape: const WidgetStatePropertyAll(shape),
    elevation: const WidgetStatePropertyAll(0),
    textStyle: WidgetStatePropertyAll(text.uiStrong.copyWith(height: 1.1)),
    iconSize: WidgetStatePropertyAll(sizes.icon),
    visualDensity: VisualDensity.standard,
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    overlayColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.focused)
          ? colors.accent.withValues(alpha: 0.12)
          : colors.raised,
    ),
  );
  final menuStyle = MenuStyle(
    backgroundColor: WidgetStatePropertyAll(colors.raised),
    surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
    shadowColor: const WidgetStatePropertyAll(Colors.black54),
    elevation: const WidgetStatePropertyAll(8),
    shape: WidgetStatePropertyAll(outlined),
    padding: const WidgetStatePropertyAll(EdgeInsets.all(4)),
  );
  OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: QnRadius.all,
        borderSide: BorderSide(color: color, width: width),
      );
  WidgetStateProperty<Color?> selectedFill(Color off) =>
      WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return colors.dim;
        return states.contains(WidgetState.selected) ? colors.accent : off;
      });

  return ThemeData(
    brightness: brightness,
    colorScheme: scheme,
    extensions: [colors, sizes],
    scaffoldBackgroundColor: colors.background,
    canvasColor: colors.panel,
    cardColor: colors.panel,
    dividerColor: colors.border,
    disabledColor: colors.dim,
    hintColor: colors.mutedForeground,
    focusColor: colors.accent.withValues(alpha: 0.12),
    hoverColor: colors.raised,
    highlightColor: colors.raised,
    splashColor: Colors.transparent,
    // A ripple is Material's signature; a row that turns `raised` says the
    // same thing without it.
    splashFactory: NoSplash.splashFactory,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    visualDensity: VisualDensity.compact,
    textTheme: TextTheme(
      displayLarge: text.lg,
      displayMedium: text.lg,
      displaySmall: text.lg,
      headlineLarge: text.lg,
      headlineMedium: text.lg,
      headlineSmall: text.lg,
      titleLarge: text.lg.copyWith(fontWeight: FontWeight.w500),
      titleMedium: text.uiStrong,
      titleSmall: text.uiStrong,
      bodyLarge: text.ui,
      bodyMedium: text.ui,
      bodySmall: text.smMuted,
      labelLarge: text.uiStrong,
      labelMedium: text.sm,
      labelSmall: text.micro,
    ),
    iconTheme: IconThemeData(color: colors.foreground, size: sizes.icon),
    primaryIconTheme: IconThemeData(color: colors.foreground, size: sizes.icon),
    dividerTheme: DividerThemeData(
      color: colors.border,
      thickness: 1,
      space: 1,
    ),
    appBarTheme: AppBarThemeData(
      backgroundColor: colors.panel,
      foregroundColor: colors.foreground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      toolbarHeight: sizes.toolbar,
      titleSpacing: 8,
      titleTextStyle: text.lg.copyWith(fontWeight: FontWeight.w500),
      iconTheme: IconThemeData(color: colors.foreground, size: sizes.icon),
      shape: Border(bottom: line),
    ),
    cardTheme: CardThemeData(
      color: colors.panel,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: outlined,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: colors.panel,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shape: outlined,
      barrierColor: qnBackdrop,
      titleTextStyle: text.lg.copyWith(fontWeight: FontWeight.w500),
      contentTextStyle: text.ui,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.panel,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: Border(top: line),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: buttonBase.copyWith(
        backgroundColor: WidgetStatePropertyAll(colors.accent),
        foregroundColor: WidgetStatePropertyAll(colors.accentForeground),
        overlayColor: WidgetStatePropertyAll(
          colors.accentForeground.withValues(alpha: 0.1),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: buttonBase.copyWith(
        backgroundColor: WidgetStatePropertyAll(colors.raised),
        foregroundColor: WidgetStatePropertyAll(colors.foreground),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: buttonBase.copyWith(
        foregroundColor: WidgetStatePropertyAll(colors.foreground),
        side: WidgetStatePropertyAll(line),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: buttonBase.copyWith(
        foregroundColor: WidgetStatePropertyAll(colors.foreground),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: buttonBase.copyWith(
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
        foregroundColor: WidgetStatePropertyAll(colors.foreground),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: buttonBase.copyWith(
        side: WidgetStatePropertyAll(line),
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.raised
              : Colors.transparent,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colors.accent
              : colors.foreground,
        ),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: selectedFill(Colors.transparent),
      checkColor: WidgetStatePropertyAll(colors.accentForeground),
      side: BorderSide(color: colors.input),
      shape: const RoundedRectangleBorder(borderRadius: QnRadius.allSmall),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      splashRadius: 0,
    ),
    radioTheme: RadioThemeData(
      fillColor: selectedFill(colors.input),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
      splashRadius: 0,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? colors.accentForeground
            : colors.mutedForeground,
      ),
      trackColor: selectedFill(colors.raised),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? colors.accent
            : colors.input,
      ),
      trackOutlineWidth: const WidgetStatePropertyAll(1),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      splashRadius: 0,
    ),
    sliderTheme: SliderThemeData(
      trackHeight: 2,
      activeTrackColor: colors.accent,
      inactiveTrackColor: colors.border,
      thumbColor: colors.accent,
      overlayShape: SliderComponentShape.noOverlay,
      thumbShape: const RoundSliderThumbShape(
        enabledThumbRadius: 7,
        elevation: 0,
        pressedElevation: 0,
      ),
      showValueIndicator: ShowValueIndicator.never,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: colors.foreground,
      linearTrackColor: colors.border,
      circularTrackColor: Colors.transparent,
      linearMinHeight: 3,
    ),
    inputDecorationTheme: InputDecorationThemeData(
      isDense: true,
      filled: true,
      fillColor: colors.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      hintStyle: text.ui.copyWith(color: colors.mutedForeground),
      labelStyle: text.smMuted,
      helperStyle: text.microMuted,
      errorStyle: text.micro.copyWith(color: colors.danger),
      prefixIconColor: colors.mutedForeground,
      suffixIconColor: colors.mutedForeground,
      border: inputBorder(colors.input),
      enabledBorder: inputBorder(colors.input),
      disabledBorder: inputBorder(colors.border),
      focusedBorder: inputBorder(colors.accent, 1.5),
      errorBorder: inputBorder(colors.danger),
      focusedErrorBorder: inputBorder(colors.danger, 1.5),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: colors.accent,
      selectionColor: colors.accent.withValues(alpha: 0.3),
      selectionHandleColor: colors.accent,
    ),
    menuTheme: MenuThemeData(style: menuStyle),
    menuBarTheme: MenuBarThemeData(style: menuStyle),
    menuButtonTheme: MenuButtonThemeData(
      style: buttonBase.copyWith(
        minimumSize: WidgetStatePropertyAll(Size(sizes.listRow, sizes.listRow)),
        foregroundColor: WidgetStatePropertyAll(colors.foreground),
        textStyle: WidgetStatePropertyAll(text.ui),
        overlayColor: WidgetStatePropertyAll(
          colors.accent.withValues(alpha: 0.14),
        ),
      ),
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: text.ui,
      menuStyle: menuStyle,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: colors.raised,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black54,
      elevation: 8,
      shape: outlined,
      textStyle: text.ui,
      labelTextStyle: WidgetStatePropertyAll(text.ui),
      menuPadding: const EdgeInsets.all(4),
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: colors.raised,
        borderRadius: QnRadius.all,
        border: Border.fromBorderSide(line),
      ),
      textStyle: text.sm,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      margin: const EdgeInsets.all(8),
      constraints: const BoxConstraints(maxWidth: 320),
      waitDuration: const Duration(milliseconds: 400),
      showDuration: const Duration(seconds: 4),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: colors.raised,
      contentTextStyle: text.ui,
      actionTextColor: colors.accent,
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      shape: outlined,
      insetPadding: const EdgeInsets.all(12),
    ),
    listTileTheme: ListTileThemeData(
      dense: true,
      minTileHeight: sizes.listRow,
      minVerticalPadding: 4,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      horizontalTitleGap: 8,
      titleTextStyle: text.ui,
      subtitleTextStyle: text.smMuted,
      leadingAndTrailingTextStyle: text.smMuted,
      iconColor: colors.mutedForeground,
      selectedColor: colors.accent,
      selectedTileColor: colors.raised,
      shape: const RoundedRectangleBorder(),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: colors.accent,
      unselectedLabelColor: colors.mutedForeground,
      labelStyle: text.uiStrong,
      unselectedLabelStyle: text.uiStrong,
      indicatorColor: colors.accent,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: colors.border,
      overlayColor: WidgetStatePropertyAll(colors.raised),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: colors.raised,
      side: line,
      shape: outlined,
      labelStyle: text.sm,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      elevation: 0,
      pressElevation: 0,
    ),
    scrollbarTheme: ScrollbarThemeData(
      thickness: const WidgetStatePropertyAll(3),
      radius: QnRadius.small,
      thumbColor: WidgetStatePropertyAll(
        colors.mutedForeground.withValues(alpha: 0.5),
      ),
      crossAxisMargin: 1,
    ),
    expansionTileTheme: ExpansionTileThemeData(
      iconColor: colors.mutedForeground,
      collapsedIconColor: colors.mutedForeground,
      textColor: colors.foreground,
      shape: const RoundedRectangleBorder(),
      collapsedShape: const RoundedRectangleBorder(),
    ),
  );
}
