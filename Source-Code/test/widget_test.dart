import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scorely/app.dart';
import 'package:scorely/core/constants/app_constants.dart';
import 'package:scorely/core/theme/app_colors.dart';
import 'package:scorely/core/theme/app_theme.dart';
import 'package:scorely/data/seed_games.dart';
import 'package:scorely/services/preferences_service.dart';
import 'package:scorely/widgets/game_card.dart';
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

  test('SeedGames contains the 10 required traditional Indian games', () {
    final names = SeedGames.all.map((g) => g.name).toList();
    expect(names, [
      'Pallanguzhi',
      'Kabaddi',
      'Kho-Kho',
      'Gilli Danda',
      'Lagori',
      'Uriyadi',
      'Paramapadham',
      'Dayakattai',
      'Bambaram',
      'Silambam',
    ]);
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

    expect(find.text('Namaste, Player!'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('HomeScreen, GamesScreen, drawer, and tabs work smoothly',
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

    // Home welcome banner, logo, featured game cards with Explore buttons
    expect(find.text('Namaste, Player!'), findsOneWidget);
    expect(find.byType(ScorelyLogo), findsWidgets);
    expect(find.text('Featured Games'), findsOneWidget);
    expect(find.text('Pallanguzhi'), findsOneWidget);
    expect(find.byType(GameCard), findsWidgets);
    expect(find.widgetWithText(FilledButton, 'Explore'), findsWidgets);

    // Search filters games on Home
    await tester.enterText(find.byType(TextField).first, 'Silambam');
    await tester.pumpAndSettle();
    expect(find.text('Matching Games (1)'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('Featured Games'), findsOneWidget);

    // Open drawer and navigate to GamesScreen
    await tester.tap(find.byTooltip('Navigation menu'));
    await tester.pumpAndSettle();
    final drawerExplore = find.descendant(
      of: find.byType(Drawer),
      matching: find.text('Explore Games'),
    );
    await tester.tap(drawerExplore);
    await tester.pumpAndSettle();

    // GamesScreen displays all 10 games header & toggles to grid view
    expect(find.text('Traditional Games'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    await tester.tap(find.byTooltip('Switch to grid view'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Switch to card list'), findsOneWidget);

    // Filter GamesScreen by Martial Art -> Silambam
    await tester.tap(find.widgetWithText(ChoiceChip, 'Martial Art').last);
    await tester.pumpAndSettle();
    expect(find.text('Silambam'), findsWidgets);

    // Bottom navigation switches tabs & persists dark mode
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
