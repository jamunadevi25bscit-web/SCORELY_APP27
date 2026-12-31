import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/seed_games.dart';
import '../models/game_item.dart';
import '../providers/app_state_provider.dart';
import '../widgets/game_artwork.dart';

/// Interactive step-by-step guide explaining how to play each traditional game.
class HowToPlayScreen extends StatefulWidget {
  const HowToPlayScreen({
    super.key,
    required this.game,
  });

  final GameItem game;

  @override
  State<HowToPlayScreen> createState() => _HowToPlayScreenState();
}

class _HowToPlayScreenState extends State<HowToPlayScreen> {
  late GameItem _activeGame;
  final Set<int> _completedSteps = <int>{};

  @override
  void initState() {
    super.initState();
    _activeGame = widget.game;
  }

  void _toggleStep(int index) {
    setState(() {
      if (!_completedSteps.remove(index)) {
        _completedSteps.add(index);
      }
    });
  }

  void _resetProgress() {
    setState(_completedSteps.clear);
  }

  void _selectGame(GameItem game) {
    if (game.id == _activeGame.id) return;
    setState(() {
      _activeGame = game;
      _completedSteps.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final steps = _activeGame.howToPlaySteps;
    final totalSteps = steps.length;
    final completedCount = _completedSteps.length;
    final progress = totalSteps == 0 ? 0.0 : completedCount / totalSteps;

    return Scaffold(
      appBar: AppBar(
        title: const Text('How to Play'),
        actions: [
          if (completedCount > 0)
            IconButton(
              tooltip: 'Reset checklist',
              icon: const Icon(AppIcons.refresh),
              onPressed: _resetProgress,
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // Horizontal game switcher so users can jump between all 10 guides
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: SeedGames.all.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final game = SeedGames.all[index];
                final isSelected = game.id == _activeGame.id;
                return ChoiceChip(
                  label: Text(game.name),
                  selected: isSelected,
                  onSelected: (_) => _selectGame(game),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // Hero game summary card with artwork
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Stack(
                  children: [
                    GameArtwork(game: _activeGame, height: 150),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColors.brownDark.withValues(alpha: 0.72),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 14,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            _activeGame.name,
                            style: textTheme.headlineSmall?.copyWith(
                              color: AppColors.creamCard,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${_activeGame.players} · ${_activeGame.duration} · ${_activeGame.difficulty}',
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.cream.withValues(alpha: 0.92),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            AppIcons.howToPlay,
                            size: 18,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Learning Progress',
                            style: textTheme.titleSmall?.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '$completedCount / $totalSteps steps',
                            style: textTheme.labelMedium?.copyWith(
                              color: completedCount == totalSteps
                                  ? colorScheme.secondary
                                  : colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 7,
                          backgroundColor: colorScheme.surfaceContainerHigh,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            completedCount == totalSteps
                                ? colorScheme.secondary
                                : colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Section Header
          Row(
            children: [
              Text(
                'Step-by-Step Guide',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                'Tap a step to check off',
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Step-by-step interactive timeline
          ...List.generate(steps.length, (index) {
            final isDone = _completedSteps.contains(index);
            final isLast = index == steps.length - 1;
            return _StepTimelineTile(
              stepNumber: index + 1,
              instruction: steps[index],
              isDone: isDone,
              isLast: isLast,
              accentColor: _activeGame.accentColor,
              onTap: () => _toggleStep(index),
            );
          }),

          const SizedBox(height: 8),

          // Winning tip callout
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: colorScheme.secondary.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              crossAxisAlignment: .start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colorScheme.secondary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    AppIcons.lightbulb,
                    size: 20,
                    color: AppColors.creamCard,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Pro Tip to Win',
                        style: textTheme.titleSmall?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _activeGame.winningTip,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Ready to play CTA
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
                context
                    .read<AppStateProvider>()
                    .openScoringForGame(_activeGame.id);
              },
              icon: const Icon(AppIcons.scoresSelected),
              label: Text('View ${_activeGame.name} Scoring'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepTimelineTile extends StatelessWidget {
  const _StepTimelineTile({
    required this.stepNumber,
    required this.instruction,
    required this.isDone,
    required this.isLast,
    required this.accentColor,
    required this.onTap,
  });

  final int stepNumber;
  final String instruction;
  final bool isDone;
  final bool isLast;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final badgeColor = isDone ? colorScheme.secondary : accentColor;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: .stretch,
        children: [
          // Timeline indicator column
          SizedBox(
            width: 36,
            child: Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: isDone
                      ? const Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: AppColors.creamCard,
                        )
                      : Text(
                          '$stepNumber',
                          style: textTheme.labelLarge?.copyWith(
                            color: AppColors.creamCard,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2.5,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: isDone
                            ? colorScheme.secondary.withValues(alpha: 0.45)
                            : colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Step content card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                color: isDone
                    ? colorScheme.secondaryContainer.withValues(alpha: 0.45)
                    : null,
                child: InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Step $stepNumber',
                              style: textTheme.labelMedium?.copyWith(
                                color: badgeColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            if (isDone)
                              Text(
                                'Done',
                                style: textTheme.labelSmall?.copyWith(
                                  color: colorScheme.secondary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          instruction,
                          style: textTheme.bodyMedium?.copyWith(
                            height: 1.45,
                            color: isDone
                                ? colorScheme.onSurfaceVariant
                                : colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
