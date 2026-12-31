import 'package:material_ui/material_ui.dart';

/// Primary play setting used for Indoor / Outdoor filtering.
enum PlayEnvironment {
  indoor('Indoor'),
  outdoor('Outdoor');

  const PlayEnvironment(this.label);
  final String label;
}

/// Structured explanation of how points are earned and matches are won.
class ScoringGuide {
  const ScoringGuide({
    required this.methodTitle,
    required this.summary,
    required this.pointBreakdown,
    required this.exampleCalculation,
    required this.winningCondition,
  });

  final String methodTitle;
  final String summary;
  final List<String> pointBreakdown;
  final String exampleCalculation;
  final String winningCondition;
}

/// Immutable representation of a traditional Indian game in SCORELY.
class GameItem {
  const GameItem({
    required this.id,
    required this.name,
    required this.region,
    required this.origin,
    required this.category,
    required this.players,
    required this.duration,
    required this.difficulty,
    required this.tagline,
    required this.description,
    required this.history,
    required this.materials,
    required this.howToPlaySteps,
    required this.winningTip,
    required this.rules,
    required this.foulsAndPenalties,
    required this.scoring,
    required this.environment,
    required this.accentColor,
    required this.icon,
    this.imageAsset,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String region;
  final String origin;
  final String category;
  final String players;
  final String duration;
  final String difficulty;
  final String tagline;
  final String description;
  final String history;
  final List<String> materials;
  final List<String> howToPlaySteps;
  final String winningTip;
  final List<String> rules;
  final List<String> foulsAndPenalties;
  final ScoringGuide scoring;
  final PlayEnvironment environment;
  final Color accentColor;
  final IconData icon;
  final String? imageAsset;
  final bool isFeatured;
}
