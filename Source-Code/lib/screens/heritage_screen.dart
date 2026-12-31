import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/heritage_data.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import 'game_details_screen.dart';
import 'tamil_nadu_games_screen.dart';

/// Showcases the history, regional legacy, and cultural importance of
/// traditional Indian games.
class HeritageScreen extends StatelessWidget {
  const HeritageScreen({super.key});

  GameItem? _findGame(String id) {
    for (final game in SeedGames.all) {
      if (game.id == id) return game;
    }
    return null;
  }

  void _openGame(BuildContext context, GameItem game) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GameDetailsScreen(game: game),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cultural Heritage'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Hero Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.brown, AppColors.orange],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: AppColors.brown.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.creamCard.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        AppIcons.heritage,
                        size: 26,
                        color: AppColors.creamCard,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '4,000+ Years of Living Play',
                        style: textTheme.titleLarge?.copyWith(
                          color: AppColors.creamCard,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Traditional Indian games are far more than pastimes — they are living expressions of history, mathematics, teamwork, festival joy, and sustainable craft.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.cream.withValues(alpha: 0.94),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.creamCard.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    AppConstants.appTagline,
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.creamCard,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Section 1: Historical Timeline
          Row(
            children: [
              Icon(AppIcons.history, size: 22, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                'Historical Journey',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...List.generate(HeritageData.timeline.length, (index) {
            final era = HeritageData.timeline[index];
            final isLast = index == HeritageData.timeline.length - 1;
            return _TimelineEraTile(
              era: era,
              isLast: isLast,
              gameLookup: _findGame,
              onOpenGame: (game) => _openGame(context, game),
            );
          }),
          const SizedBox(height: 14),

          // Section 2: Cultural Importance Pillars
          Row(
            children: [
              Icon(AppIcons.spark, size: 22, color: colorScheme.secondary),
              const SizedBox(width: 8),
              Text(
                'Why They Matter',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.92,
            ),
            itemCount: HeritageData.pillars.length,
            itemBuilder: (context, index) {
              return _PillarCard(pillar: HeritageData.pillars[index]);
            },
          ),
          const SizedBox(height: 22),

          // Section 3: Regional Legacy
          Row(
            children: [
              Icon(AppIcons.origin, size: 22, color: colorScheme.tertiary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Regional Legacy',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const TamilNaduGamesScreen(),
                  ),
                ),
                icon: const Icon(AppIcons.arrowForward, size: 16),
                label: const Text('Tamil Nadu'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...HeritageData.regions.map((region) {
            final games = region.gameIds
                .map(_findGame)
                .whereType<GameItem>()
                .toList(growable: false);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            AppIcons.location,
                            size: 18,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            region.region,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        region.traditionNote,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: games.map((game) {
                          return ActionChip(
                            label: Text(game.name),
                            avatar: Icon(
                              game.icon,
                              size: 15,
                              color: game.accentColor,
                            ),
                            onPressed: () => _openGame(context, game),
                          );
                        }).toList(growable: false),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 10),

          // Preservation Mission Callout
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: colorScheme.secondary.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Icon(
                      AppIcons.eco,
                      size: 22,
                      color: colorScheme.secondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Preserve the Tradition',
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  HeritageData.preservationMessage,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSecondaryContainer,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineEraTile extends StatelessWidget {
  const _TimelineEraTile({
    required this.era,
    required this.isLast,
    required this.gameLookup,
    required this.onOpenGame,
  });

  final HeritageEra era;
  final bool isLast;
  final GameItem? Function(String id) gameLookup;
  final ValueChanged<GameItem> onOpenGame;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final linkedGames = era.featuredGameIds
        .map(gameLookup)
        .whereType<GameItem>()
        .toList(growable: false);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: .stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  margin: const EdgeInsets.only(top: 14),
                  decoration: BoxDecoration(
                    color: era.color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.creamCard,
                      width: 2,
                    ),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2.5,
                      color: colorScheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: era.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          era.period,
                          style: textTheme.labelSmall?.copyWith(
                            color: era.color,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        era.title,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        era.summary,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                      if (linkedGames.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: linkedGames.map((game) {
                            return InkWell(
                              onTap: () => onOpenGame(game),
                              borderRadius: BorderRadius.circular(99),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.surfaceContainer,
                                  borderRadius: BorderRadius.circular(99),
                                ),
                                child: Text(
                                  game.name,
                                  style: textTheme.labelSmall?.copyWith(
                                    color: colorScheme.tertiary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            );
                          }).toList(growable: false),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({required this.pillar});

  final HeritagePillar pillar;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: pillar.color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(pillar.icon, size: 22, color: pillar.color),
            ),
            const SizedBox(height: 10),
            Text(
              pillar.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: Text(
                pillar.description,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
