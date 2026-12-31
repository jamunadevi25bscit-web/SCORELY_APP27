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
      howToPlaySteps: [
        'Sit opposite your opponent with the 14-pit board between you. Each player owns the 7 pits on their side.',
        'Place 5 seeds (or shells) evenly into every one of the 14 pits so each pit starts equal.',
        'On your turn, scoop all seeds from any pit on your side and drop one seed into each next pit going counter-clockwise.',
        'If your last seed lands in a non-empty pit, pick up all seeds in that pit and keep sowing.',
        'When your last seed lands in an empty pit, your turn ends — capture all seeds from the pit right after it (if any) and place them in your storehouse.',
        'Play continues in rounds until all pits on one side are empty. The player with the most seeds captured wins.',
      ],
      winningTip:
          'Count ahead before choosing a starting pit so your final seed drops right before a heavily loaded pit.',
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
      howToPlaySteps: [
        'Divide into two teams of 7 players and stand on opposite halves of the marked court.',
        'On your team’s turn, send one raider across the center line into the opponent’s half.',
        'The raider must continuously chant "Kabaddi, Kabaddi..." in a single breath without pausing.',
        'Try to tag one or more defenders by hand or foot, cross the baulk line, and return safely to your own half.',
        'Each tagged defender leaves the court and scores 1 point for the raiding team (plus revives 1 player). If defenders tackle and stop the raider, the defending team scores 1 point.',
        'Play two 20-minute halves with a short break. The team with the highest score at full time wins.',
      ],
      winningTip:
          'Use quick footwork fakes near the midline and keep enough breath saved for the sprint back home.',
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
      howToPlaySteps: [
        'Form two teams of 9 players: one team starts as chasers, the other sends 3 runners onto the court.',
        'Eight chasers kneel in a straight line along the center facing alternating directions; the ninth stands at one pole as the active chaser.',
        'At the whistle, the active chaser sprints to tag runners without stepping across the center line.',
        'To switch direction or pass the chase, tap a seated teammate firmly on the back and shout "Kho!".',
        'The newly tapped teammate jumps up immediately as the active chaser while the previous chaser sits down in their spot.',
        'Each tagged runner is out and scores 1 point. Teams swap roles between innings; the highest score wins.',
      ],
      winningTip:
          'Deliver fast, clear "Kho" taps right as a runner crosses the central lane to trap them between two teammates.',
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
      howToPlaySteps: [
        'Mark a small launch circle or shallow pit in the open ground and place the gilli across it.',
        'Fielders spread out across the open field ready to catch the gilli in the air.',
        'The striker uses the danda to flick the gilli up into the air by tapping its tapered end.',
        'Before the gilli touches the ground, strike it sharply forward with the danda to send it as far as possible.',
        'If a fielder catches the gilli mid-air, the striker is out. Otherwise, measure the distance from the circle to where it landed in danda-lengths to award points.',
        'Take turns (you usually get up to 3 attempts to hit the gilli). The player or team with the highest total points wins.',
      ],
      winningTip:
          'Keep your eye on the gilli’s center after the flip and swing smoothly horizontally rather than rushing.',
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
      howToPlaySteps: [
        'Stack the 7 flat stones from largest at the bottom to smallest on top inside a chalk circle.',
        'Divide into two equal teams: the Seekers (hitters) and the Defenders (fielders).',
        'A Seeker stands behind the throwing line and rolls or throws the ball to knock the stone pile down (up to 3 tries).',
        'Once the stones scatter, the Seekers rush to restack all 7 stones while calling "Lagori!" upon finishing.',
        'Meanwhile, Defenders pass the ball and try to tag Seekers below the waist (never at the face) to eliminate them.',
        'If Seekers complete the stack before everyone is out, they win the round. If Defenders get all Seekers out first, Defenders score and teams swap.',
      ],
      winningTip:
          'Assign fast teammates to draw the defenders’ throws while two calm builders restack the stones together.',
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
      howToPlaySteps: [
        'Securely hang an earthen clay pot from an overhead rope frame at a safe, reachable striking height.',
        'Ensure spectators stand well outside the swing radius for safety.',
        'Blindfold the player, hand them the smooth wooden pole, and gently spin them around 2–3 times.',
        'The player walks carefully toward the pot relying solely on listening and spatial memory.',
        'They may take up to 3 controlled overhead or side swings to try to break the pot.',
        'The participant who successfully cracks or breaks the suspended pot wins the round and celebration prize.',
      ],
      winningTip:
          'Take slow measured steps and pause briefly to locate the exact direction before committing to a swing.',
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
      howToPlaySteps: [
        'Place each player’s token before square 1 at the bottom-left start of the board.',
        'Take turns rolling the dice (in traditional rules, roll a 1 to enter the board).',
        'Move your token forward following the numbered zig-zag path across the grid.',
        'If your token lands at the base of a ladder, climb straight up to the higher square at its top.',
        'If your token lands on a snake’s head, slide down to the square at the end of its tail.',
        'The first player to reach the final square (Paramapadham / top goal) by an exact roll wins.',
      ],
      winningTip:
          'Enjoy the storytelling on each virtue ladder and vice snake — every turn teaches a playful life lesson.',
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
      howToPlaySteps: [
        'Each player takes a set of matching tokens and places them in their home arm of the cross-board.',
        'Roll both rectangular daya dice together on a mat or tray. Rolling 1 ("tayam"), 5, 6, or 12 grants an extra bonus roll.',
        'You must roll a 1 (tayam) to bring each new token onto the starting square of the board.',
        'Move your active tokens forward along the marked path toward the central destination square.',
        'If you land on an opponent’s lone token outside a crossed safe square, capture it — sending it back home and earning a turn.',
        'The first player to guide all of their tokens safely into the center home wins.',
      ],
      winningTip:
          'Park vulnerable tokens on crossed safe squares whenever possible while chasing lone opponents behind you.',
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
      howToPlaySteps: [
        'Draw a clear circle on flat, open ground to mark the spinning arena.',
        'Hold the top upside down and wrap the cotton cord tightly around the body starting from the iron tip upward.',
        'Pinch the loose end of the cord around your finger and grip the top firmly with the rounded crown in your palm.',
        'Throw the top smoothly downward toward the ground while pulling your wrist back quickly so the cord unwinds.',
        'Watch it spin upright inside the circle — for extra points, scoop it onto your palm while it keeps spinning.',
        'In knockout mode, aim your launch to nudge rival tops outside the circle. The longest or last spinning top inside wins.',
      ],
      winningTip:
          'Keep every coil snug without overlapping so the top releases straight and spins much longer.',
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
      howToPlaySteps: [
        'Choose a balanced bamboo staff sized roughly to your forehead height and clear an open training area.',
        'Begin with a respectful greeting stance (vanakkam) and warm up wrists, shoulders, and ankles.',
        'Adopt a grounded stance with knees slightly bent and grip the staff evenly near its center.',
        'Practice basic figure-eight forward and backward rotations ("Veechu") keeping elbows relaxed and fluid.',
        'Coordinate rhythmic footwork steps ("Kaaladi") forward, backward, and diagonally while controlling the spin.',
        'Progress to partner choreography or light touch-scoring bouts under supervision, emphasizing balance, speed, and respect.',
      ],
      winningTip:
          'Start slowly focusing on smooth wrist circles and grounded footwork — speed naturally follows control.',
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
