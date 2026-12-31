import 'package:material_ui/material_ui.dart';

import '../core/theme/app_icons.dart';
import '../core/utils/game_search.dart';
import '../models/game_item.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/game_card.dart';
import 'favourites_screen.dart';
import 'game_details_screen.dart';
import 'game_search_screen.dart';

/// Displays SCORELY's catalog of 10 traditional Indian games with rich cards.
class GamesScreen extends StatefulWidget {
  const GamesScreen({super.key});

  @override
  State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedEnvironment = GameSearch.envAll;
  String _selectedCategory = 'All';
  bool _isGridView = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<GameItem> get _filteredGames => GameSearch.findGames(
        _searchQuery,
        category: _selectedCategory,
        environment: _selectedEnvironment,
      );

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedEnvironment = GameSearch.envAll;
      _selectedCategory = 'All';
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final games = _filteredGames;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Traditional Games'),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                '${games.length}',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Favourite games',
            icon: const Icon(AppIcons.heartOutline),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const FavouritesScreen(),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Search games by name',
            icon: const Icon(AppIcons.search),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const GameSearchScreen(),
              ),
            ),
          ),
          IconButton(
            tooltip: _isGridView ? 'Switch to card list' : 'Switch to grid view',
            icon: Icon(_isGridView ? AppIcons.listView : AppIcons.gridView),
            onPressed: () => setState(() => _isGridView = !_isGridView),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Search all 10 games...',
                prefixIcon: Icon(AppIcons.search, color: colorScheme.primary),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear game search',
                        icon: const Icon(AppIcons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      ),
              ),
            ),
          ),
          CategoryFilterBar(
            selectedEnvironment: _selectedEnvironment,
            selectedCategory: _selectedCategory,
            onEnvironmentChanged: (env) =>
                setState(() => _selectedEnvironment = env),
            onCategoryChanged: (category) =>
                setState(() => _selectedCategory = category),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: games.isEmpty
                ? EmptyStateView(
                    icon: AppIcons.search,
                    title: 'No games found',
                    message:
                        'Try a different keyword or reset the category filter.',
                    action: OutlinedButton(
                      onPressed: _resetFilters,
                      child: const Text('Reset Filters'),
                    ),
                  )
                : _isGridView
                    ? GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.66,
                        ),
                        itemCount: games.length,
                        itemBuilder: (context, index) {
                          final game = games[index];
                          return GameCard(
                            game: game,
                            index: index + 1,
                            compact: true,
                            onExplore: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => GameDetailsScreen(game: game),
                              ),
                            ),
                          );
                        },
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        itemCount: games.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 14),
                        itemBuilder: (context, index) {
                          final game = games[index];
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
          ),
        ],
      ),
    );
  }
}
