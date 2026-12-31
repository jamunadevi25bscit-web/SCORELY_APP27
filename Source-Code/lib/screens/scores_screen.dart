import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/score_calculator_presets.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import '../providers/app_state_provider.dart';
import '../widgets/empty_state_view.dart';
import 'score_calculator_screen.dart';

/// Displays scoring methods, point calculations, worked examples, and
/// winning conditions for all 10 traditional Indian games.
class ScoresScreen extends StatefulWidget {
  const ScoresScreen({
    super.key,
    this.initialGameId,
  });

  final String? initialGameId;

  @override
  State<ScoresScreen> createState() => _ScoresScreenState();
}

class _ScoresScreenState extends State<ScoresScreen> {
  final TextEditingController _searchController = TextEditingController();
  late final Set<String> _expandedGameIds;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  String? _lastFocusedId;

  @override
  void initState() {
    super.initState();
    _lastFocusedId = widget.initialGameId;
    _expandedGameIds = {
      widget.initialGameId ?? SeedGames.all.first.id,
    };
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<GameItem> _filteredGames(String? focusedId) {
    final query = _searchQuery.trim().toLowerCase();
    final filtered = SeedGames.all.where((game) {
      final matchesCategory =
          _selectedCategory == 'All' || game.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;
      final scoring = game.scoring;
      return game.name.toLowerCase().contains(query) ||
          game.category.toLowerCase().contains(query) ||
          scoring.methodTitle.toLowerCase().contains(query) ||
          scoring.summary.toLowerCase().contains(query) ||
          scoring.winningCondition.toLowerCase().contains(query);
    }).toList();

    if (focusedId != null && query.isEmpty && _selectedCategory == 'All') {
      final idx = filtered.indexWhere((g) => g.id == focusedId);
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
    final focusedId = context.watch<AppStateProvider>().focusedScoringGameId;
    if (focusedId != null && focusedId != _lastFocusedId) {
      _lastFocusedId = focusedId;
      _expandedGameIds.add(focusedId);
      _searchQuery = '';
      _selectedCategory = 'All';
      _searchController.clear();
    }

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final games = _filteredGames(_lastFocusedId);
    final allExpanded =
        games.isNotEmpty && games.every((g) => _expandedGameIds.contains(g.id));

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'score_calc_fab',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => ScoreCalculatorScreen(
                initialGameId: _lastFocusedId,
              ),
            ),
          );
        },
        icon: const Icon(AppIcons.calculate),
        label: const Text('Calculator'),
      ),
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Scoring Guide'),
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
                hintText: 'Search games or scoring methods...',
                prefixIcon: Icon(AppIcons.search, color: colorScheme.primary),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear scoring search',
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
                    icon: AppIcons.scores,
                    title: 'No scoring guides found',
                    message:
                        'Try a different keyword or reset your category filter.',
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
                        return _ScoringHeaderBanner(
                          gameCount: SeedGames.all.length,
                        );
                      }
                      final game = games[index - 1];
                      final isExpanded = _expandedGameIds.contains(game.id);
                      final hasCalculator = ScoreCalculatorPresets.all
                          .any((preset) => preset.gameId == game.id);
                      return _GameScoringCard(
                        game: game,
                        index: SeedGames.all.indexOf(game) + 1,
                        isExpanded: isExpanded,
                        hasCalculator: hasCalculator,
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

class _ScoringHeaderBanner extends StatelessWidget {
  const _ScoringHeaderBanner({required this.gameCount});

  final int gameCount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.tertiary],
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
              color: AppColors.creamCard.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              AppIcons.calculate,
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
                  'Points & Victory Guide',
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.creamCard,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Scoring methods, calculations, and winning conditions for all $gameCount games.',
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

class _GameScoringCard extends StatelessWidget {
  const _GameScoringCard({
    required this.game,
    required this.index,
    required this.isExpanded,
    required this.hasCalculator,
    required this.onToggle,
  });

  final GameItem game;
  final int index;
  final bool isExpanded;
  final bool hasCalculator;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final scoring = game.scoring;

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
                          scoring.methodTitle,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.w600,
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
                  // Scoring Method summary
                  Row(
                    children: [
                      Icon(
                        AppIcons.scoringMethod,
                        size: 18,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Scoring Method',
                        style: textTheme.titleSmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    scoring.summary,
                    style: textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                  const SizedBox(height: 14),

                  // Point Calculations breakdown
                  Row(
                    children: [
                      Icon(
                        AppIcons.calculate,
                        size: 18,
                        color: colorScheme.tertiary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Point Calculations',
                        style: textTheme.titleSmall?.copyWith(
                          color: colorScheme.tertiary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...scoring.pointBreakdown.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: .start,
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            margin: const EdgeInsets.only(top: 7),
                            decoration: BoxDecoration(
                              color: game.accentColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item,
                              style: textTheme.bodyMedium?.copyWith(height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 10),

                  // Worked example callout
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Example Calculation',
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.tertiary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          scoring.exampleCalculation,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Winning Condition callout
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: colorScheme.secondary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: .start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: colorScheme.secondary,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: const Icon(
                            AppIcons.winning,
                            size: 18,
                            color: AppColors.creamCard,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                'Winning Condition',
                                style: textTheme.labelLarge?.copyWith(
                                  color: colorScheme.onSecondaryContainer,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                scoring.winningCondition,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSecondaryContainer,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (hasCalculator) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ScoreCalculatorScreen(
                                initialGameId: game.id,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(AppIcons.calculate, size: 18),
                        label: Text('Open ${game.name} Calculator'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
