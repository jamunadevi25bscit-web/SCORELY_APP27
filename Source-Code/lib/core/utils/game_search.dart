import '../../data/seed_games.dart';
import '../../models/game_item.dart';

/// Shared, name-first search helper for finding traditional Indian games.
abstract final class GameSearch {
  static const List<String> popularQueries = [
    'Pallanguzhi',
    'Kabaddi',
    'Kho-Kho',
    'Silambam',
    'Lagori',
    'Dayakattai',
  ];

  /// Returns matching games ranked so name prefix matches appear first,
  /// followed by name substring matches, then region/category/tagline matches.
  static List<GameItem> findGames(
    String rawQuery, {
    String category = 'All',
    List<GameItem>? source,
  }) {
    final pool = source ?? SeedGames.all;
    final query = rawQuery.trim().toLowerCase();

    final categoryFiltered = pool.where((game) {
      return category == 'All' || game.category == category;
    }).toList(growable: false);

    if (query.isEmpty) return categoryFiltered;

    final prefixMatches = <GameItem>[];
    final nameContainsMatches = <GameItem>[];
    final metaMatches = <GameItem>[];

    for (final game in categoryFiltered) {
      final name = game.name.toLowerCase();
      if (name.startsWith(query)) {
        prefixMatches.add(game);
      } else if (name.contains(query)) {
        nameContainsMatches.add(game);
      } else if (game.region.toLowerCase().contains(query) ||
          game.category.toLowerCase().contains(query) ||
          game.tagline.toLowerCase().contains(query)) {
        metaMatches.add(game);
      }
    }

    return [
      ...prefixMatches,
      ...nameContainsMatches,
      ...metaMatches,
    ];
  }
}
