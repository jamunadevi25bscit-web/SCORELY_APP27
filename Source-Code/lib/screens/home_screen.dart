import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../core/utils/game_search.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import '../providers/app_state_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/featured_game_card.dart';
import '../widgets/scorely_logo.dart';
import 'facts_screen.dart';
import 'game_details_screen.dart';
import 'game_search_screen.dart';
import 'heritage_screen.dart';
import 'quiz_screen.dart';
import 'tamil_nadu_games_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedEnvironment = GameSearch.envAll;
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<GameItem> get _filteredGames {
    final query = _searchQuery.trim();
    final source = query.isEmpty &&
            _selectedEnvironment == GameSearch.envAll &&
            _selectedCategory == 'All'
        ? SeedGames.featured
        : SeedGames.all;
    return GameSearch.findGames(
      query,
      category: _selectedCategory,
      environment: _selectedEnvironment,
      source: source,
    );
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedEnvironment = GameSearch.envAll;
      _selectedCategory = 'All';
    });
  }

  void _openGamesTab() {
    context.read<AppStateProvider>().setSelectedIndex(1);
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final games = _filteredGames;
    final isFiltering = _searchQuery.trim().isNotEmpty ||
        _selectedEnvironment != GameSearch.envAll ||
        _selectedCategory != 'All';

    return Scaffold(
      drawer: AppDrawer(
        selectedIndex: appState.selectedIndex,
        onSelectTab: appState.setSelectedIndex,
      ),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            tooltip: 'Navigation menu',
            icon: const Icon(AppIcons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Row(
          children: [
            ScorelyLogo(size: 32),
            SizedBox(width: 10),
            Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Search games',
            icon: const Icon(AppIcons.search),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const GameSearchScreen(),
              ),
            ),
          ),
          IconButton(
            tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
            icon: Icon(isDark ? AppIcons.themeLight : AppIcons.themeDark),
            onPressed: () => appState.setThemeMode(
              isDark ? ThemeMode.light : ThemeMode.dark,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // Welcome Banner
          FadeSlideIn(
            duration: const Duration(milliseconds: 380),
            offsetY: 14,
            child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primary, colorScheme.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: 0.22),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.creamCard.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          AppConstants.appTagline,
                          style: textTheme.labelSmall?.copyWith(
                            color: AppColors.creamCard,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Namaste, Player!',
                        style: textTheme.headlineSmall?.copyWith(
                          color: AppColors.creamCard,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Welcome to ${AppConstants.appName}. Rediscover timeless Indian games and keep every match alive.',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.cream.withValues(alpha: 0.94),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                const ScorelyLogo(size: 68),
              ],
            ),
          ),
          ),
          const SizedBox(height: 16),

          // Search Bar
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search games, regions, or categories...',
              prefixIcon: Icon(AppIcons.search, color: colorScheme.primary),
              suffixIcon: _searchQuery.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(AppIcons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    ),
            ),
          ),
          const SizedBox(height: 12),

          // Indoor / Outdoor & Category Filter Controls
          CategoryFilterBar(
            selectedEnvironment: _selectedEnvironment,
            selectedCategory: _selectedCategory,
            padding: EdgeInsets.zero,
            onEnvironmentChanged: (env) =>
                setState(() => _selectedEnvironment = env),
            onCategoryChanged: (category) =>
                setState(() => _selectedCategory = category),
          ),
          const SizedBox(height: 18),

          // Featured Games Header
          Row(
            children: [
              Icon(
                isFiltering ? AppIcons.search : AppIcons.spark,
                size: 20,
                color: colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  isFiltering
                      ? 'Matching Games (${games.length})'
                      : 'Featured Games',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: _openGamesTab,
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Featured Games Content
          if (games.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: EmptyStateView(
                  icon: AppIcons.search,
                  title: 'No matching games',
                  message:
                      'Try another keyword or clear your filters to browse all games.',
                  action: OutlinedButton(
                    onPressed: _resetFilters,
                    child: const Text('Reset Filters'),
                  ),
                ),
              ),
            )
          else if (!isFiltering)
            SizedBox(
              height: 274,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: games.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final game = games[index];
                  return FeaturedGameCard(
                    game: game,
                    onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => GameDetailsScreen(game: game),
                        ),
                      ),
                  );
                },
              ),
            )
          else
            Column(
              children: games.map((game) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: game.accentColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          game.icon,
                          size: 20,
                          color: AppColors.creamCard,
                        ),
                      ),
                      title: Text(game.name),
                      subtitle: Text('${game.region} · ${game.tagline}'),
                      trailing: Icon(
                        AppIcons.arrowForward,
                        size: 18,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => GameDetailsScreen(game: game),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(growable: false),
            ),

          const SizedBox(height: 20),

          // Primary Explore CTA Button
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _openGamesTab,
              icon: const Icon(AppIcons.explore),
              label: const Text('Explore Games'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Compact Heritage Highlights Row
          Row(
            children: [
              Expanded(
                child: _HighlightStatCard(
                  value: '${SeedGames.all.length}',
                  label: 'Games',
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _HighlightStatCard(
                  value: '5+',
                  label: 'Regions',
                  color: colorScheme.secondary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _HighlightStatCard(
                  value: '100%',
                  label: 'Offline',
                  color: colorScheme.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Cultural Heritage Callout Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const HeritageScreen(),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.tertiaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        AppIcons.heritage,
                        size: 24,
                        color: colorScheme.onTertiaryContainer,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Cultural Heritage',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Explore 4,000+ years of Indian play traditions & regional roots.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      AppIcons.arrowForward,
                      size: 20,
                      color: colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Tamil Nadu Games Spotlight Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const TamilNaduGamesScreen(),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        AppIcons.location,
                        size: 24,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Tamil Nadu Games',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Discover 6 iconic Sangam-era games & festival classics.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      AppIcons.arrowForward,
                      size: 20,
                      color: colorScheme.secondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Interesting Facts Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const FactsScreen(),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        AppIcons.lightbulb,
                        size: 24,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Interesting Facts',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Surprising trivia, math & global roots behind every game.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      AppIcons.arrowForward,
                      size: 20,
                      color: colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Heritage Quiz Card
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const QuizScreen(),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        AppIcons.quiz,
                        size: 24,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'Games Quiz',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Test your knowledge with 10 multiple-choice heritage questions.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      AppIcons.arrowForward,
                      size: 20,
                      color: colorScheme.secondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HighlightStatCard extends StatelessWidget {
  const _HighlightStatCard({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Text(
              value,
              style: textTheme.headlineSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}
