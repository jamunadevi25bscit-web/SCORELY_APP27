import 'package:material_ui/material_ui.dart';

/// Centralized rounded Material icon tokens for consistent iconography.
abstract final class AppIcons {
  // Navigation
  static const IconData home = Icons.home_outlined;
  static const IconData homeSelected = Icons.home_rounded;
  static const IconData scores = Icons.scoreboard_outlined;
  static const IconData scoresSelected = Icons.scoreboard_rounded;
  static const IconData analytics = Icons.insights_outlined;
  static const IconData analyticsSelected = Icons.insights_rounded;
  static const IconData settings = Icons.settings_outlined;
  static const IconData settingsSelected = Icons.settings_rounded;

  // Appearance
  static const IconData themeSystem = Icons.brightness_auto_rounded;
  static const IconData themeLight = Icons.light_mode_rounded;
  static const IconData themeDark = Icons.dark_mode_rounded;

  // Foundation & Actions
  static const IconData palette = Icons.palette_rounded;
  static const IconData typography = Icons.text_fields_rounded;
  static const IconData icons = Icons.grid_view_rounded;
  static const IconData layers = Icons.layers_rounded;
  static const IconData storage = Icons.storage_rounded;
  static const IconData chart = Icons.bar_chart_rounded;
  static const IconData info = Icons.info_outline_rounded;
  static const IconData add = Icons.add_rounded;
  static const IconData trophy = Icons.emoji_events_rounded;
  static const IconData check = Icons.check_circle_rounded;
}
