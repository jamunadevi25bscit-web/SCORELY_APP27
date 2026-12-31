import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/quiz_data.dart';
import '../data/seed_games.dart';
import '../providers/app_state_provider.dart';
import '../widgets/scorely_logo.dart';
import 'analytics_screen.dart';
import 'facts_screen.dart';
import 'heritage_screen.dart';
import 'rules_screen.dart';
import 'score_calculator_screen.dart';
import 'scores_screen.dart';
import 'settings_screen.dart';
import 'tamil_nadu_games_screen.dart';

/// User profile & hub screen showing player stats, appearance mode,
/// and quick access to SCORELY's heritage guides and tools.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final favCount = appState.favouriteGameIds.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(AppIcons.settings),
            onPressed: () => _push(context, const SettingsScreen()),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // Player Header Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.brown, AppColors.orange],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.creamCard.withValues(alpha: 0.25),
                  ),
                  child: ClipOval(
                    child: ScorelyLogo(
                      size: 64,
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Heritage Player',
                        style: textTheme.titleLarge?.copyWith(
                          color: AppColors.creamCard,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        AppConstants.appTagline,
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.cream.withValues(alpha: 0.92),
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.creamCard.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          'Offline Explorer',
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.creamCard,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Quick Stats Strip
          Row(
            children: [
              Expanded(
                child: _ProfileStatTile(
                  value: '$favCount',
                  label: 'Favourites',
                  color: colorScheme.primary,
                  onTap: () => appState.setSelectedIndex(2),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ProfileStatTile(
                  value: '${SeedGames.all.length}',
                  label: 'Games',
                  color: colorScheme.secondary,
                  onTap: () => appState.setSelectedIndex(1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ProfileStatTile(
                  value: '${QuizData.questions.length}',
                  label: 'Quiz Qs',
                  color: colorScheme.tertiary,
                  onTap: () => appState.setSelectedIndex(3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Quick Appearance Selector
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Appearance',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          icon: Icon(AppIcons.themeSystem, size: 16),
                          label: Text('System'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          icon: Icon(AppIcons.themeLight, size: 16),
                          label: Text('Light'),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          icon: Icon(AppIcons.themeDark, size: 16),
                          label: Text('Dark'),
                        ),
                      ],
                      selected: {appState.themeMode},
                      onSelectionChanged: (selection) =>
                          appState.setThemeMode(selection.first),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Guides & Tools Shortcuts
          Text(
            'Explore & Tools',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                _ProfileLinkTile(
                  icon: AppIcons.scoresSelected,
                  title: 'Scoring Guide',
                  subtitle: 'Methods, calculations & winning rules',
                  onTap: () => _push(context, const ScoresScreen()),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.calculate,
                  title: 'Score Calculator',
                  subtitle: 'Track live points for 8 games',
                  onTap: () => _push(context, const ScoreCalculatorScreen()),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.rules,
                  title: 'Rules & Regulations',
                  subtitle: 'Fair play rulebook for all 10 games',
                  onTap: () => _push(context, const RulesScreen()),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.heritage,
                  title: 'Cultural Heritage',
                  subtitle: '4,000+ years of Indian play traditions',
                  onTap: () => _push(context, const HeritageScreen()),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.location,
                  title: 'Tamil Nadu Games',
                  subtitle: 'Spotlight on Sangam-era classics',
                  onTap: () => _push(context, const TamilNaduGamesScreen()),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.lightbulb,
                  title: 'Interesting Facts',
                  subtitle: 'Trivia, history & global roots',
                  onTap: () => _push(context, const FactsScreen()),
                ),
                const Divider(height: 1),
                _ProfileLinkTile(
                  icon: AppIcons.analyticsSelected,
                  title: 'Analytics',
                  subtitle: 'Insights overview',
                  onTap: () => _push(context, const AnalyticsScreen()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // App Info Card
          const Card(
            child: ListTile(
              leading: ScorelyLogo(size: 38),
              title: Text(AppConstants.appName),
              subtitle: Text(
                'Version ${AppConstants.appVersion} · ${AppConstants.appTagline}',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStatTile extends StatelessWidget {
  const _ProfileStatTile({
    required this.value,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String value;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Column(
            children: [
              Text(
                value,
                style: textTheme.headlineSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(label, style: textTheme.labelSmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileLinkTile extends StatelessWidget {
  const _ProfileLinkTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: colorScheme.primary),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(
        AppIcons.arrowForward,
        size: 18,
        color: colorScheme.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }
}
