import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../core/utils/game_search.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/game_artwork.dart';
import 'game_details_screen.dart';

/// Dedicated interactive search screen to find traditional Indian games by name.
class GameSearchScreen extends StatefulWidget {
  const GameSearchScreen({
    super.key,
    this.initialQuery = '',
  });

  final String initialQuery;

  @override
  State<GameSearchScreen> createState() => _GameSearchScreenState();
}

class _GameSearchScreenState extends State<GameSearchScreen> {
  late final TextEditingController _searchController;
  final List<String> _recentQueries = [];
  String _query = '';
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _searchController = TextEditingController(text: _query);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyQuery(String value) {
    _searchController.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
    setState(() => _query = value);
  }

  void _recordRecent(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;
    _recentQueries.removeWhere(
      (existing) => existing.toLowerCase() == trimmed.toLowerCase(),
    );
    _recentQueries.insert(0, trimmed);
    if (_recentQueries.length > 5) {
      _recentQueries.removeLast();
    }
  }

  void _clearAll() {
    _searchController.clear();
    setState(() {
      _query = '';
      _selectedCategory = 'All';
    });
  }

  void _openGame(GameItem game) {
    _recordRecent(_query.isEmpty ? game.name : _query);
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
    final results = GameSearch.findGames(
      _query,
      category: _selectedCategory,
    );
    final isSearching = _query.trim().isNotEmpty || _selectedCategory != 'All';

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 12),
          child: TextField(
            controller: _searchController,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: (value) => setState(() => _query = value),
            onSubmitted: (value) {
              setState(() => _recordRecent(value));
            },
            decoration: InputDecoration(
              hintText: 'Search games by name...',
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              prefixIcon: Icon(AppIcons.search, color: colorScheme.primary),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search query',
                      icon: const Icon(AppIcons.clear, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    ),
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          // Category filter chips
          SizedBox(
            height: 46,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              scrollDirection: Axis.horizontal,
              itemCount: SeedGames.categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = SeedGames.categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = category),
                );
              },
            ),
          ),

          // Live count / helper header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
            child: Row(
              children: [
                Text(
                  isSearching
                      ? '${results.length} matching ${results.length == 1 ? 'game' : 'games'}'
                      : 'All Traditional Games (${results.length})',
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                if (isSearching)
                  TextButton(
                    onPressed: _clearAll,
                    child: const Text('Clear'),
                  ),
              ],
            ),
          ),

          // Recent & popular quick search chips when input is empty
          if (_query.trim().isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  if (_recentQueries.isNotEmpty) ...[
                    Text(
                      'Recent Searches',
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.tertiary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: _recentQueries.map((term) {
                        return InputChip(
                          avatar: const Icon(Icons.history_rounded, size: 16),
                          label: Text(term),
                          onPressed: () => _applyQuery(term),
                        );
                      }).toList(growable: false),
                    ),
                    const SizedBox(height: 10),
                  ],
                  Text(
                    'Quick Find',
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: GameSearch.popularQueries.map((term) {
                      return ActionChip(
                        label: Text(term),
                        onPressed: () => _applyQuery(term),
                      );
                    }).toList(growable: false),
                  ),
                ],
              ),
            ),

          // Search results
          Expanded(
            child: results.isEmpty
                ? EmptyStateView(
                    icon: AppIcons.search,
                    title: 'No game found',
                    message:
                        'No traditional game matched "${_query.trim()}". Try another name like Kabaddi or Pallanguzhi.',
                    action: FilledButton.icon(
                      onPressed: _clearAll,
                      icon: const Icon(AppIcons.clear),
                      label: const Text('Clear Search'),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: results.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final game = results[index];
                      return _SearchResultCard(
                        game: game,
                        query: _query,
                        onTap: () => _openGame(game),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({
    required this.game,
    required this.query,
    required this.onTap,
  });

  final GameItem game;
  final String query;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 84,
                  height: 64,
                  child: GameArtwork(game: game),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    _HighlightedGameName(
                      text: game.name,
                      query: query,
                      baseStyle: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      highlightColor: colorScheme.primaryContainer,
                      highlightTextColor: colorScheme.onPrimaryContainer,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${game.region} · ${game.players}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: game.accentColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        game.category,
                        style: textTheme.labelSmall?.copyWith(
                          color: game.accentColor == AppColors.cream
                              ? AppColors.brownDark
                              : game.accentColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                AppIcons.arrowForward,
                size: 18,
                color: colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightedGameName extends StatelessWidget {
  const _HighlightedGameName({
    required this.text,
    required this.query,
    required this.baseStyle,
    required this.highlightColor,
    required this.highlightTextColor,
  });

  final String text;
  final String query;
  final TextStyle? baseStyle;
  final Color highlightColor;
  final Color highlightTextColor;

  @override
  Widget build(BuildContext context) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return Text(text, style: baseStyle);
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = trimmed.toLowerCase();
    final matchIndex = lowerText.indexOf(lowerQuery);
    if (matchIndex < 0) {
      return Text(text, style: baseStyle);
    }

    final before = text.substring(0, matchIndex);
    final match = text.substring(matchIndex, matchIndex + trimmed.length);
    final after = text.substring(matchIndex + trimmed.length);

    return RichText(
      text: TextSpan(
        style: baseStyle,
        children: [
          if (before.isNotEmpty) TextSpan(text: before),
          TextSpan(
            text: match,
            style: baseStyle?.copyWith(
              backgroundColor: highlightColor,
              color: highlightTextColor,
            ),
          ),
          if (after.isNotEmpty) TextSpan(text: after),
        ],
      ),
    );
  }
}
