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
      origin: 'Ancient Tamil Nadu, South India (Chola & Pandya era)',
      category: 'Strategy',
      players: '2 players',
      duration: '15–25 min',
      difficulty: 'Medium',
      tagline: 'Rhythmic seed-sowing arithmetic & capture',
      description:
          'A treasured South Indian mancala game played across 14 carved pits with tamarind seeds or cowrie shells, building counting skill, rhythm, and foresight.',
      history:
          'Pallanguzhi has been played across Tamil homes, courtyards, and temple verandahs for centuries, especially during festivals and family gatherings. Carved wooden and brass boards were often passed down as heirlooms. Historically, elders used it to sharpen children’s mental arithmetic, patience, and strategic thinking while fostering warm intergenerational play.',
      materials: [
        'Carved wooden or brass Pallanguzhi board (14 pits + 2 storehouse cups)',
        '70–146 tamarind seeds (puli muthu), cowrie shells, or smooth pebbles',
        'Flat seating surface or courtyard mat',
      ],
      accentColor: AppColors.green,
      icon: AppIcons.seedGame,
      imageAsset: 'assets/images/games/pallanguzhi.png',
      isFeatured: true,
    ),
    GameItem(
      id: 'kabaddi',
      name: 'Kabaddi',
      region: 'Pan-India',
      origin: 'Ancient India (Tamil Nadu & northern plains, ~4,000 years old)',
      category: 'Outdoor',
      players: '7 vs 7 (14 players)',
      duration: '40 min',
      difficulty: 'Hard',
      tagline: 'Strength, agility, and single-breath raids',
      description:
          'A high-energy contact team sport where a raider chants "Kabaddi" while crossing into rival territory to tag defenders and return safely.',
      history:
          'Known by regional names like Chadugudu in Tamil Nadu, Hu-Tu-Tu in Maharashtra, and Hadudu in Bengal, Kabaddi evolved from ancient hunting and self-defense drills. Today it stands as a celebrated national and international sport featured in the Asian Games and pro leagues while remaining a staple of rural village festivals.',
      materials: [
        'Open clay, grass, or cushioned synthetic court (13m × 10m standard)',
        'Chalk powder or boundary tape for court markings',
        'Stopwatch / whistle for timing halves and raids',
        'Scoreboard or SCORELY match tracker',
      ],
      accentColor: AppColors.orange,
      icon: AppIcons.outdoorGame,
      imageAsset: 'assets/images/games/kabaddi.png',
      isFeatured: true,
    ),
    GameItem(
      id: 'kho_kho',
      name: 'Kho-Kho',
      region: 'Maharashtra',
      origin: 'Maharashtra, Western India (ancient chariot-chase roots)',
      category: 'Outdoor',
      players: '9 vs 9 (12-player squad)',
      duration: '30 min',
      difficulty: 'Medium',
      tagline: 'Lightning-fast pursuit and relay teamwork',
      description:
          'Chasers kneel in alternating directions and pass the "Kho" tap swiftly to corner agile runners weaving across the central lane.',
      history:
          'Kho-Kho traces its lineage to ancient "Rathera" pursuit games played on chariots and later refined in Maharashtra’s akhadas. Its modern codified rules emerged in the early 20th century through the Deccan Gymkhana in Pune, turning it into one of India’s most popular school and collegiate tag sports.',
      materials: [
        'Rectangular outdoor ground or mat court (27m × 16m standard)',
        'Two sturdy wooden or padded vertical poles (1.2m height)',
        'Chalk powder or tape to mark the central lane and cross-lanes',
        'Stopwatch and whistle for innings timing',
      ],
      accentColor: AppColors.brown,
      icon: AppIcons.outdoorGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'gilli_danda',
      name: 'Gilli Danda',
      region: 'Pan-India',
      origin: 'Rural Indian subcontinent (played for over 2,500 years)',
      category: 'Outdoor',
      players: '2+ players (solo or teams)',
      duration: '20–30 min',
      difficulty: 'Medium',
      tagline: 'Precision flicking and sky-high strikes',
      description:
          'An ancient street and village classic using a short tapered peg (gilli) and wooden stick (danda) to launch and strike for distance points.',
      history:
          'Often regarded as an ancestor of modern bat-and-ball sports, Gilli Danda has entertained generations across Indian villages and towns under names like Kitti-Pullu (Tamil), Lippa, and Dāngguli. Requiring nothing more than two hand-carved wooden sticks, it became a timeless symbol of childhood resourcefulness and outdoor camaraderie.',
      materials: [
        'One long wooden stick called Danda (~45–60 cm)',
        'One short double-tapered wooden peg called Gilli (~10–15 cm)',
        'Open playground or field with clear striking space',
        'Small shallow pit or stone circle as the launch mark',
      ],
      accentColor: AppColors.orange,
      icon: AppIcons.fieldGame,
      isFeatured: true,
    ),
    GameItem(
      id: 'lagori',
      name: 'Lagori',
      region: 'Karnataka',
      origin: 'Southern & Western India (references in ancient texts)',
      category: 'Outdoor',
      players: '4 vs 4 or more',
      duration: '20–30 min',
      difficulty: 'Easy',
      tagline: 'Seven stacked stones and rapid team defense',
      description:
          'Also known as Pithoo or Seven Stones, one team knocks down a stack of seven flat stones and races to rebuild it while dodging the rival team’s ball.',
      history:
          'Mentioned historically across the Indian subcontinent as Lagori, Pithoo, Satoliya, or Ezhu Kallu, this spirited team game flourished in village lanes and schoolyards because it turns simple flat stones and a cloth ball into thrilling strategic teamwork blending accuracy, speed, and evasion.',
      materials: [
        'Seven flat smooth stones of graduated sizes',
        'One soft rubber, tennis, or stitched cloth ball',
        'Chalk to draw the center circle and throwing boundary line',
        'Open courtyard, park, or flat street space',
      ],
      accentColor: AppColors.green,
      icon: AppIcons.lagori,
      imageAsset: 'assets/images/games/lagori.png',
      isFeatured: true,
    ),
    GameItem(
      id: 'uriyadi',
      name: 'Uriyadi',
      region: 'Tamil Nadu',
      origin: 'Tamil Nadu (Krishna Jayanthi & Pongal temple festivals)',
      category: 'Skill',
      players: '1+ players (turn-based)',
      duration: '10–20 min',
      difficulty: 'Hard',
      tagline: 'Blindfolded focus and festive pot-breaking',
      description:
          'A celebratory festival challenge where a blindfolded player listens to crowd cues and swings a wooden pole to shatter a suspended clay pot.',
      history:
          'Deeply woven into Tamil festive traditions—especially Gokulashtami (Krishna Jayanthi) and village fairs—Uriyadi playfully recalls young Lord Krishna’s fondness for butter hung in earthen pots. Music, cheering spectators, and water splashes make it an unforgettable community spectacle.',
      materials: [
        'One suspended earthen clay pot (uriyadi paanai)',
        'Sturdy overhead rope, wooden poles, or arch frame',
        'Blindfold cloth for the participant',
        'Smooth bamboo or wooden striking pole (~1.5m)',
        'Optional decorative mango leaves, flowers, or colored water',
      ],
      accentColor: AppColors.orange,
      icon: AppIcons.uriyadi,
    ),
    GameItem(
      id: 'paramapadham',
      name: 'Paramapadham',
      region: 'Tamil Nadu',
      origin: 'Ancient India (popularized in Tamil Nadu & medieval temples)',
      category: 'Board',
      players: '2–6 players',
      duration: '20–35 min',
      difficulty: 'Easy',
      tagline: 'Ancient journey of virtues, ladders, and snakes',
      description:
          'The classical ancestor of Snakes and Ladders, blending chance and moral storytelling as players climb ladders of virtue and dodge snakes on their path to liberation.',
      history:
          'Known in Sanskrit as Moksha Patam and in Tamil as Paramapadham, the game was originally created to teach spiritual values and karma—ladders represented virtues like kindness and humility, while snakes symbolized pitfalls like anger and greed. Later, British travelers adapted its board structure into modern Snakes and Ladders.',
      materials: [
        'Paramapadham cloth or wooden board (typically 10×10 or 12×12 grid)',
        'Pair of dice or cowrie shells',
        'One distinct coin or wooden token per player',
      ],
      accentColor: AppColors.brown,
      icon: AppIcons.paramapadham,
    ),
    GameItem(
      id: 'dayakattai',
      name: 'Dayakattai',
      region: 'Tamil Nadu',
      origin: 'Tamil Nadu, South India (featured in classical epics)',
      category: 'Board',
      players: '2–4 players (or 2 teams)',
      duration: '25–40 min',
      difficulty: 'Medium',
      tagline: 'Long brass dice and tactical cross-board races',
      description:
          'A lively South Indian race game rolled with twin rectangular brass or wooden dice (daya), requiring bold captures and smart safe-zone play.',
      history:
          'Dayakattai (from "tayam", meaning the roll of one) has deep roots in Tamil household heritage and shares ancestry with Chaupar and Pachisi. Played widely during family get-togethers and monsoon evenings, its rhythmic metallic clatter of brass dice evokes instant nostalgia across South India.',
      materials: [
        'Traditional cross-shaped cloth or wooden Dayakattai board',
        'Pair of rectangular brass, bronze, or wooden daya dice',
        '16–24 tokens (4–6 matching pieces per player in distinct colors or shapes)',
        'Optional wooden tray or cloth mat for rolling the dice',
      ],
      accentColor: AppColors.orange,
      icon: AppIcons.dayakattai,
    ),
    GameItem(
      id: 'bambaram',
      name: 'Bambaram',
      region: 'Tamil Nadu',
      origin: 'Tamil Nadu & South India (centuries-old street classic)',
      category: 'Skill',
      players: '2+ players',
      duration: '15–25 min',
      difficulty: 'Medium',
      tagline: 'Spinning top mastery, rope launches, and catches',
      description:
          'Players wind a thick cord around a pointed wooden top and hurl it to spin smoothly, lift it onto their palm, or knock out rivals’ tops from a drawn circle.',
      history:
          'Also called Lattu across northern India, Bambaram has been a cherished backyard skill game in South India for generations. Traditional craftsmen turn tops from dense hardwoods like guava or tamarind wood, fitting a forged iron tip that rewards practiced wrist snaps and steady hand-eye coordination.',
      materials: [
        'Hand-turned wooden spinning top (bambaram) with a pointed iron tip',
        'Thick twisted cotton launch cord (~1–1.2m)',
        'Chalk or stick to mark the arena circle on flat dirt or stone ground',
      ],
      accentColor: AppColors.green,
      icon: AppIcons.bambaram,
    ),
    GameItem(
      id: 'silambam',
      name: 'Silambam',
      region: 'Tamil Nadu',
      origin: 'Ancient Tamil Nadu (Sangam literature, ~2,000+ years old)',
      category: 'Martial Art',
      players: '2 players (sparring or solo forms)',
      duration: '15–30 min',
      difficulty: 'Hard',
      tagline: 'Graceful bamboo-staff footwork and discipline',
      description:
          'One of the oldest living weapon-based martial arts of India, pairing fluid spinning bamboo-staff patterns with balanced footwork, stamina, and focus.',
      history:
          'Referenced in Sangam-era texts like Silappatikaram, Silambam derives its name from the rhythmic sound ("silambal") of swirling bamboo staves. Traditionally practiced in kalari training grounds and village festivals, it builds cardiovascular endurance, spatial awareness, discipline, and cultural pride.',
      materials: [
        'Seasoned solid bamboo staff (height matched to the practitioner’s forehead)',
        'Open, even indoor or outdoor practice ground with overhead clearance',
        'Comfortable traditional attire or flexible sportswear',
        'Optional protective headgear/gloves for competitive sparring',
      ],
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
