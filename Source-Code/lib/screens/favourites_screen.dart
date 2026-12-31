import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_icons.dart';
import '../data/seed_games.dart';
import '../providers/app_state_provider.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/game_card.dart';
import 'game_details_screen.dart';

/// Displays all games saved to the user's favourites via local storage.
class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final favGames = SeedGames.all
        .where((game) => appState.isFavourite(game.id))
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Favourite Games'),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                '${favGames.length}',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
      body: favGames.isEmpty
          ? EmptyStateView(
              icon: AppIcons.heartOutline,
              title: 'No favourites yet',
              message:
                  'Tap the heart icon on any traditional game card to save it here for quick access.',
              action: FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  appState.setSelectedIndex(1);
                },
                icon: const Icon(AppIcons.explore),
                label: const Text('Browse Games'),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              itemCount: favGames.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final game = favGames[index];
                return GameCard(
                  game: game,
                  index: index + 1,
                  onExplore: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => GameDetailsScreen(game: game),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
