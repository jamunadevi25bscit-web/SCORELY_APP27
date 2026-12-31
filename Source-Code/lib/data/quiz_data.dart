/// Represents a single multiple-choice question in the SCORELY Heritage Quiz.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.gameId,
    required this.gameName,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String gameId;
  final String gameName;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// Curated offline quiz covering all 10 traditional Indian games.
abstract final class QuizData {
  static const List<QuizQuestion> questions = [
    QuizQuestion(
      id: 'q1_pallanguzhi',
      gameId: 'pallanguzhi',
      gameName: 'Pallanguzhi',
      question:
          'How many playing pits are typically carved on a traditional Pallanguzhi board?',
      options: ['8 pits', '10 pits', '14 pits', '20 pits'],
      correctIndex: 2,
      explanation:
          'A classic Pallanguzhi board has 14 pits (7 facing each player) plus 2 storehouse cups for captured seeds or shells.',
    ),
    QuizQuestion(
      id: 'q2_kabaddi',
      gameId: 'kabaddi',
      gameName: 'Kabaddi',
      question:
          'What must a Kabaddi raider do continuously while crossing into the opponent’s half?',
      options: [
        'Bounce a soft ball',
        'Chant "Kabaddi" in one breath',
        'Hop on one foot',
        'Carry a wooden stick',
      ],
      correctIndex: 1,
      explanation:
          'A raider must hold a continuous, audible "Kabaddi" chant without pausing for breath until returning safely to their own half.',
    ),
    QuizQuestion(
      id: 'q3_kho_kho',
      gameId: 'kho_kho',
      gameName: 'Kho-Kho',
      question:
          'How does an active chaser pass the pursuit to a seated teammate in Kho-Kho?',
      options: [
        'Toss a handkerchief to them',
        'Tap their back and shout "Kho!"',
        'Run around both poles twice',
        'Wave a green flag',
      ],
      correctIndex: 1,
      explanation:
          'To switch the chase, the active chaser firmly taps a kneeling teammate’s back and shouts "Kho!" before sitting down in their square.',
    ),
    QuizQuestion(
      id: 'q4_gilli_danda',
      gameId: 'gilli_danda',
      gameName: 'Gilli Danda',
      question:
          'In Gilli Danda, how is a successful strike’s distance traditionally measured for points?',
      options: [
        'In steps of the fielder',
        'In lengths of the wooden danda',
        'By counting claps',
        'With a stopwatch',
      ],
      correctIndex: 1,
      explanation:
          'Distance is measured from the launch circle to where the gilli stops using whole lengths of the wooden danda stick.',
    ),
    QuizQuestion(
      id: 'q5_lagori',
      gameId: 'lagori',
      gameName: 'Lagori',
      question:
          'How many flat stones are stacked in the center circle at the start of Lagori?',
      options: ['5 stones', '6 stones', '7 stones', '9 stones'],
      correctIndex: 2,
      explanation:
          'Lagori is famously called "Seven Stones" (or Pithoo / Ezhu Kallu) because seven flat stones are stacked from largest to smallest.',
    ),
    QuizQuestion(
      id: 'q6_uriyadi',
      gameId: 'uriyadi',
      gameName: 'Uriyadi',
      question:
          'Which Tamil Nadu festival is most famously associated with the blindfolded pot-breaking game Uriyadi?',
      options: [
        'Krishna Jayanthi (Gokulashtami)',
        'Diwali',
        'Onam',
        'Holi',
      ],
      correctIndex: 0,
      explanation:
          'Uriyadi is celebrated vibrantly during Krishna Jayanthi and village fairs, recalling young Krishna’s love for butter hung in earthen pots.',
    ),
    QuizQuestion(
      id: 'q7_paramapadham',
      gameId: 'paramapadham',
      gameName: 'Paramapadham',
      question:
          'Which globally popular board game evolved from ancient India’s Paramapadham (Moksha Patam)?',
      options: ['Checkers', 'Snakes and Ladders', 'Dominoes', 'Connect Four'],
      correctIndex: 1,
      explanation:
          'Paramapadham is the classical ancestor of Snakes and Ladders, originally teaching moral lessons through ladders of virtue and snakes of pitfalls.',
    ),
    QuizQuestion(
      id: 'q8_dayakattai',
      gameId: 'dayakattai',
      gameName: 'Dayakattai',
      question:
          'What shape are traditional Dayakattai ("daya") dice made of brass or wood?',
      options: [
        'Round spheres',
        'Triangular pyramids',
        'Long rectangular rods',
        'Flat octagonal coins',
      ],
      correctIndex: 2,
      explanation:
          'Traditional Dayakattai uses paired rectangular brass or wooden dice rolled together, giving distinctive throws like "tayam" (1).',
    ),
    QuizQuestion(
      id: 'q9_bambaram',
      gameId: 'bambaram',
      gameName: 'Bambaram',
      question:
          'What traditional item is wound tightly around a wooden Bambaram top to launch it?',
      options: [
        'A thick cotton cord',
        'A metal spring',
        'A rubber band',
        'A bamboo hoop',
      ],
      correctIndex: 0,
      explanation:
          'A thick twisted cotton launch cord is wrapped snugly from the iron tip upward and pulled back quickly to spin the top upright.',
    ),
    QuizQuestion(
      id: 'q10_silambam',
      gameId: 'silambam',
      gameName: 'Silambam',
      question:
          'What primary traditional weapon is used in the ancient Tamil martial art Silambam?',
      options: [
        'Wooden shield',
        'Seasoned bamboo staff',
        'Curved bow',
        'Bronze disc',
      ],
      correctIndex: 1,
      explanation:
          'Silambam uses a seasoned bamboo staff sized roughly to forehead height, named after the rhythmic "silambal" sound of its swirling spins.',
    ),
  ];
}
