import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../models/game_item.dart';

/// Curated offline catalog of traditional Indian games.
abstract final class SeedGames {
  static const List<GameItem> all = [
    GameItem(
      id: 'pachisi',
      name: 'Pachisi',
      region: 'Uttar Pradesh',
      category: 'Board',
      players: '2–4 players',
      duration: '25–40 min',
      difficulty: 'Easy',
      tagline: 'The royal cross-board race of cowrie shells',
      description:
          'Played on a symmetrical cloth cross-board, Pachisi blends chance and tactical blocking as players race four pieces home using cowrie shell throws.',
      accentColor: AppColors.orange,
      icon: AppIcons.boardGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'pallanguzhi',
      name: 'Pallanguzhi',
      region: 'Tamil Nadu',
      category: 'Strategy',
      players: '2 players',
      duration: '15–25 min',
      difficulty: 'Medium',
      tagline: 'Rhythmic seed-sowing arithmetic & capture',
      description:
          'A treasured South Indian mancala game played across 14 carved pits with tamarind seeds or cowrie shells, building counting skill and foresight.',
      accentColor: AppColors.green,
      icon: AppIcons.seedGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'kabaddi',
      name: 'Kabaddi',
      region: 'Pan-India',
      category: 'Outdoor',
      players: '7 vs 7',
      duration: '40 min',
      difficulty: 'Hard',
      tagline: 'Strength, agility, and single-breath raids',
      description:
          'A high-energy contact team sport where a raider chants "Kabaddi" while crossing into rival territory to tag defenders and return safely.',
      accentColor: AppColors.brown,
      icon: AppIcons.outdoorGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'kho_kho',
      name: 'Kho-Kho',
      region: 'Maharashtra',
      category: 'Outdoor',
      players: '9 vs 9',
      duration: '30 min',
      difficulty: 'Medium',
      tagline: 'Lightning-fast pursuit and relay teamwork',
      description:
          'Chasers kneel in alternating directions and pass the "Kho" tap swiftly to corner agile runners weaving across the central lane.',
      accentColor: AppColors.orange,
      icon: AppIcons.outdoorGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'aadu_puli_aattam',
      name: 'Aadu Puli Aattam',
      region: 'South India',
      category: 'Strategy',
      players: '2 players',
      duration: '15–20 min',
      difficulty: 'Medium',
      tagline: 'Asymmetric wits of goats and tigers',
      description:
          'Three tigers stalk fifteen goats on a triangular heritage grid. Tigers hunt by jumping; goats cooperate to surround and trap every tiger.',
      accentColor: AppColors.green,
      icon: AppIcons.strategyGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'gilli_danda',
      name: 'Gilli-Danda',
      region: 'Pan-India',
      category: 'Outdoor',
      players: '2+ players',
      duration: '20–30 min',
      difficulty: 'Medium',
      tagline: 'Precision flicking and sky-high strikes',
      description:
          'An ancient street and village classic using a short tapered peg (gilli) and wooden stick (danda) to launch and strike for distance points.',
      accentColor: AppColors.brown,
      icon: AppIcons.fieldGame,
    ),
    GameItem(
      id: 'carrom',
      name: 'Carrom',
      region: 'Pan-India',
      category: 'Board',
      players: '2–4 players',
      duration: '20 min',
      difficulty: 'Easy',
      tagline: 'Crisp flicks, rebounds, and the red queen',
      description:
          'A beloved family tabletop game demanding steady aim, angle control, and smooth striker technique to pocket coins and cover the queen.',
      accentColor: AppColors.orange,
      icon: AppIcons.tabletopGame,
    ),
    GameItem(
      id: 'chaupar',
      name: 'Chaupar',
      region: 'North India',
      category: 'Board',
      players: '2–4 players',
      duration: '30–45 min',
      difficulty: 'Medium',
      tagline: 'Strategic ancestor of modern race boards',
      description:
          'Known for its long wooden dice (pasa) and partnership play, Chaupar rewards calculated risks, safe zones, and daring captures.',
      accentColor: AppColors.green,
      icon: AppIcons.boardGame,
    ),
  ];

  static const List<String> categories = ['All', 'Board', 'Strategy', 'Outdoor'];

  static List<GameItem> get featured =>
      all.where((game) => game.isFeatured).toList(growable: false);
}
