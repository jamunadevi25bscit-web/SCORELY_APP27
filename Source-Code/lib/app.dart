import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_icons.dart';
import 'core/theme/app_theme.dart';
import 'providers/app_state_provider.dart';
import 'screens/favourites_screen.dart';
import 'screens/games_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/splash_screen.dart';
import 'services/preferences_service.dart';
import 'widgets/fade_indexed_stack.dart';

class ScorelyApp extends StatelessWidget {
  const ScorelyApp({
    super.key,
    this.preferencesService,
    this.showSplash = true,
  });

  final PreferencesService? preferencesService;
  final bool showSplash;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppStateProvider(preferencesService: preferencesService),
      child: Consumer<AppStateProvider>(
        builder: (context, appState, _) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: appState.themeMode,
            home: showSplash
                ? const SplashScreen(nextScreen: AppShell())
                : const AppShell(),
          );
        },
      ),
    );
  }
}

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static const List<Widget> _screens = [
    HomeScreen(),
    GamesScreen(),
    FavouritesScreen(),
    QuizScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();

    return Scaffold(
      body: FadeIndexedStack(
        index: appState.selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: appState.selectedIndex,
        onDestinationSelected: appState.setSelectedIndex,
        destinations: const [
          NavigationDestination(
            icon: Icon(AppIcons.home),
            selectedIcon: Icon(AppIcons.homeSelected),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.games),
            selectedIcon: Icon(AppIcons.gamesSelected),
            label: 'Games',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.heartOutline),
            selectedIcon: Icon(AppIcons.heart),
            label: 'Favourites',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.quiz),
            selectedIcon: Icon(AppIcons.quiz),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(AppIcons.profile),
            selectedIcon: Icon(AppIcons.profileSelected),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
