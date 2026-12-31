import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scorely/app.dart';
import 'package:scorely/core/constants/app_constants.dart';
import 'package:scorely/core/theme/app_colors.dart';
import 'package:scorely/core/theme/app_theme.dart';
import 'package:scorely/services/preferences_service.dart';
import 'package:scorely/widgets/scorely_logo.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('AppTheme uses orange, green, brown, and cream brand palette', () {
    final lightScheme = AppTheme.light.colorScheme;
    expect(lightScheme.primary, AppColors.orange);
    expect(lightScheme.secondary, AppColors.green);
    expect(lightScheme.tertiary, AppColors.brown);
    expect(lightScheme.surface, AppColors.cream);
    expect(AppTheme.light.useMaterial3, isTrue);

    final darkScheme = AppTheme.dark.colorScheme;
    expect(darkScheme.primary, AppColors.orangeBright);
    expect(darkScheme.secondary, AppColors.greenBright);
    expect(darkScheme.tertiary, AppColors.brownLight);
    expect(darkScheme.surface, AppColors.darkBackground);
    expect(AppTheme.dark.useMaterial3, isTrue);
  });

  testWidgets('SplashScreen displays logo, name, tagline and navigates to shell',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final preferencesService = PreferencesService(prefs);

    await tester.pumpWidget(ScorelyApp(preferencesService: preferencesService));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(ScorelyLogo), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);
    expect(find.text('Traditional Indian Games'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Welcome to SCORELY'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('ScorelyApp renders shell, palette, and switches tabs',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final preferencesService = PreferencesService(prefs);

    await tester.pumpWidget(
      ScorelyApp(
        preferencesService: preferencesService,
        showSplash: false,
      ),
    );

    expect(find.text('Welcome to SCORELY'), findsOneWidget);
    expect(find.byType(ScorelyLogo), findsWidgets);
    expect(find.text('Brand Palette'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.text('Scores'));
    await tester.pumpAndSettle();
    expect(find.text('No scores yet'), findsOneWidget);

    await tester.tap(find.text('Analytics'));
    await tester.pumpAndSettle();
    expect(find.text('Analytics ready'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(prefs.getString('scorely_theme_mode'), 'dark');
  });
}
