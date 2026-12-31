import 'package:material_ui/material_ui.dart';

import '../core/theme/app_icons.dart';
import '../core/utils/game_search.dart';
import '../data/seed_games.dart';

/// Reusable filter control combining Indoor / Outdoor play environment
/// selection with traditional game category chips.
class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({
    super.key,
    required this.selectedEnvironment,
    required this.selectedCategory,
    required this.onEnvironmentChanged,
    required this.onCategoryChanged,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  });

  final String selectedEnvironment;
  final String selectedCategory;
  final ValueChanged<String> onEnvironmentChanged;
  final ValueChanged<String> onCategoryChanged;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      mainAxisSize: .min,
      children: [
        Padding(
          padding: padding,
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment<String>(
                  value: GameSearch.envAll,
                  icon: Icon(AppIcons.gridView, size: 16),
                  label: Text('All'),
                ),
                ButtonSegment<String>(
                  value: GameSearch.envIndoor,
                  icon: Icon(AppIcons.indoor, size: 16),
                  label: Text('Indoor'),
                ),
                ButtonSegment<String>(
                  value: GameSearch.envOutdoor,
                  icon: Icon(AppIcons.outdoor, size: 16),
                  label: Text('Outdoor'),
                ),
              ],
              selected: {selectedEnvironment},
              onSelectionChanged: (selection) =>
                  onEnvironmentChanged(selection.first),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 40,
          child: ListView.separated(
            padding: padding,
            scrollDirection: Axis.horizontal,
            itemCount: SeedGames.categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = SeedGames.categories[index];
              return ChoiceChip(
                label: Text(category),
                selected: selectedCategory == category,
                onSelected: (_) => onCategoryChanged(category),
              );
            },
          ),
        ),
      ],
    );
  }
}
