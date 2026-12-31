/// One tappable scoring rule button in the interactive score calculator.
class ScoreActionPreset {
  const ScoreActionPreset({
    required this.label,
    required this.points,
    this.shortTag,
  });

  final String label;
  final int points;
  final String? shortTag;

  String get formattedPoints => points >= 0 ? '+$points' : '$points';
}

/// Defines a clearly structured numeric scoring system for a traditional game.
class CalculatorGameConfig {
  const CalculatorGameConfig({
    required this.gameId,
    required this.gameName,
    required this.unitLabel,
    required this.defaultSideA,
    required this.defaultSideB,
    required this.actions,
    this.allowNegative = false,
  });

  final String gameId;
  final String gameName;
  final String unitLabel;
  final String defaultSideA;
  final String defaultSideB;
  final List<ScoreActionPreset> actions;
  final bool allowNegative;
}

/// Clearly defined numeric scoring presets for interactive calculation.
abstract final class ScoreCalculatorPresets {
  static const List<CalculatorGameConfig> all = [
    CalculatorGameConfig(
      gameId: 'kabaddi',
      gameName: 'Kabaddi',
      unitLabel: 'pts',
      defaultSideA: 'Team A',
      defaultSideB: 'Team B',
      actions: [
        ScoreActionPreset(label: 'Touch', points: 1),
        ScoreActionPreset(label: 'Bonus', points: 1),
        ScoreActionPreset(label: 'Tackle', points: 1),
        ScoreActionPreset(label: 'Super Tackle', points: 2),
        ScoreActionPreset(label: 'All-Out', points: 2),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'pallanguzhi',
      gameName: 'Pallanguzhi',
      unitLabel: 'seeds',
      defaultSideA: 'Player 1',
      defaultSideB: 'Player 2',
      actions: [
        ScoreActionPreset(label: 'Seed', points: 1),
        ScoreActionPreset(label: 'Pasu Bonus', points: 4),
        ScoreActionPreset(label: 'Scoop', points: 5),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'kho_kho',
      gameName: 'Kho-Kho',
      unitLabel: 'pts',
      defaultSideA: 'Team A',
      defaultSideB: 'Team B',
      actions: [
        ScoreActionPreset(label: 'Tag Out', points: 1),
        ScoreActionPreset(label: 'Boundary Out', points: 1),
        ScoreActionPreset(label: 'Streak', points: 3),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'gilli_danda',
      gameName: 'Gilli Danda',
      unitLabel: 'dandas',
      defaultSideA: 'Player 1',
      defaultSideB: 'Player 2',
      actions: [
        ScoreActionPreset(label: 'Length', points: 1),
        ScoreActionPreset(label: 'Double Hit', points: 2),
        ScoreActionPreset(label: 'Long Hit', points: 5),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'lagori',
      gameName: 'Lagori',
      unitLabel: 'pts',
      defaultSideA: 'Team A',
      defaultSideB: 'Team B',
      actions: [
        ScoreActionPreset(label: 'Rebuild Round', points: 1),
        ScoreActionPreset(label: 'All-Out Defense', points: 1),
        ScoreActionPreset(label: 'Full Stack Bonus', points: 7),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'uriyadi',
      gameName: 'Uriyadi',
      unitLabel: 'pts',
      defaultSideA: 'Player 1',
      defaultSideB: 'Player 2',
      actions: [
        ScoreActionPreset(label: '1st Swing', points: 10),
        ScoreActionPreset(label: '2nd Swing', points: 7),
        ScoreActionPreset(label: '3rd Swing', points: 5),
        ScoreActionPreset(label: 'Partial Crack', points: 2),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'bambaram',
      gameName: 'Bambaram',
      unitLabel: 'pts',
      defaultSideA: 'Player 1',
      defaultSideB: 'Player 2',
      actions: [
        ScoreActionPreset(label: 'Spin Sec', points: 1),
        ScoreActionPreset(label: 'Knockout', points: 3),
        ScoreActionPreset(label: 'Palm Lift', points: 5),
        ScoreActionPreset(label: 'Spin Block', points: 5),
      ],
    ),
    CalculatorGameConfig(
      gameId: 'silambam',
      gameName: 'Silambam',
      unitLabel: 'pts',
      defaultSideA: 'Player 1',
      defaultSideB: 'Player 2',
      allowNegative: false,
      actions: [
        ScoreActionPreset(label: 'Valid Touch', points: 1),
        ScoreActionPreset(label: 'Headgear', points: 2),
        ScoreActionPreset(label: 'Safety Foul', points: -1),
      ],
    ),
  ];

  static CalculatorGameConfig byIdOrDefault(String? gameId) {
    if (gameId == null) return all.first;
    return all.firstWhere(
      (c) => c.gameId == gameId,
      orElse: () => all.first,
    );
  }
}
