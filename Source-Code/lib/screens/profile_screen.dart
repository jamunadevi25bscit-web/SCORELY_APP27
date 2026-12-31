import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import '../providers/app_state_provider.dart';
import '../services/preferences_service.dart';
import '../widgets/game_artwork.dart';
import '../widgets/scorely_logo.dart';
import 'analytics_screen.dart';
import 'facts_screen.dart';
import 'game_details_screen.dart';
import 'heritage_screen.dart';
import 'rules_screen.dart';
import 'score_calculator_screen.dart';
import 'scores_screen.dart';
import 'settings_screen.dart';
import 'tamil_nadu_games_screen.dart';

/// User profile screen displaying editable user information,
/// saved favourite games, quiz performance, appearance, and quick tools.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  Future<void> _editProfile(BuildContext context) async {
    final appState = context.read<AppStateProvider>();
    final updated = await showDialog<UserProfileData>(
      context: context,
      builder: (_) => _EditProfileDialog(initial: appState.userProfile),
    );

    if (updated != null && context.mounted) {
      await appState.updateUserProfile(
        name: updated.name,
        location: updated.location,
        bio: updated.bio,
      );
    }
  }

  String _quizRank(double bestPercent, int attempts) {
    if (attempts == 0) return 'New Challenger';
    if (bestPercent == 100) return 'Heritage Master';
    if (bestPercent >= 80) return 'Tradition Scholar';
    if (bestPercent >= 60) return 'Rising Explorer';
    return 'Curious Learner';
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final profile = appState.userProfile;
    final quiz = appState.quizStats;
    final favGames = SeedGames.all
        .where((g) => appState.isFavourite(g.id))
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Edit profile',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => _editProfile(context),
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(AppIcons.settings),
            onPressed: () => _push(context, const SettingsScreen()),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // 1. User Information Card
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
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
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
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            profile.name,
                            style: textTheme.titleLarge?.copyWith(
                              color: AppColors.creamCard,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(
                                AppIcons.location,
                                size: 14,
                                color: AppColors.cream.withValues(alpha: 0.9),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  profile.location,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.bodySmall?.copyWith(
                                    color:
                                        AppColors.cream.withValues(alpha: 0.92),
                                  ),
                                ),
                              ),
                            ],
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
                              _quizRank(quiz.bestPercent, quiz.attempts),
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
                const SizedBox(height: 12),
                Text(
                  profile.bio,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.cream.withValues(alpha: 0.94),
                    height: 1.4,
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
                  value: '${favGames.length}',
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
                  value: '${quiz.attempts}',
                  label: 'Quizzes',
                  color: colorScheme.tertiary,
                  onTap: () => appState.setSelectedIndex(3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 2. Quiz Performance Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          AppIcons.trophy,
                          size: 20,
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Quiz Performance',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          quiz.attempts == 0
                              ? 'Not started'
                              : '${quiz.bestPercent.round()}% best',
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _QuizMetricBox(
                          label: 'Best Marks',
                          value: '${quiz.bestMarks} / ${quiz.totalMarks}',
                          color: colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _QuizMetricBox(
                          label: 'Last Score',
                          value: quiz.attempts == 0
                              ? '—'
                              : '${quiz.lastMarks} / ${quiz.totalMarks}',
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _QuizMetricBox(
                          label: 'Attempts',
                          value: '${quiz.attempts}',
                          color: colorScheme.tertiary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: quiz.bestPercent / 100.0,
                      minHeight: 8,
                      backgroundColor: colorScheme.surfaceContainerHigh,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(colorScheme.secondary),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => appState.setSelectedIndex(3),
                      icon: const Icon(AppIcons.quiz, size: 18),
                      label: Text(
                        quiz.attempts == 0 ? 'Take First Quiz' : 'Retake Quiz',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // 3. Favourite Games Section
          Row(
            children: [
              Icon(AppIcons.heart, size: 20, color: colorScheme.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Favourite Games (${favGames.length})',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => appState.setSelectedIndex(2),
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (favGames.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      AppIcons.heartOutline,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'No favourite games saved yet. Tap the heart on any game card to pin it here.',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SizedBox(
              height: 156,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: favGames.length,
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final game = favGames[index];
                  return _FavouriteMiniCard(
                    game: game,
                    onTap: () => _push(context, GameDetailsScreen(game: game)),
                  );
                },
              ),
            ),
          const SizedBox(height: 18),

          // Appearance Selector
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

class _QuizMetricBox extends StatelessWidget {
  const _QuizMetricBox({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: textTheme.labelLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _FavouriteMiniCard extends StatelessWidget {
  const _FavouriteMiniCard({
    required this.game,
    required this.onTap,
  });

  final GameItem game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 148,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              GameArtwork(game: game, height: 88),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      game.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${game.category} · ${game.environment.label}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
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

class _EditProfileDialog extends StatefulWidget {
  const _EditProfileDialog({required this.initial});

  final UserProfileData initial;

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _locationController;
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initial.name);
    _locationController = TextEditingController(text: widget.initial.location);
    _bioController = TextEditingController(text: widget.initial.bio);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: .min,
          children: [
            TextField(
              controller: _nameController,
              maxLength: 28,
              decoration: const InputDecoration(
                labelText: 'Display Name',
                prefixIcon: Icon(AppIcons.profile),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _locationController,
              maxLength: 32,
              decoration: const InputDecoration(
                labelText: 'Location / Region',
                prefixIcon: Icon(AppIcons.location),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _bioController,
              maxLines: 2,
              maxLength: 90,
              decoration: const InputDecoration(
                labelText: 'Bio',
                prefixIcon: Icon(AppIcons.info),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.of(context).pop(
              UserProfileData(
                name: _nameController.text,
                location: _locationController.text,
                bio: _bioController.text,
              ),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
