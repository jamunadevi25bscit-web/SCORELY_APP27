import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../models/game_item.dart';
import '../providers/app_state_provider.dart';
import '../widgets/game_artwork.dart';
import 'how_to_play_screen.dart';
import 'rules_screen.dart';
import 'scores_screen.dart';

/// Full-page detail view showcasing a traditional Indian game's introduction,
/// origin, history, number of players, and required materials.
class GameDetailsScreen extends StatelessWidget {
  const GameDetailsScreen({
    super.key,
    required this.game,
  });

  final GameItem game;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final appState = context.watch<AppStateProvider>();
    final isFav = appState.isFavourite(game.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            stretch: true,
            backgroundColor: game.accentColor,
            foregroundColor: AppColors.creamCard,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: AppColors.brownDark.withValues(alpha: 0.55),
                child: IconButton(
                  tooltip: 'Back',
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: AppColors.creamCard,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: CircleAvatar(
                  backgroundColor: AppColors.brownDark.withValues(alpha: 0.55),
                  child: IconButton(
                    tooltip: isFav
                        ? 'Remove from favourites'
                        : 'Add to favourites',
                    icon: Icon(
                      isFav ? AppIcons.heart : AppIcons.heartOutline,
                      color: isFav ? AppColors.orangeBright : AppColors.creamCard,
                    ),
                    onPressed: () => appState.toggleFavourite(game.id),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  GameArtwork(game: game),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.brownDark.withValues(alpha: 0.35),
                          Colors.transparent,
                          AppColors.brownDark.withValues(alpha: 0.65),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisSize: .min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: game.accentColor.withValues(alpha: 0.94),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            game.category,
                            style: textTheme.labelSmall?.copyWith(
                              color: AppColors.creamCard,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          game.name,
                          style: textTheme.headlineMedium?.copyWith(
                            color: AppColors.creamCard,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          game.tagline,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.cream.withValues(alpha: 0.92),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
            sliver: SliverList.list(
              children: [
                // Quick-glance metadata strip
                Row(
                  children: [
                    Expanded(
                      child: _QuickStatTile(
                        icon: AppIcons.players,
                        label: 'Players',
                        value: game.players,
                        tint: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _QuickStatTile(
                        icon: AppIcons.time,
                        label: 'Duration',
                        value: game.duration,
                        tint: colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _QuickStatTile(
                        icon: AppIcons.star,
                        label: 'Level',
                        value: game.difficulty,
                        tint: colorScheme.tertiary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Introduction
                _DetailSectionCard(
                  icon: AppIcons.intro,
                  iconColor: colorScheme.primary,
                  title: 'Introduction',
                  child: Text(
                    game.description,
                    style: textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 14),

                // Origin
                _DetailSectionCard(
                  icon: AppIcons.origin,
                  iconColor: colorScheme.secondary,
                  title: 'Origin',
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        game.origin,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            AppIcons.location,
                            size: 16,
                            color: colorScheme.tertiary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Region: ${game.region}',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // History
                _DetailSectionCard(
                  icon: AppIcons.history,
                  iconColor: colorScheme.tertiary,
                  title: 'History',
                  child: Text(
                    game.history,
                    style: textTheme.bodyMedium?.copyWith(height: 1.55),
                  ),
                ),
                const SizedBox(height: 14),

                // Number of Players
                _DetailSectionCard(
                  icon: AppIcons.players,
                  iconColor: colorScheme.primary,
                  title: 'Number of Players',
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          game.players,
                          style: textTheme.titleMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Recommended play time: ${game.duration}',
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Required Materials
                _DetailSectionCard(
                  icon: AppIcons.materials,
                  iconColor: colorScheme.secondary,
                  title: 'Required Materials',
                  child: Column(
                    children: game.materials.map((material) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          crossAxisAlignment: .start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Icon(
                                AppIcons.check,
                                size: 18,
                                color: colorScheme.secondary,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                material,
                                style: textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(growable: false),
                  ),
                ),
                const SizedBox(height: 20),

                // Action Buttons
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => HowToPlayScreen(game: game),
                        ),
                      );
                    },
                    icon: const Icon(AppIcons.howToPlay),
                    label: const Text('How to Play'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => RulesScreen(initialGame: game),
                        ),
                      );
                    },
                    icon: const Icon(AppIcons.rules),
                    label: const Text('Rules & Regulations'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ScoresScreen(initialGameId: game.id),
                        ),
                      );
                    },
                    icon: const Icon(AppIcons.scoresSelected),
                    label: Text('${game.name} Scoring Guide'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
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

class _QuickStatTile extends StatelessWidget {
  const _QuickStatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.tint,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, size: 20, color: tint),
            const SizedBox(height: 6),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 2),
            Text(label, style: textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _DetailSectionCard extends StatelessWidget {
  const _DetailSectionCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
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
                    color: iconColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 20, color: iconColor),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
