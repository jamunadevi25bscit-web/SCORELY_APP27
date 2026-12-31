import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import '../providers/app_state_provider.dart';
import 'score_calculator_screen.dart';

/// Live insights dashboard displaying SCORELY catalog distribution and
/// personal quiz/favourite analytics powered by `fl_chart`.
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppStateProvider>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final totalGames = SeedGames.all.length;
    final indoorCount = SeedGames.all
        .where((g) => g.environment == PlayEnvironment.indoor)
        .length;
    final outdoorCount = totalGames - indoorCount;

    final categories =
        SeedGames.categories.where((c) => c != 'All').toList(growable: false);
    final categoryCounts = categories
        .map((c) => SeedGames.all.where((g) => g.category == c).length)
        .toList(growable: false);

    final favCount = appState.favouriteGameIds.length;
    final quiz = appState.quizStats;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // Summary Metrics Row
          Row(
            children: [
              Expanded(
                child: _MetricTile(
                  label: 'Games',
                  value: '$totalGames',
                  icon: AppIcons.gamesSelected,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MetricTile(
                  label: 'Favourites',
                  value: '$favCount',
                  icon: AppIcons.heart,
                  color: colorScheme.secondary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MetricTile(
                  label: 'Best Quiz',
                  value: quiz.attempts == 0
                      ? '—'
                      : '${quiz.bestPercent.round()}%',
                  icon: AppIcons.trophy,
                  color: colorScheme.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Indoor vs Outdoor Pie Chart
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Indoor vs Outdoor Games',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 180,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 3,
                        centerSpaceRadius: 42,
                        sections: [
                          PieChartSectionData(
                            value: indoorCount.toDouble(),
                            title: '$indoorCount',
                            color: AppColors.brown,
                            radius: 52,
                            titleStyle: textTheme.titleMedium?.copyWith(
                              color: AppColors.creamCard,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          PieChartSectionData(
                            value: outdoorCount.toDouble(),
                            title: '$outdoorCount',
                            color: AppColors.green,
                            radius: 52,
                            titleStyle: textTheme.titleMedium?.copyWith(
                              color: AppColors.creamCard,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _LegendDot(
                        color: AppColors.brown,
                        label: 'Indoor ($indoorCount)',
                      ),
                      const SizedBox(width: 20),
                      _LegendDot(
                        color: AppColors.green,
                        label: 'Outdoor ($outdoorCount)',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Category Distribution Bar Chart
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Games by Category',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 5,
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: FlTitlesData(
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 24,
                              interval: 1,
                              getTitlesWidget: (value, meta) => Text(
                                value.toInt().toString(),
                                style: textTheme.labelSmall,
                              ),
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 28,
                              getTitlesWidget: (value, meta) {
                                final idx = value.toInt();
                                if (idx < 0 || idx >= categories.length) {
                                  return const SizedBox.shrink();
                                }
                                final label = categories[idx];
                                return Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    label == 'Martial Art' ? 'Martial' : label,
                                    style: textTheme.labelSmall,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: List.generate(categories.length, (i) {
                          return BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: categoryCounts[i].toDouble(),
                                width: 22,
                                color: i.isEven
                                    ? AppColors.orange
                                    : AppColors.green,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(8),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Quick Jump Actions
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Quick Actions',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        avatar: const Icon(AppIcons.gamesSelected, size: 16),
                        label: const Text('Browse Games'),
                        onPressed: () {
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst);
                          appState.setSelectedIndex(1);
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(AppIcons.heart, size: 16),
                        label: const Text('Favourites'),
                        onPressed: () {
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst);
                          appState.setSelectedIndex(2);
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(AppIcons.quiz, size: 16),
                        label: const Text('Take Quiz'),
                        onPressed: () {
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst);
                          appState.setSelectedIndex(3);
                        },
                      ),
                      ActionChip(
                        avatar: const Icon(AppIcons.calculate, size: 16),
                        label: const Text('Score Calculator'),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ScoreCalculatorScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(height: 6),
            Text(
              value,
              style: textTheme.headlineSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}
