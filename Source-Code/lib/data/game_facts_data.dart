import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Represents a single interesting fact or historical insight about a game.
class GameFact {
  const GameFact({
    required this.id,
    required this.gameId,
    required this.gameName,
    required this.category,
    required this.headline,
    required this.detail,
    required this.eraLabel,
    required this.accentColor,
  });

  final String id;
  final String gameId;
  final String gameName;
  final String category;
  final String headline;
  final String detail;
  final String eraLabel;
  final Color accentColor;
}

/// Curated offline collection of historical facts and trivia covering
/// all 10 traditional Indian games.
abstract final class GameFactsData {
  static const List<String> categories = [
    'All',
    'History',
    'World Roots',
    'Science & Math',
    'Culture',
    'Records',
  ];

  static const List<GameFact> all = [
    GameFact(
      id: 'paramapadham_snakes',
      gameId: 'paramapadham',
      gameName: 'Paramapadham',
      category: 'World Roots',
      headline: 'The Original Snakes and Ladders',
      detail:
          'Long before Snakes and Ladders became a worldwide board game in the 19th century, ancient India played Moksha Patam / Paramapadham to teach karma — originally featuring far more snakes than ladders to remind players that staying humble takes effort.',
      eraLabel: 'Ancient India',
      accentColor: AppColors.brown,
    ),
    GameFact(
      id: 'kabaddi_breath',
      gameId: 'kabaddi',
      gameName: 'Kabaddi',
      category: 'Records',
      headline: 'One Breath, Zero Equipment, Asian Games Stage',
      detail:
          'Kabaddi is one of the very few major international team sports that requires zero equipment and centers on a single continuous vocal chant ("Kabaddi"). It has been a medal sport at the Asian Games since 1990.',
      eraLabel: '4,000+ Years',
      accentColor: AppColors.orange,
    ),
    GameFact(
      id: 'pallanguzhi_math',
      gameId: 'pallanguzhi',
      gameName: 'Pallanguzhi',
      category: 'Science & Math',
      headline: 'An Heirloom Mental-Math Trainer',
      detail:
          'Traditional Pallanguzhi belongs to the global mancala family of count-and-capture games. Rapidly distributing seeds across 14 pits trains modular arithmetic, pattern prediction, and working memory without a single worksheet.',
      eraLabel: 'Chola Era',
      accentColor: AppColors.green,
    ),
    GameFact(
      id: 'silambam_epic',
      gameId: 'silambam',
      gameName: 'Silambam',
      category: 'History',
      headline: 'Documented in 2,000-Year-Old Sangam Poetry',
      detail:
          'The ancient Tamil epic Silappatikaram specifically mentions travelers purchasing Silambam staves in the markets of Madurai. Its name comes from the rhythmic whooshing sound ("silambal") produced by spinning bamboo.',
      eraLabel: 'Sangam Era',
      accentColor: AppColors.brown,
    ),
    GameFact(
      id: 'gilli_bat_ball',
      gameId: 'gilli_danda',
      gameName: 'Gilli Danda',
      category: 'World Roots',
      headline: 'A Distant Cousin of Cricket and Baseball',
      detail:
          'Historians frequently link Gilli Danda to medieval European games like tip-cat and note how its flick-and-strike mechanics mirror early bat-and-ball traditions that eventually shaped cricket and baseball.',
      eraLabel: '2,500+ Years',
      accentColor: AppColors.orange,
    ),
    GameFact(
      id: 'kho_kho_chariots',
      gameId: 'kho_kho',
      gameName: 'Kho-Kho',
      category: 'History',
      headline: 'Evolved From Ancient Chariot Pursuit ("Rathera")',
      detail:
          'The word "Kho" comes from Sanskrit meaning "get up and go". Early versions mimicked swift tactical chases before Pune’s Deccan Gymkhana codified the modern court rules in the early 20th century.',
      eraLabel: '1900s Codified',
      accentColor: AppColors.brown,
    ),
    GameFact(
      id: 'lagori_names',
      gameId: 'lagori',
      gameName: 'Lagori',
      category: 'Culture',
      headline: 'One Game, More Than a Dozen Regional Names',
      detail:
          'Across India this seven-stone classic is known as Lagori (Karnataka/Maharashtra), Pithoo (North India), Satoliya (Rajasthan), Ezhu Kallu (Tamil Nadu), Dikori, and Lingorchya — proving every lane added its own flavor.',
      eraLabel: 'Pan-India',
      accentColor: AppColors.green,
    ),
    GameFact(
      id: 'dayakattai_brass',
      gameId: 'dayakattai',
      gameName: 'Dayakattai',
      category: 'Culture',
      headline: 'Long Brass Dice Instead of Standard Cubes',
      detail:
          'Unlike six-sided cubical dice, traditional Dayakattai uses paired rectangular brass rods with sides marked 0, 1, 2, and 3. The combined throws create a unique probability curve that makes landing a "tayam" (1) thrilling.',
      eraLabel: 'Classical India',
      accentColor: AppColors.orange,
    ),
    GameFact(
      id: 'bambaram_physics',
      gameId: 'bambaram',
      gameName: 'Bambaram',
      category: 'Science & Math',
      headline: 'Spinning Physics in the Palm of Your Hand',
      detail:
          'A fast-launched Bambaram stays upright on a tiny forged iron point thanks to angular momentum and gyroscopic stability — and pulling the cord sharply transfers rotational torque instantaneously.',
      eraLabel: 'Street Classic',
      accentColor: AppColors.green,
    ),
    GameFact(
      id: 'uriyadi_festival',
      gameId: 'uriyadi',
      gameName: 'Uriyadi',
      category: 'Culture',
      headline: 'Acoustic Precision Under Festival Drums',
      detail:
          'During Krishna Jayanthi celebrations in Tamil Nadu, Uriyadi challenges blindfolded players to locate a swinging clay pot purely by listening to echoes, rhythmic cheers, and playful crowd misdirection.',
      eraLabel: 'Temple Tradition',
      accentColor: AppColors.orange,
    ),
    GameFact(
      id: 'kabaddi_names',
      gameId: 'kabaddi',
      gameName: 'Kabaddi',
      category: 'Culture',
      headline: 'Echoes Across Regional Languages',
      detail:
          'Kabaddi is called Chadugudu in Tamil Nadu, Chedugudu in Andhra Pradesh, Hu-Tu-Tu in western India, Hadudu in Bengal, and Kaudi in Punjab — yet the single-breath bravery rule stays unmistakable everywhere.',
      eraLabel: 'Pan-India',
      accentColor: AppColors.orange,
    ),
    GameFact(
      id: 'pallanguzhi_craft',
      gameId: 'pallanguzhi',
      gameName: 'Pallanguzhi',
      category: 'History',
      headline: 'Boards Designed to Look Like Peacocks & Elephants',
      detail:
          'Antique Pallanguzhi boards from southern India were often hand-carved from rosewood or cast in brass into fish, lotus, peacock, or elephant silhouettes — serving as both functional gameboards and family art.',
      eraLabel: 'Heirloom Craft',
      accentColor: AppColors.green,
    ),
    GameFact(
      id: 'dayakattai_safe',
      gameId: 'dayakattai',
      gameName: 'Dayakattai',
      category: 'Science & Math',
      headline: 'Cross-Board Safe Squares Mirror Ancient Cities',
      detail:
          'The four crossed "malai" safe squares on a Dayakattai cloth board act as sanctuaries where no piece can be captured, echoing the ancient architectural symmetry of crossroads and courtyard sanctuaries.',
      eraLabel: 'Heritage Design',
      accentColor: AppColors.orange,
    ),
    GameFact(
      id: 'silambam_weapons',
      gameId: 'silambam',
      gameName: 'Silambam',
      category: 'Records',
      headline: 'Recognized Across Southeast Asia',
      detail:
          'Through centuries of maritime trade and cultural exchange by Tamil merchants, Silambam spread beyond South India into Malaysia, Singapore, and Sri Lanka, where annual heritage championships still thrive.',
      eraLabel: 'Global Diaspora',
      accentColor: AppColors.brown,
    ),
  ];
}
