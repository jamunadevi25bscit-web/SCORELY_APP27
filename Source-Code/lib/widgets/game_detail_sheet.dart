import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../models/game_item.dart';
import '../screens/scores_screen.dart';
import 'game_artwork.dart';

/// Shared bottom sheet displaying a traditional Indian game preview.
void showGameDetailSheet(BuildContext context, GameItem game) {
  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;

  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: colorScheme.surface,
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  children: [
                    GameArtwork(game: game, height: 180),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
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
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                game.name,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${game.region} · ${game.tagline}',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 12),
              Text(game.description, style: textTheme.bodyMedium),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: Icon(AppIcons.players,
                        size: 16, color: colorScheme.primary),
                    label: Text(game.players),
                  ),
                  Chip(
                    avatar: Icon(AppIcons.time,
                        size: 16, color: colorScheme.primary),
                    label: Text(game.duration),
                  ),
                  Chip(
                    avatar: Icon(AppIcons.star,
                        size: 16, color: colorScheme.primary),
                    label: Text(game.difficulty),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ScoresScreen(initialGameId: game.id),
                      ),
                    );
                  },
                  icon: const Icon(AppIcons.scoresSelected),
                  label: Text('Track ${game.name} Scores'),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
