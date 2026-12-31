import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../models/game_item.dart';

/// Curated offline catalog of 10 traditional Indian games.
abstract final class SeedGames {
  static const List<GameItem> all = [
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
          'A treasured South Indian mancala game played across 14 carved pits with tamarind seeds or cowrie shells, building counting skill, rhythm, and foresight.',
      accentColor: AppColors.green,
      icon: AppIcons.seedGame,
      imageAsset: 'assets/images/games/pallanguzhi.png',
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
      accentColor: AppColors.orange,
      icon: AppIcons.outdoorGame,
      imageAsset: 'assets/images/games/kabaddi.png',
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
      accentColor: AppColors.brown,
      icon: AppIcons.outdoorGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'gilli_danda',
      name: 'Gilli Danda',
      region: 'Pan-India',
      category: 'Outdoor',
      players: '2+ players',
      duration: '20–30 min',
      difficulty: 'Medium',
      tagline: 'Precision flicking and sky-high strikes',
      description:
          'An ancient street and village classic using a short tapered peg (gilli) and wooden stick (danda) to launch and strike for distance points.',
      accentColor: AppColors.orange,
      icon: AppIcons.fieldGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'lagori',
      name: 'Lagori',
      region: 'Karnataka',
      category: 'Outdoor',
      players: '4 vs 4+',
      duration: '20–30 min',
      difficulty: 'Easy',
      tagline: 'Seven stacked stones and rapid team defense',
      description:
          'Also known as Pithoo or Seven Stones, one team knocks down a stack of seven flat stones and races to rebuild it while dodging the rival team’s ball.',
      accentColor: AppColors.green,
      icon: AppIcons.lagori,
      imageAsset: 'assets/images/games/lagori.png',
      isFeatured: true,
    ),
    GameItem(
      id: 'uriyadi',
      name: 'Uriyadi',
      region: 'Tamil Nadu',
      category: 'Skill',
      players: '1+ players',
      duration: '10–20 min',
      difficulty: 'Hard',
      tagline: 'Blindfolded focus and festive pot-breaking',
      description:
          'A celebratory festival challenge where a blindfolded player listens to crowd cues and swings a wooden pole to shatter a suspended clay pot.',
      accentColor: AppColors.orange,
      icon: AppIcons.uriyadi,
    ),
    GameItem(
      id: 'paramapadham',
      name: 'Paramapadham',
      region: 'Tamil Nadu',
      category: 'Board',
      players: '2–6 players',
      duration: '20–35 min',
      difficulty: 'Easy',
      tagline: 'Ancient journey of virtues, ladders, and snakes',
      description:
          'The classical ancestor of Snakes and Ladders, blending chance and moral storytelling as players climb ladders of virtue and dodge snakes on their path to liberation.',
      accentColor: AppColors.brown,
      icon: AppIcons.paramapadham,
    ),
    GameItem(
      id: 'dayakattai',
      name: 'Dayakattai',
      region: 'Tamil Nadu',
      category: 'Board',
      players: '2–4 players',
      duration: '25–40 min',
      difficulty: 'Medium',
      tagline: 'Long brass dice and tactical cross-board races',
      description:
          'A lively South Indian race game rolled with twin rectangular brass or wooden dice (daya), requiring bold captures and smart safe-zone play.',
      accentColor: AppColors.orange,
      icon: AppIcons.dayakattai,
    ),
    GameItem(
      id: 'bambaram',
      name: 'Bambaram',
      region: 'Tamil Nadu',
      category: 'Skill',
      players: '2+ players',
      duration: '15–25 min',
      difficulty: 'Medium',
      tagline: 'Spinning top mastery, rope launches, and catches',
      description:
          'Players wind a thick cord around a pointed wooden top and hurl it to spin smoothly, lift it onto their palm, or knock out rivals’ tops from a drawn circle.',
      accentColor: AppColors.green,
      icon: AppIcons.bambaram,
    ),
    GameItem(
      id: 'silambam',
      name: 'Silambam',
      region: 'Tamil Nadu',
      category: 'Martial Art',
      players: '2 players',
      duration: '15–30 min',
      difficulty: 'Hard',
      tagline: 'Graceful bamboo-staff footwork and discipline',
      description:
          'One of the oldest living weapon-based martial arts of India, pairing fluid spinning bamboo-staff patterns with balanced footwork, stamina, and focus.',
      accentColor: AppColors.brown,
      icon: AppIcons.silambam,
      imageAsset: 'assets/images/games/silambam.png',
    ),
  ];

  static const List<String> categories = [
    'All',
    'Board',
    'Strategy',
    'Outdoor',
    'Skill',
    'Martial Art',
  ];

  static List<GameItem> get featured =>
      all.where((game) => game.isFeatured).toList(growable: false);
}
