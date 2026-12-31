import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/game_facts_data.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import '../widgets/empty_state_view.dart';
import 'game_details_screen.dart';

/// Displays interesting facts, trivia, and historical insights about
/// traditional Indian games with spotlight cycling, filtering, and bookmarks.
class FactsScreen extends StatefulWidget {
  const FactsScreen({super.key});

  @override
  State<FactsScreen> createState() => _FactsScreenState();
}

class _FactsScreenState extends State<FactsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _savedFactIds = <String>{};
  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _showSavedOnly = false;
  int _spotlightIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  GameItem? _findGame(String id) {
    for (final game in SeedGames.all) {
      if (game.id == id) return game;
    }
    return null;
  }

  List<GameFact> get _filteredFacts {
    final query = _searchQuery.trim().toLowerCase();
    return GameFactsData.all.where((fact) {
      if (_showSavedOnly && !_savedFactIds.contains(fact.id)) return false;
      final matchesCategory =
          _selectedCategory == 'All' || fact.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;
      return fact.headline.toLowerCase().contains(query) ||
          fact.detail.toLowerCase().contains(query) ||
          fact.gameName.toLowerCase().contains(query) ||
          fact.category.toLowerCase().contains(query) ||
          fact.eraLabel.toLowerCase().contains(query);
    }).toList(growable: false);
  }

  void _toggleSaved(String factId) {
    setState(() {
      if (!_savedFactIds.remove(factId)) {
        _savedFactIds.add(factId);
      }
    });
  }

  void _nextSpotlight() {
    setState(() {
      _spotlightIndex = (_spotlightIndex + 1) % GameFactsData.all.length;
    });
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedCategory = 'All';
      _showSavedOnly = false;
    });
  }

  void _openGame(GameItem game) {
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
    final facts = _filteredFacts;
    final spotlight = GameFactsData.all[_spotlightIndex];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Interesting Facts'),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                '${facts.length}',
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
            tooltip: _showSavedOnly ? 'Show all facts' : 'Show saved facts',
            icon: Icon(
              _showSavedOnly ? AppIcons.bookmarkFilled : AppIcons.bookmark,
              color: _showSavedOnly ? colorScheme.primary : null,
            ),
            onPressed: () => setState(() => _showSavedOnly = !_showSavedOnly),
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
                hintText: 'Search facts, games, or history...',
                prefixIcon: Icon(AppIcons.search, color: colorScheme.primary),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear facts search',
                        icon: const Icon(AppIcons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      ),
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: GameFactsData.categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = GameFactsData.categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = category),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: facts.isEmpty
                ? EmptyStateView(
                    icon: _showSavedOnly ? AppIcons.bookmark : AppIcons.lightbulb,
                    title: _showSavedOnly
                        ? 'No saved facts yet'
                        : 'No matching facts',
                    message: _showSavedOnly
                        ? 'Tap the bookmark icon on any fact card to save it here.'
                        : 'Try another keyword or reset your filters.',
                    action: OutlinedButton(
                      onPressed: _resetFilters,
                      child: const Text('Reset Filters'),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    itemCount: facts.length + 1,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _SpotlightFactCard(
                          fact: spotlight,
                          onNext: _nextSpotlight,
                        );
                      }
                      final fact = facts[index - 1];
                      final isSaved = _savedFactIds.contains(fact.id);
                      final linkedGame = _findGame(fact.gameId);
                      return _FactCard(
                        fact: fact,
                        isSaved: isSaved,
                        onToggleSave: () => _toggleSaved(fact.id),
                        onOpenGame: linkedGame == null
                            ? null
                            : () => _openGame(linkedGame),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SpotlightFactCard extends StatelessWidget {
  const _SpotlightFactCard({
    required this.fact,
    required this.onNext,
  });

  final GameFact fact;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.orange, AppColors.brown],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.orange.withValues(alpha: 0.22),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.creamCard.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    const Icon(
                      AppIcons.lightbulb,
                      size: 14,
                      color: AppColors.creamCard,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'DID YOU KNOW?',
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.creamCard,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: onNext,
                icon: const Icon(
                  AppIcons.shuffle,
                  size: 16,
                  color: AppColors.creamCard,
                ),
                label: Text(
                  'Next Fact',
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.creamCard,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            fact.headline,
            style: textTheme.titleLarge?.copyWith(
              color: AppColors.creamCard,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            fact.detail,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.cream.withValues(alpha: 0.94),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '${fact.gameName} · ${fact.eraLabel}',
            style: textTheme.labelSmall?.copyWith(
              color: AppColors.cream.withValues(alpha: 0.85),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _FactCard extends StatelessWidget {
  const _FactCard({
    required this.fact,
    required this.isSaved,
    required this.onToggleSave,
    this.onOpenGame,
  });

  final GameFact fact;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback? onOpenGame;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: fact.accentColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    fact.category,
                    style: textTheme.labelSmall?.copyWith(
                      color: fact.accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  fact.eraLabel,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: isSaved ? 'Remove bookmark' : 'Save fact',
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    isSaved ? AppIcons.bookmarkFilled : AppIcons.bookmark,
                    color: isSaved
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                  onPressed: onToggleSave,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              fact.headline,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              fact.detail,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 10),
            if (onOpenGame != null)
              Align(
                alignment: Alignment.centerLeft,
                child: ActionChip(
                  avatar: Icon(
                    AppIcons.arrowForward,
                    size: 14,
                    color: fact.accentColor,
                  ),
                  label: Text('About ${fact.gameName}'),
                  onPressed: onOpenGame,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
