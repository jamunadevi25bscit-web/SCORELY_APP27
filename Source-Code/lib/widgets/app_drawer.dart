import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../screens/facts_screen.dart';
import '../screens/favourites_screen.dart';
import '../screens/game_search_screen.dart';
import '../screens/heritage_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/rules_screen.dart';
import '../screens/score_calculator_screen.dart';
import '../screens/tamil_nadu_games_screen.dart';
import 'scorely_logo.dart';

/// Slide-out navigation menu synchronized with the bottom NavigationBar.
class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.selectedIndex,
    required this.onSelectTab,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    void navigateToTab(int index) {
      Navigator.of(context).pop();
      onSelectTab(index);
    }

    return Drawer(
      backgroundColor: colorScheme.surface,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const ScorelyLogo(size: 56),
                const SizedBox(height: 14),
                Text(
                  AppConstants.appName,
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.creamCard,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppConstants.appTagline,
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.cream.withValues(alpha: 0.92),
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                _DrawerNavTile(
                  icon: AppIcons.homeSelected,
                  label: 'Home',
                  selected: selectedIndex == 0,
                  onTap: () => navigateToTab(0),
                ),
                _DrawerNavTile(
                  icon: AppIcons.gamesSelected,
                  label: 'Explore Games',
                  selected: selectedIndex == 1,
                  onTap: () => navigateToTab(1),
                ),
                _DrawerNavTile(
                  icon: AppIcons.search,
                  label: 'Search Games',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const GameSearchScreen(),
                      ),
                    );
                  },
                ),
                _DrawerNavTile(
                  icon: AppIcons.heart,
                  label: 'Favourite Games',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const FavouritesScreen(),
                      ),
                    );
                  },
                ),
                _DrawerNavTile(
                  icon: AppIcons.rules,
                  label: 'Rules & Regulations',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const RulesScreen(),
                      ),
                    );
                  },
                ),
                _DrawerNavTile(
                  icon: AppIcons.scoresSelected,
                  label: 'Scores',
                  selected: selectedIndex == 2,
                  onTap: () => navigateToTab(2),
                ),
                _DrawerNavTile(
                  icon: AppIcons.calculate,
                  label: 'Score Calculator',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ScoreCalculatorScreen(),
                      ),
                    );
                  },
                ),
                _DrawerNavTile(
                  icon: AppIcons.heritage,
                  label: 'Cultural Heritage',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const HeritageScreen(),
                      ),
                    );
                  },
                ),
                _DrawerNavTile(
                  icon: AppIcons.location,
                  label: 'Tamil Nadu Games',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const TamilNaduGamesScreen(),
                      ),
                    );
                  },
                ),
                _DrawerNavTile(
                  icon: AppIcons.lightbulb,
                  label: 'Interesting Facts',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const FactsScreen(),
                      ),
                    );
                  },
                ),
                _DrawerNavTile(
                  icon: AppIcons.quiz,
                  label: 'Games Quiz',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const QuizScreen(),
                      ),
                    );
                  },
                ),
                _DrawerNavTile(
                  icon: AppIcons.analyticsSelected,
                  label: 'Analytics',
                  selected: selectedIndex == 3,
                  onTap: () => navigateToTab(3),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Divider(),
                ),
                _DrawerNavTile(
                  icon: AppIcons.settingsSelected,
                  label: 'Settings',
                  selected: selectedIndex == 4,
                  onTap: () => navigateToTab(4),
                ),
                _DrawerNavTile(
                  icon: AppIcons.info,
                  label: 'About ${AppConstants.appName}',
                  selected: false,
                  onTap: () {
                    Navigator.of(context).pop();
                    showAboutDialog(
                      context: context,
                      applicationName: AppConstants.appName,
                      applicationVersion: AppConstants.appVersion,
                      applicationIcon: const ScorelyLogo(size: 48),
                      children: const [
                        Text(
                          '${AppConstants.appTagline}\n\nCelebrate, explore, and keep score for traditional Indian games.',
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Version ${AppConstants.appVersion} · Offline Ready',
              style: textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerNavTile extends StatelessWidget {
  const _DrawerNavTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: ListTile(
        dense: true,
        leading: Icon(
          icon,
          color:
              selected ? colorScheme.onPrimaryContainer : colorScheme.tertiary,
        ),
        title: Text(
          label,
          style: TextStyle(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurface,
          ),
        ),
        selected: selected,
        selectedTileColor: colorScheme.primaryContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        onTap: onTap,
      ),
    );
  }
}
