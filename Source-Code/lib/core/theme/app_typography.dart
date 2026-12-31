import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// SCORELY typography scale pairing Poppins headings with DM Sans body copy.
abstract final class AppTypography {
  static const String displayFontFamily = 'Poppins';
  static const String bodyFontFamily = 'DM Sans';

  static TextTheme buildTextTheme({
    required Color primaryTextColor,
    required Color secondaryTextColor,
  }) {
    final baseBody = GoogleFonts.dmSansTextTheme();
    final baseDisplay = GoogleFonts.poppinsTextTheme();

    return baseBody.copyWith(
      displayLarge: baseDisplay.displayLarge?.copyWith(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: primaryTextColor,
      ),
      displayMedium: baseDisplay.displayMedium?.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
        color: primaryTextColor,
      ),
      headlineLarge: baseDisplay.headlineLarge?.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
      ),
      headlineMedium: baseDisplay.headlineMedium?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      headlineSmall: baseDisplay.headlineSmall?.copyWith(
        fontSize: 21,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      titleLarge: baseDisplay.titleLarge?.copyWith(
        fontSize: 19,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      titleMedium: baseDisplay.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: primaryTextColor,
      ),
      titleSmall: baseDisplay.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: secondaryTextColor,
      ),
      bodyLarge: baseBody.bodyLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: primaryTextColor,
      ),
      bodyMedium: baseBody.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: primaryTextColor,
      ),
      bodySmall: baseBody.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: secondaryTextColor,
      ),
      labelLarge: baseBody.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: primaryTextColor,
      ),
      labelMedium: baseBody.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: secondaryTextColor,
      ),
      labelSmall: baseBody.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.4,
        color: secondaryTextColor,
      ),
    );
  }
}
