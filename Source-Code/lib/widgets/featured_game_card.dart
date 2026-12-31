import 'package:material_ui/material_ui.dart';

import '../models/game_item.dart';
import 'game_card.dart';

/// Horizontal carousel wrapper around [GameCard] for featured Home games.
class FeaturedGameCard extends StatelessWidget {
  const FeaturedGameCard({
    super.key,
    required this.game,
    required this.onTap,
    this.width = 236,
  });

  final GameItem game;
  final VoidCallback onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: GameCard(
        game: game,
        onExplore: onTap,
        compact: true,
      ),
    );
  }
}
