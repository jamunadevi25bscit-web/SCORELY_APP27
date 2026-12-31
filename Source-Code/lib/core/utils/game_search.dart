import '../../data/seed_games.dart';
import '../../models/game_item.dart';

/// Shared, name-first search and filter helper for traditional Indian games.
abstract final class GameSearch {
  static const String envAll = 'All';
  static const String envIndoor = 'Indoor';
  static const String envOutdoor = 'Outdoor';

  static const List<String> popularQueries = [
    'Pallanguzhi',
    'Kabaddi',
    'Kho-Kho',
    'Silambam',
    'Lagori',
    'Dayakattai',
  ];

  /// Returns matching games filtered by [environment] (`All`, `Indoor`, or
  /// `Outdoor`), [category], and [rawQuery] ranked name-prefix first.
  static List<GameItem> findGames(
    String rawQuery, {
    String category = 'All',
    String environment = envAll,
    List<GameItem>? source,
  }) {
    final pool = source ?? SeedGames.all;
    final query = rawQuery.trim().toLowerCase();

    final filtered = pool.where((game) {
      final matchesCategory = category == 'All' || game.category == category;
      if (!matchesCategory) return false;

      if (environment == envIndoor &&
          game.environment != PlayEnvironment.indoor) {
        return false;
      }
      if (environment == envOutdoor &&
          game.environment != PlayEnvironment.outdoor) {
        return false;
      }
      return true;
    }).toList(growable: false);

    if (query.isEmpty) return filtered;

    final prefixMatches = <GameItem>[];
    final nameContainsMatches = <GameItem>[];
    final metaMatches = <GameItem>[];

    for (final game in filtered) {
      final name = game.name.toLowerCase();
      if (name.startsWith(query)) {
        prefixMatches.add(game);
      } else if (name.contains(query)) {
        nameContainsMatches.add(game);
      } else if (game.region.toLowerCase().contains(query) ||
          game.category.toLowerCase().contains(query) ||
          game.environment.label.toLowerCase().contains(query) ||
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
