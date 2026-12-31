import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../models/game_item.dart';
import '../providers/app_state_provider.dart';
import 'game_artwork.dart';

/// Attractive reusable game card displaying artwork, name, description,
/// metadata, favourite heart toggle, and an Explore button.
class GameCard extends StatelessWidget {
  const GameCard({
    super.key,
    required this.game,
    required this.onExplore,
    this.index,
    this.compact = false,
  });

  final GameItem game;
  final VoidCallback onExplore;
  final int? index;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final appState = context.watch<AppStateProvider>();
    final isFav = appState.isFavourite(game.id);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.brownDark.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        child: InkWell(
        onTap: onExplore,
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: compact ? .max : .min,
          children: [
            // Image Banner with Category, Environment & Favourite Button
            Stack(
              children: [
                GameArtwork(
                  game: game,
                  height: compact ? 112 : 168,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.brownDark.withValues(alpha: 0.24),
                          Colors.transparent,
                          AppColors.brownDark.withValues(alpha: 0.16),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Row(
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
                      if (!compact) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.creamCard.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Row(
                            mainAxisSize: .min,
                            children: [
                              Icon(
                                game.environment == PlayEnvironment.indoor
                                    ? AppIcons.indoor
                                    : AppIcons.outdoor,
                                size: 12,
                                color: AppColors.brownDark,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                game.environment.label,
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.brownDark,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: Tooltip(
                    message: isFav
                        ? 'Remove ${game.name} from favourites'
                        : 'Add ${game.name} to favourites',
                    child: Material(
                      color: AppColors.creamCard.withValues(alpha: 0.92),
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => appState.toggleFavourite(game.id),
                        child: Padding(
                          padding: const EdgeInsets.all(7),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 220),
                            transitionBuilder: (child, animation) =>
                                ScaleTransition(
                              scale: CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOutBack,
                              ),
                              child: child,
                            ),
                            child: Icon(
                              isFav ? AppIcons.heart : AppIcons.heartOutline,
                              key: ValueKey<bool>(isFav),
                              size: 18,
                              color: isFav
                                  ? AppColors.orange
                                  : AppColors.brownDark,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (index != null)
                  Positioned(
                    bottom: 8,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.creamCard.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        index!.toString().padLeft(2, '0'),
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.brownDark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            // Body Content
            if (compact)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        game.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Expanded(
                        child: Text(
                          game.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: onExplore,
                          icon: const Icon(AppIcons.arrowForward, size: 16),
                          label: const Text('Explore'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            visualDensity: VisualDensity.compact,
                            textStyle: textTheme.labelMedium,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            game.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          AppIcons.location,
                          size: 14,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          game.region,
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.tertiary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      game.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          AppIcons.players,
                          size: 15,
                          color: colorScheme.secondary,
                        ),
                        const SizedBox(width: 4),
                        Text(game.players, style: textTheme.labelSmall),
                        const SizedBox(width: 12),
                        Icon(
                          AppIcons.time,
                          size: 15,
                          color: colorScheme.secondary,
                        ),
                        const SizedBox(width: 4),
                        Text(game.duration, style: textTheme.labelSmall),
                        const Spacer(),
                        FilledButton.icon(
                          onPressed: onExplore,
                          icon: const Icon(AppIcons.explore, size: 16),
                          label: const Text('Explore'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      ],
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
