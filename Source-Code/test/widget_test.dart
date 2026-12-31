import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:scorely/app.dart';
import 'package:scorely/core/constants/app_constants.dart';
import 'package:scorely/core/theme/app_colors.dart';
import 'package:scorely/core/theme/app_theme.dart';
import 'package:scorely/core/utils/game_search.dart';
import 'package:scorely/data/quiz_data.dart';
import 'package:scorely/data/seed_games.dart';
import 'package:scorely/models/quiz_result.dart';
import 'package:scorely/screens/analytics_screen.dart';
import 'package:scorely/screens/facts_screen.dart';
import 'package:scorely/screens/favourites_screen.dart';
import 'package:scorely/screens/game_details_screen.dart';
import 'package:scorely/screens/game_search_screen.dart';
import 'package:scorely/screens/heritage_screen.dart';
import 'package:scorely/screens/how_to_play_screen.dart';
import 'package:scorely/screens/quiz_result_screen.dart';
import 'package:scorely/screens/quiz_screen.dart';
import 'package:scorely/screens/rules_screen.dart';
import 'package:scorely/screens/score_calculator_screen.dart';
import 'package:scorely/screens/tamil_nadu_games_screen.dart';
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

  test('SeedGames contains all 10 games with complete detail metadata', () {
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

    for (final game in SeedGames.all) {
      expect(game.description.trim(), isNotEmpty);
      expect(game.origin.trim(), isNotEmpty);
      expect(game.history.trim(), isNotEmpty);
      expect(game.players.trim(), isNotEmpty);
      expect(game.materials, isNotEmpty);
      expect(game.howToPlaySteps.length, greaterThanOrEqualTo(5));
      expect(game.winningTip.trim(), isNotEmpty);
      expect(game.rules.length, greaterThanOrEqualTo(5));
      expect(game.foulsAndPenalties.length, greaterThanOrEqualTo(3));
      expect(game.scoring.methodTitle.trim(), isNotEmpty);
      expect(game.scoring.pointBreakdown.length, greaterThanOrEqualTo(3));
      expect(game.scoring.exampleCalculation.trim(), isNotEmpty);
      expect(game.scoring.winningCondition.trim(), isNotEmpty);
    }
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

  testWidgets('GameDetailsScreen displays intro, origin, history, players, materials',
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

    // Open Pallanguzhi details from Featured Games Explore button
    final exploreButton = find.widgetWithText(FilledButton, 'Explore').first;
    await tester.ensureVisible(exploreButton);
    await tester.pumpAndSettle();
    await tester.tap(exploreButton);
    await tester.pumpAndSettle();

    expect(find.byType(GameDetailsScreen), findsOneWidget);
    expect(find.text('Introduction'), findsOneWidget);
    expect(find.text('Origin'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Required Materials'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Number of Players'), findsOneWidget);
    expect(find.text('Required Materials'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(GameDetailsScreen), findsNothing);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('HowToPlayScreen shows step-by-step instructions and tracks progress',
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

    final exploreButton = find.widgetWithText(FilledButton, 'Explore').first;
    await tester.ensureVisible(exploreButton);
    await tester.pumpAndSettle();
    await tester.tap(exploreButton);
    await tester.pumpAndSettle();

    final howToPlayButton = find.widgetWithText(ElevatedButton, 'How to Play');
    await tester.scrollUntilVisible(
      howToPlayButton,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(howToPlayButton);
    await tester.pumpAndSettle();
    await tester.tap(howToPlayButton);
    await tester.pumpAndSettle();

    expect(find.byType(HowToPlayScreen), findsOneWidget);
    expect(find.text('Step-by-Step Guide'), findsOneWidget);
    expect(find.text('0 / 6 steps'), findsOneWidget);

    await tester.ensureVisible(find.text('Step 1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Step 1'));
    await tester.pumpAndSettle();
    expect(find.text('Done'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('1 / 6 steps'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('1 / 6 steps'), findsOneWidget);
  });

  testWidgets('RulesScreen displays rules and regulations for all 10 games',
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

    // Open Rules & Regulations from the navigation drawer
    await tester.tap(find.byTooltip('Navigation menu'));
    await tester.pumpAndSettle();
    final drawerScrollable = find.descendant(
      of: find.byType(Drawer),
      matching: find.byType(Scrollable),
    );
    final rulesItem = find.descendant(
      of: find.byType(Drawer),
      matching: find.text('Rules & Regulations'),
    );
    await tester.scrollUntilVisible(
      rulesItem,
      120,
      scrollable: drawerScrollable,
    );
    await tester.ensureVisible(rulesItem);
    await tester.pumpAndSettle();
    await tester.tap(rulesItem);
    await tester.pumpAndSettle();

    expect(find.byType(RulesScreen), findsOneWidget);
    expect(find.text('Fair Play Rulebook'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    expect(find.text('Core Rules'), findsOneWidget);
    expect(find.text('Regulations & Fouls'), findsOneWidget);

    // Search filters to a specific game's rules
    await tester.enterText(find.byType(TextField).first, 'Silambam');
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(Card),
        matching: find.text('Silambam'),
      ),
      findsOneWidget,
    );
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('ScoreCalculatorScreen calculates points, undoes, and saves results',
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

    // Open Score Calculator from drawer
    await tester.tap(find.byTooltip('Navigation menu'));
    await tester.pumpAndSettle();
    final drawerScrollable = find.descendant(
      of: find.byType(Drawer),
      matching: find.byType(Scrollable),
    );
    final calcItem = find.descendant(
      of: find.byType(Drawer),
      matching: find.text('Score Calculator'),
    );
    await tester.scrollUntilVisible(
      calcItem,
      120,
      scrollable: drawerScrollable,
    );
    await tester.ensureVisible(calcItem);
    await tester.pumpAndSettle();
    await tester.tap(calcItem);
    await tester.pumpAndSettle();

    expect(find.byType(ScoreCalculatorScreen), findsOneWidget);
    expect(find.text('KABADDI'), findsOneWidget);

    // Add Super Tackle (+2) and Touch (+1) to Team A -> 3
    final sideACard = find.byKey(const ValueKey('side_a_controls'));
    await tester.ensureVisible(sideACard);
    await tester.tap(
      find.descendant(of: sideACard, matching: find.text('Super Tackle')),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: sideACard, matching: find.text('Touch')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Team A leads by +3 pts'), findsOneWidget);

    // Undo last action (+1) -> Team A leads by +2 pts
    await tester.tap(find.byTooltip('Undo last score'));
    await tester.pumpAndSettle();
    expect(find.text('Team A leads by +2 pts'), findsOneWidget);

    // Save result
    final saveButton = find.widgetWithText(FilledButton, 'Save Result');
    await tester.scrollUntilVisible(
      saveButton,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    expect(find.text('Saved Results (1)'), findsOneWidget);
  });

  testWidgets('HeritageScreen displays timeline, pillars, and regional legacy',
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

    await tester.tap(find.byTooltip('Navigation menu'));
    await tester.pumpAndSettle();
    final drawerScrollable = find.descendant(
      of: find.byType(Drawer),
      matching: find.byType(Scrollable),
    );
    final heritageItem = find.descendant(
      of: find.byType(Drawer),
      matching: find.text('Cultural Heritage'),
    );
    await tester.scrollUntilVisible(
      heritageItem,
      120,
      scrollable: drawerScrollable,
    );
    await tester.ensureVisible(heritageItem);
    await tester.pumpAndSettle();
    await tester.tap(heritageItem);
    await tester.pumpAndSettle();

    expect(find.byType(HeritageScreen), findsOneWidget);
    expect(find.text('4,000+ Years of Living Play'), findsOneWidget);
    expect(find.text('Historical Journey'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Why They Matter'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Why They Matter'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Preserve the Tradition'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Preserve the Tradition'), findsOneWidget);
  });

  testWidgets('TamilNaduGamesScreen highlights Tamil Nadu games and heritage',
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

    final tnCard = find.text('Tamil Nadu Games');
    await tester.scrollUntilVisible(
      tnCard,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(tnCard);
    await tester.pumpAndSettle();
    await tester.tap(tnCard);
    await tester.pumpAndSettle();

    expect(find.byType(TamilNaduGamesScreen), findsOneWidget);
    expect(find.text('Tamil Nadu Heritage Games'), findsOneWidget);
    expect(find.text('Cultural Background'), findsWidgets);
    expect(find.text('Featured Tamil Nadu Games'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Also Cherished: Chadugudu (Kabaddi)'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Also Cherished: Chadugudu (Kabaddi)'), findsOneWidget);
  });

  testWidgets('FactsScreen cycles spotlight fact, bookmarks, and filters',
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

    final factsCard = find.text('Interesting Facts');
    await tester.scrollUntilVisible(
      factsCard,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(factsCard);
    await tester.pumpAndSettle();
    await tester.tap(factsCard);
    await tester.pumpAndSettle();

    expect(find.byType(FactsScreen), findsOneWidget);
    expect(find.text('DID YOU KNOW?'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);

    // Cycle spotlight card
    await tester.tap(find.text('Next Fact'));
    await tester.pumpAndSettle();
    expect(
      find.text('One Breath, Zero Equipment, Asian Games Stage'),
      findsWidgets,
    );

    // Bookmark the first fact card and filter by saved
    await tester.tap(find.byTooltip('Save fact').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Show saved facts'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
  });

  test('GameSearch ranks exact name prefix matches and filters Indoor/Outdoor', () {
    final all = GameSearch.findGames('');
    expect(all.length, 10);

    final indoor = GameSearch.findGames('', environment: GameSearch.envIndoor);
    expect(
      indoor.map((g) => g.name).toList(),
      ['Pallanguzhi', 'Paramapadham', 'Dayakattai'],
    );

    final outdoor = GameSearch.findGames('', environment: GameSearch.envOutdoor);
    expect(outdoor.length, 7);

    final indoorBoard = GameSearch.findGames(
      '',
      environment: GameSearch.envIndoor,
      category: 'Board',
    );
    expect(
      indoorBoard.map((g) => g.name).toList(),
      ['Paramapadham', 'Dayakattai'],
    );

    final kho = GameSearch.findGames('kho');
    expect(kho.first.name, 'Kho-Kho');

    final gilli = GameSearch.findGames('gilli');
    expect(gilli.map((g) => g.name).toList(), ['Gilli Danda']);

    final none = GameSearch.findGames('zzzz-nonexistent');
    expect(none, isEmpty);
  });

  testWidgets('CategoryFilterBar filters Indoor, Outdoor, and category games',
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

    // Navigate to Games tab
    await tester.tap(find.text('Games'));
    await tester.pumpAndSettle();
    expect(find.text('10'), findsOneWidget);

    // Filter to Indoor games -> 3 games
    await tester.tap(
      find.descendant(
        of: find.byType(SegmentedButton<String>).last,
        matching: find.text('Indoor'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('3'), findsOneWidget);

    // Combine with Board category -> 2 games (Paramapadham, Dayakattai)
    await tester.tap(find.widgetWithText(ChoiceChip, 'Board').last);
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);

    // Switch to Outdoor with All category -> 7 games
    await tester.tap(find.widgetWithText(ChoiceChip, 'All').last);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(SegmentedButton<String>).last,
        matching: find.text('Outdoor'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('7'), findsOneWidget);
  });

  testWidgets('GameSearchScreen searches games by name and opens details',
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

    await tester.tap(find.byTooltip('Search games'));
    await tester.pumpAndSettle();

    expect(find.byType(GameSearchScreen), findsOneWidget);
    expect(find.text('All Traditional Games (10)'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Lagori');
    await tester.pumpAndSettle();
    expect(find.text('1 matching game'), findsOneWidget);

    // Non-matching query shows empty state
    await tester.enterText(find.byType(TextField).first, 'Checkers');
    await tester.pumpAndSettle();
    expect(find.text('No game found'), findsOneWidget);

    // Quick-clear resets results
    await tester.tap(find.widgetWithText(FilledButton, 'Clear Search'));
    await tester.pumpAndSettle();
    expect(find.text('All Traditional Games (10)'), findsOneWidget);

    // Tap quick find chip to search Kabaddi and open details
    await tester.tap(find.widgetWithText(ActionChip, 'Kabaddi'));
    await tester.pumpAndSettle();
    expect(find.text('1 matching game'), findsOneWidget);
    await tester.tap(find.byType(Card).first);
    await tester.pumpAndSettle();
    expect(find.byType(GameDetailsScreen), findsOneWidget);
  });

  testWidgets('Favourite toggle saves to local storage and shows in FavouritesScreen',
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

    // Navigate to Games tab and tap Pallanguzhi heart
    await tester.tap(find.text('Games'));
    await tester.pumpAndSettle();
    final favTooltip = find.byTooltip('Add Pallanguzhi to favourites');
    expect(favTooltip, findsOneWidget);
    await tester.tap(favTooltip);
    await tester.pumpAndSettle();

    // Persisted in SharedPreferences
    expect(
      prefs.getStringList(AppConstants.favouriteGamesKey),
      ['pallanguzhi'],
    );
    expect(
      find.byTooltip('Remove Pallanguzhi from favourites'),
      findsOneWidget,
    );

    // Open FavouritesScreen from AppBar icon and verify game appears
    await tester.tap(find.byTooltip('Favourite games'));
    await tester.pumpAndSettle();
    expect(find.byType(FavouritesScreen), findsOneWidget);
    expect(find.text('Favourite Games'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('Pallanguzhi'), findsOneWidget);

    // Unfavourite inside FavouritesScreen -> shows empty state
    await tester.tap(find.byTooltip('Remove Pallanguzhi from favourites'));
    await tester.pumpAndSettle();
    expect(find.text('No favourites yet'), findsOneWidget);
    expect(prefs.getStringList(AppConstants.favouriteGamesKey), isEmpty);
  });

  test('QuizData has 10 multiple-choice questions with 4 valid options each', () {
    expect(QuizData.questions.length, 10);
    for (final q in QuizData.questions) {
      expect(q.options.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.explanation.trim(), isNotEmpty);
    }
  });

  test('QuizResult calculates marks, grade, and status automatically', () {
    final questions = QuizData.questions;

    // All 10 correct -> 100 / 100, A+, Excellent
    final perfectAnswers = {
      for (var i = 0; i < questions.length; i++) i: questions[i].correctIndex,
    };
    final perfect = QuizResult.calculate(
      questions: questions,
      answers: perfectAnswers,
    );
    expect(perfect.correctCount, 10);
    expect(perfect.wrongCount, 0);
    expect(perfect.earnedMarks, 100);
    expect(perfect.totalMarks, 100);
    expect(perfect.percentage, 100.0);
    expect(perfect.grade, 'A+');
    expect(perfect.status, 'Excellent');
    expect(perfect.isPassed, isTrue);

    // 3 correct, 7 wrong -> 30 / 100, D, Try Again
    final lowAnswers = {
      for (var i = 0; i < questions.length; i++)
        i: i < 3
            ? questions[i].correctIndex
            : (questions[i].correctIndex + 1) % 4,
    };
    final low = QuizResult.calculate(
      questions: questions,
      answers: lowAnswers,
    );
    expect(low.correctCount, 3);
    expect(low.wrongCount, 7);
    expect(low.earnedMarks, 30);
    expect(low.totalMarks, 100);
    expect(low.percentage, 30.0);
    expect(low.grade, 'D');
    expect(low.status, 'Try Again');
    expect(low.isPassed, isFalse);
  });

  testWidgets('QuizScreen navigates to QuizResultScreen with marks and restart',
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

    // Open Games Quiz from HomeScreen
    final quizCard = find.text('Games Quiz');
    await tester.scrollUntilVisible(
      quizCard,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(quizCard);
    await tester.pumpAndSettle();
    await tester.tap(quizCard);
    await tester.pumpAndSettle();

    expect(find.byType(QuizScreen), findsOneWidget);
    expect(find.text('Question 1 of 10'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);

    // Answer Q1 wrong, Q2-Q10 correct -> 9/10, 90/100 Marks
    for (var i = 0; i < QuizData.questions.length; i++) {
      final q = QuizData.questions[i];
      final pickIndex = i == 0 ? (q.correctIndex + 1) % 4 : q.correctIndex;
      final option = find.text(q.options[pickIndex]);
      await tester.ensureVisible(option);
      await tester.pumpAndSettle();
      await tester.tap(option);
      await tester.pumpAndSettle();

      if (i == 0) {
        expect(find.text('Not quite — learn more:'), findsOneWidget);
      } else {
        expect(find.text('Correct!'), findsOneWidget);
      }
      final isLast = i + 1 == QuizData.questions.length;
      final buttonText = isLast ? 'See Results' : 'Next Question';
      final nextButton = find.widgetWithText(FilledButton, buttonText);
      await tester.scrollUntilVisible(
        nextButton,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(nextButton);
      await tester.pumpAndSettle();
      await tester.tap(nextButton);
      await tester.pumpAndSettle();
    }

    expect(find.byType(QuizResultScreen), findsOneWidget);
    expect(find.text('Outstanding Knowledge!'), findsOneWidget);
    expect(find.text('90 / 100 Marks (90%)'), findsOneWidget);
    expect(find.text('Correct Answers'), findsOneWidget);
    expect(find.text('9 / 10'), findsOneWidget);
    expect(find.text('Total Marks'), findsOneWidget);
    expect(find.text('90 / 100'), findsOneWidget);

    // Restart quiz
    final restartButton = find.widgetWithText(FilledButton, 'Restart Quiz');
    await tester.scrollUntilVisible(
      restartButton,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(restartButton);
    await tester.pumpAndSettle();
    await tester.tap(restartButton);
    await tester.pumpAndSettle();
    expect(find.byType(QuizScreen), findsOneWidget);
    expect(find.text('Question 1 of 10'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);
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

    // Bottom navigation switches all 5 tabs: Home, Games, Favourites, Quiz, Profile
    final navBar = find.byType(NavigationBar);
    expect(navBar, findsOneWidget);
    for (final label in ['Home', 'Games', 'Favourites', 'Quiz', 'Profile']) {
      expect(
        find.descendant(of: navBar, matching: find.text(label)),
        findsOneWidget,
      );
    }

    await tester.tap(find.descendant(of: navBar, matching: find.text('Favourites')));
    await tester.pumpAndSettle();
    expect(find.text('Favourite Games'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Quiz')));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 10'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();
    expect(find.text('Heritage Player'), findsOneWidget);
    expect(find.text('Quiz Performance'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Appearance'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Appearance'), findsOneWidget);

    await tester.ensureVisible(find.text('Dark'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(prefs.getString('scorely_theme_mode'), 'dark');
  });

  testWidgets('ProfileScreen edits user info, shows favourites and quiz performance',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      AppConstants.favouriteGamesKey: ['pallanguzhi'],
      AppConstants.quizAttemptsKey: 2,
      AppConstants.quizBestMarksKey: 90,
      AppConstants.quizLastMarksKey: 80,
      AppConstants.quizTotalMarksKey: 100,
      AppConstants.quizBestPercentKey: 90.0,
    });
    final prefs = await SharedPreferences.getInstance();
    final preferencesService = PreferencesService(prefs);

    await tester.pumpWidget(
      ScorelyApp(
        preferencesService: preferencesService,
        showSplash: false,
      ),
    );

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    // User info & persisted quiz performance
    expect(find.text('Heritage Player'), findsOneWidget);
    expect(find.text('Tradition Scholar'), findsOneWidget);
    expect(find.text('90% best'), findsOneWidget);
    expect(find.text('90 / 100'), findsOneWidget);
    expect(find.text('80 / 100'), findsOneWidget);

    // Edit profile info and verify persistence
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Anu');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(find.text('Anu'), findsOneWidget);
    expect(prefs.getString(AppConstants.userNameKey), 'Anu');

    // Favourite games section displays persisted game
    await tester.scrollUntilVisible(
      find.text('Favourite Games (1)'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Favourite Games (1)'), findsOneWidget);
    expect(find.text('Pallanguzhi'), findsOneWidget);
  });

  testWidgets('AnalyticsScreen renders live charts and connects back to tabs',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      AppConstants.favouriteGamesKey: ['pallanguzhi', 'kabaddi'],
      AppConstants.quizAttemptsKey: 1,
      AppConstants.quizBestMarksKey: 80,
      AppConstants.quizLastMarksKey: 80,
      AppConstants.quizTotalMarksKey: 100,
      AppConstants.quizBestPercentKey: 80.0,
    });
    final prefs = await SharedPreferences.getInstance();
    final preferencesService = PreferencesService(prefs);

    await tester.pumpWidget(
      ScorelyApp(
        preferencesService: preferencesService,
        showSplash: false,
      ),
    );

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Profile')));
    await tester.pumpAndSettle();

    final analyticsTile = find.text('Analytics');
    await tester.scrollUntilVisible(
      analyticsTile,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(analyticsTile);
    await tester.pumpAndSettle();
    await tester.tap(analyticsTile);
    await tester.pumpAndSettle();

    expect(find.byType(AnalyticsScreen), findsOneWidget);
    expect(find.text('Indoor vs Outdoor Games'), findsOneWidget);
    expect(find.text('Games by Category'), findsOneWidget);
    expect(find.text('Indoor (3)'), findsOneWidget);
    expect(find.text('Outdoor (7)'), findsOneWidget);
    expect(find.text('80%'), findsOneWidget);

    // Quick action jumps back to Games tab cleanly
    final browseChip = find.widgetWithText(ActionChip, 'Browse Games');
    await tester.scrollUntilVisible(
      browseChip,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(browseChip);
    await tester.pumpAndSettle();
    await tester.tap(browseChip);
    await tester.pumpAndSettle();
    expect(find.text('Traditional Games'), findsOneWidget);
  });
}
