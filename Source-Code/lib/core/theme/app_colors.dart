import 'package:material_ui/material_ui.dart';

/// Core SCORELY brand palette built around orange, green, brown, and cream.
abstract final class AppColors {
  // Primary: Warm Orange
  static const Color orange = Color(0xFFD96B1F);
  static const Color orangeBright = Color(0xFFF39649);
  static const Color orangeSoft = Color(0xFFFCE2C9);
  static const Color orangeDeep = Color(0xFF7D3706);

  // Secondary: Forest Green
  static const Color green = Color(0xFF2E6F40);
  static const Color greenBright = Color(0xFF73C488);
  static const Color greenSoft = Color(0xFFD7ECDC);
  static const Color greenDeep = Color(0xFF153B20);

  // Tertiary & Ink: Earthy Brown
  static const Color brown = Color(0xFF5C3D2E);
  static const Color brownLight = Color(0xFFD9B59F);
  static const Color brownSoft = Color(0xFFECDACD);
  static const Color brownDark = Color(0xFF2E1E16);
  static const Color brownMuted = Color(0xFF7A5D4F);

  // Neutral Canvas: Warm Cream
  static const Color cream = Color(0xFFFAF3E0);
  static const Color creamCard = Color(0xFFFFFBF0);
  static const Color creamContainer = Color(0xFFF0E4C8);
  static const Color creamContainerHigh = Color(0xFFE6D6B5);
  static const Color creamOutline = Color(0xFFCBB699);
  static const Color creamOutlineVariant = Color(0xFFE2D3BA);

  // Dark Mode Espresso Surfaces
  static const Color darkBackground = Color(0xFF1C1410);
  static const Color darkSurface = Color(0xFF261B15);
  static const Color darkSurfaceContainer = Color(0xFF33251D);
  static const Color darkSurfaceContainerHigh = Color(0xFF403026);
  static const Color darkOutline = Color(0xFF7E6658);
  static const Color darkOutlineVariant = Color(0xFF4D3B30);

  // Semantic Error (warm brick red harmonizing with the palette)
  static const Color errorLight = Color(0xFFB33A2E);
  static const Color errorDark = Color(0xFFF28B82);
  static const Color errorContainerLight = Color(0xFFF9DAD6);
  static const Color errorContainerDark = Color(0xFF601B16);
}
