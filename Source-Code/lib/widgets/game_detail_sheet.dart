import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../models/game_item.dart';
import '../providers/app_state_provider.dart';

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
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: game.accentColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      game.icon,
                      size: 28,
                      color: AppColors.creamCard,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          game.name,
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${game.region} · ${game.category}',
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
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
                    context.read<AppStateProvider>().setSelectedIndex(2);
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
