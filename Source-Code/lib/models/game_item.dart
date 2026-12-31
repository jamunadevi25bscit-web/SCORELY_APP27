import 'package:material_ui/material_ui.dart';

/// Immutable representation of a traditional Indian game in SCORELY.
class GameItem {
  const GameItem({
    required this.id,
    required this.name,
    required this.region,
    required this.category,
    required this.players,
    required this.duration,
    required this.difficulty,
    required this.tagline,
    required this.description,
    required this.accentColor,
    required this.icon,
    this.imageAsset,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String region;
  final String category;
  final String players;
  final String duration;
  final String difficulty;
  final String tagline;
  final String description;
  final Color accentColor;
  final IconData icon;
  final String? imageAsset;
  final bool isFeatured;
}
