import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import '../widgets/empty_state_view.dart';

/// Displays the official rules, regulations, and fair-play guidelines
/// for all 10 traditional Indian games.
class RulesScreen extends StatefulWidget {
  const RulesScreen({
    super.key,
    this.initialGame,
  });

  /// Optionally opens with a specific game's rules card expanded first.
  final GameItem? initialGame;

  @override
  State<RulesScreen> createState() => _RulesScreenState();
}

class _RulesScreenState extends State<RulesScreen> {
  final TextEditingController _searchController = TextEditingController();
  late final Set<String> _expandedGameIds;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _expandedGameIds = {
      widget.initialGame?.id ?? SeedGames.all.first.id,
    };
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<GameItem> get _filteredGames {
    final query = _searchQuery.trim().toLowerCase();
    final filtered = SeedGames.all.where((game) {
      final matchesCategory =
          _selectedCategory == 'All' || game.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;
      return game.name.toLowerCase().contains(query) ||
          game.category.toLowerCase().contains(query) ||
          game.region.toLowerCase().contains(query) ||
          game.rules.any((r) => r.toLowerCase().contains(query)) ||
          game.foulsAndPenalties.any((f) => f.toLowerCase().contains(query));
    }).toList();

    // Bring the requested game to the top when viewing unfiltered results.
    final initialId = widget.initialGame?.id;
    if (initialId != null && query.isEmpty && _selectedCategory == 'All') {
      final idx = filtered.indexWhere((g) => g.id == initialId);
      if (idx > 0) {
        final chosen = filtered.removeAt(idx);
        filtered.insert(0, chosen);
      }
    }
    return filtered;
  }

  void _toggleExpanded(String id) {
    setState(() {
      if (!_expandedGameIds.remove(id)) {
        _expandedGameIds.add(id);
      }
    });
  }

  void _toggleExpandAll(List<GameItem> visibleGames) {
    final allExpanded =
        visibleGames.every((g) => _expandedGameIds.contains(g.id));
    setState(() {
      if (allExpanded) {
        for (final g in visibleGames) {
          _expandedGameIds.remove(g.id);
        }
      } else {
        for (final g in visibleGames) {
          _expandedGameIds.add(g.id);
        }
      }
    });
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedCategory = 'All';
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final games = _filteredGames;
    final allExpanded =
        games.isNotEmpty && games.every((g) => _expandedGameIds.contains(g.id));

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Rules & Regulations'),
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
          if (games.isNotEmpty)
            IconButton(
              tooltip: allExpanded ? 'Collapse all' : 'Expand all',
              icon: Icon(
                allExpanded ? AppIcons.collapseAll : AppIcons.expandAll,
              ),
              onPressed: () => _toggleExpandAll(games),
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
                hintText: 'Search games or rules...',
                prefixIcon: Icon(AppIcons.search, color: colorScheme.primary),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear rules search',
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
          const SizedBox(height: 8),
          Expanded(
            child: games.isEmpty
                ? EmptyStateView(
                    icon: AppIcons.rules,
                    title: 'No matching rules',
                    message:
                        'Try a different keyword or reset the category filter.',
                    action: OutlinedButton(
                      onPressed: _resetFilters,
                      child: const Text('Reset Filters'),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    itemCount: games.length + 1,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _FairPlayBanner(
                          gameCount: SeedGames.all.length,
                        );
                      }
                      final game = games[index - 1];
                      final isExpanded = _expandedGameIds.contains(game.id);
                      return _GameRulesCard(
                        game: game,
                        index: SeedGames.all.indexOf(game) + 1,
                        isExpanded: isExpanded,
                        onToggle: () => _toggleExpanded(game.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FairPlayBanner extends StatelessWidget {
  const _FairPlayBanner({required this.gameCount});

  final int gameCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.tertiary, colorScheme.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.creamCard.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              AppIcons.rules,
              size: 24,
              color: AppColors.creamCard,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Fair Play Rulebook',
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.creamCard,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Official rules & safety regulations for all $gameCount heritage games.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.cream.withValues(alpha: 0.92),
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

class _GameRulesCard extends StatelessWidget {
  const _GameRulesCard({
    required this.game,
    required this.index,
    required this.isExpanded,
    required this.onToggle,
  });

  final GameItem game;
  final int index;
  final bool isExpanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: game.accentColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      game.icon,
                      size: 22,
                      color: AppColors.creamCard,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                game.name,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              index.toString().padLeft(2, '0'),
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.outline,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${game.category} · ${game.rules.length} rules · ${game.foulsAndPenalties.length} regulations',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: colorScheme.primary,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  // Core Rules
                  Row(
                    children: [
                      Icon(
                        AppIcons.fairPlay,
                        size: 18,
                        color: colorScheme.secondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Core Rules',
                        style: textTheme.titleSmall?.copyWith(
                          color: colorScheme.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(game.rules.length, (i) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            margin: const EdgeInsets.only(top: 1),
                            decoration: BoxDecoration(
                              color: game.accentColor.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${i + 1}',
                              style: textTheme.labelSmall?.copyWith(
                                color: game.accentColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              game.rules[i],
                              style: textTheme.bodyMedium?.copyWith(height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 10),
                  // Fouls & Regulations
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              AppIcons.warning,
                              size: 17,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Regulations & Fouls',
                              style: textTheme.labelLarge?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ...game.foulsAndPenalties.map((item) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 5),
                            child: Row(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  '• ',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    item,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurface,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
