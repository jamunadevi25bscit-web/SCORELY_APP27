import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/score_calculator_presets.dart';

class _ScoreEvent {
  const _ScoreEvent({
    required this.isSideA,
    required this.label,
    required this.delta,
  });

  final bool isSideA;
  final String label;
  final int delta;
}

class _SavedCalculation {
  const _SavedCalculation({
    required this.gameName,
    required this.sideA,
    required this.scoreA,
    required this.sideB,
    required this.scoreB,
    required this.unit,
  });

  final String gameName;
  final String sideA;
  final int scoreA;
  final String sideB;
  final int scoreB;
  final String unit;

  String get winnerLabel {
    if (scoreA == scoreB) return 'Tie';
    return scoreA > scoreB ? '$sideA wins' : '$sideB wins';
  }
}

/// Interactive score calculator supporting traditional Indian games with
/// clearly defined numeric scoring systems.
class ScoreCalculatorScreen extends StatefulWidget {
  const ScoreCalculatorScreen({
    super.key,
    this.initialGameId,
  });

  final String? initialGameId;

  @override
  State<ScoreCalculatorScreen> createState() => _ScoreCalculatorScreenState();
}

class _ScoreCalculatorScreenState extends State<ScoreCalculatorScreen> {
  late CalculatorGameConfig _activeConfig;
  late String _sideAName;
  late String _sideBName;
  int _scoreA = 0;
  int _scoreB = 0;
  final List<_ScoreEvent> _events = [];
  final List<_SavedCalculation> _savedResults = [];

  @override
  void initState() {
    super.initState();
    _activeConfig = ScoreCalculatorPresets.byIdOrDefault(widget.initialGameId);
    _sideAName = _activeConfig.defaultSideA;
    _sideBName = _activeConfig.defaultSideB;
  }

  void _selectGame(CalculatorGameConfig config) {
    if (config.gameId == _activeConfig.gameId) return;
    setState(() {
      _activeConfig = config;
      _sideAName = config.defaultSideA;
      _sideBName = config.defaultSideB;
      _scoreA = 0;
      _scoreB = 0;
      _events.clear();
    });
  }

  void _applyAction(bool isSideA, ScoreActionPreset action) {
    setState(() {
      final current = isSideA ? _scoreA : _scoreB;
      final next = current + action.points;
      final clamped =
          !_activeConfig.allowNegative && next < 0 ? 0 : next;
      final appliedDelta = clamped - current;

      if (isSideA) {
        _scoreA = clamped;
      } else {
        _scoreB = clamped;
      }
      _events.insert(
        0,
        _ScoreEvent(
          isSideA: isSideA,
          label: action.label,
          delta: appliedDelta,
        ),
      );
    });
  }

  void _undoLast() {
    if (_events.isEmpty) return;
    setState(() {
      final last = _events.removeAt(0);
      if (last.isSideA) {
        _scoreA = (_scoreA - last.delta).clamp(0, 99999);
      } else {
        _scoreB = (_scoreB - last.delta).clamp(0, 99999);
      }
    });
  }

  void _resetScores() {
    setState(() {
      _scoreA = 0;
      _scoreB = 0;
      _events.clear();
    });
  }

  void _saveCalculation() {
    if (_scoreA == 0 && _scoreB == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add at least one point before saving a result.'),
        ),
      );
      return;
    }

    final result = _SavedCalculation(
      gameName: _activeConfig.gameName,
      sideA: _sideAName,
      scoreA: _scoreA,
      sideB: _sideBName,
      scoreB: _scoreB,
      unit: _activeConfig.unitLabel,
    );

    setState(() {
      _savedResults.insert(0, result);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Saved: ${result.gameName} — ${result.sideA} ${result.scoreA} vs ${result.sideB} ${result.scoreB} (${result.winnerLabel})',
        ),
      ),
    );
  }

  Future<void> _renameSide(bool isSideA) async {
    final controller = TextEditingController(
      text: isSideA ? _sideAName : _sideBName,
    );
    final updated = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(isSideA ? 'Rename First Side' : 'Rename Second Side'),
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLength: 18,
            decoration: const InputDecoration(
              hintText: 'Enter team or player name',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.of(dialogContext).pop(controller.text.trim()),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
    controller.dispose();

    if (updated != null && updated.isNotEmpty) {
      setState(() {
        if (isSideA) {
          _sideAName = updated;
        } else {
          _sideBName = updated;
        }
      });
    }
  }

  String get _leaderStatus {
    if (_scoreA == _scoreB) {
      return _scoreA == 0 ? 'Match ready — tap a rule below' : 'Scores are tied';
    }
    final margin = (_scoreA - _scoreB).abs();
    final leader = _scoreA > _scoreB ? _sideAName : _sideBName;
    return '$leader leads by +$margin ${_activeConfig.unitLabel}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Score Calculator'),
        actions: [
          if (_events.isNotEmpty)
            IconButton(
              tooltip: 'Undo last score',
              icon: const Icon(Icons.undo_rounded),
              onPressed: _undoLast,
            ),
          if (_scoreA != 0 || _scoreB != 0 || _events.isNotEmpty)
            IconButton(
              tooltip: 'Reset scores',
              icon: const Icon(AppIcons.refresh),
              onPressed: _resetScores,
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // Game selector strip
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: ScoreCalculatorPresets.all.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final config = ScoreCalculatorPresets.all[index];
                return ChoiceChip(
                  label: Text(config.gameName),
                  selected: config.gameId == _activeConfig.gameId,
                  onSelected: (_) => _selectGame(config),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // Live Scoreboard Banner
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.orange, AppColors.brown],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                Text(
                  _activeConfig.gameName.toUpperCase(),
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.cream.withValues(alpha: 0.9),
                    letterSpacing: 1.6,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _ScoreDisplaySide(
                        name: _sideAName,
                        score: _scoreA,
                        unit: _activeConfig.unitLabel,
                        isLeading: _scoreA > _scoreB,
                        onRename: () => _renameSide(true),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'VS',
                        style: textTheme.titleSmall?.copyWith(
                          color: AppColors.cream.withValues(alpha: 0.78),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Expanded(
                      child: _ScoreDisplaySide(
                        name: _sideBName,
                        score: _scoreB,
                        unit: _activeConfig.unitLabel,
                        isLeading: _scoreB > _scoreA,
                        onRename: () => _renameSide(false),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.creamCard.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    _leaderStatus,
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.creamCard,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Scoring Controls for Side A & Side B
          _SideControlsCard(
            key: const ValueKey('side_a_controls'),
            sideName: _sideAName,
            accentColor: colorScheme.primary,
            actions: _activeConfig.actions,
            onAction: (action) => _applyAction(true, action),
          ),
          const SizedBox(height: 12),
          _SideControlsCard(
            key: const ValueKey('side_b_controls'),
            sideName: _sideBName,
            accentColor: colorScheme.secondary,
            actions: _activeConfig.actions,
            onAction: (action) => _applyAction(false, action),
          ),
          const SizedBox(height: 16),

          // Primary Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _events.isEmpty ? null : _undoLast,
                  icon: const Icon(Icons.undo_rounded),
                  label: const Text('Undo Last'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _saveCalculation,
                  icon: const Icon(AppIcons.check),
                  label: const Text('Save Result'),
                ),
              ),
            ],
          ),

          // Recent Score Events
          if (_events.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Recent Actions (${_events.length})',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: _events.take(5).map((event) {
                    final side = event.isSideA ? _sideAName : _sideBName;
                    final deltaText = event.delta >= 0
                        ? '+${event.delta}'
                        : '${event.delta}';
                    return ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 14,
                        backgroundColor: event.isSideA
                            ? colorScheme.primaryContainer
                            : colorScheme.secondaryContainer,
                        child: Text(
                          deltaText,
                          style: textTheme.labelSmall?.copyWith(
                            color: event.isSideA
                                ? colorScheme.onPrimaryContainer
                                : colorScheme.onSecondaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      title: Text('$side · ${event.label}'),
                    );
                  }).toList(growable: false),
                ),
              ),
            ),
          ],

          // Saved Calculation Results
          if (_savedResults.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Saved Results (${_savedResults.length})',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            ..._savedResults.map((result) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: Icon(
                      AppIcons.winning,
                      color: colorScheme.secondary,
                    ),
                    title: Text(
                      '${result.gameName}: ${result.sideA} ${result.scoreA} – ${result.scoreB} ${result.sideB}',
                      style: textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    subtitle: Text('${result.winnerLabel} (${result.unit})'),
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }
}

class _ScoreDisplaySide extends StatelessWidget {
  const _ScoreDisplaySide({
    required this.name,
    required this.score,
    required this.unit,
    required this.isLeading,
    required this.onRename,
  });

  final String name;
  final int score;
  final String unit;
  final bool isLeading;
  final VoidCallback onRename;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onRename,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.creamCard.withValues(alpha: isLeading ? 0.22 : 0.10),
          borderRadius: BorderRadius.circular(14),
          border: isLeading
              ? Border.all(color: AppColors.creamCard, width: 1.5)
              : null,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.creamCard,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.edit_rounded,
                  size: 13,
                  color: AppColors.cream.withValues(alpha: 0.8),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '$score',
              style: textTheme.displayMedium?.copyWith(
                color: AppColors.creamCard,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              unit,
              style: textTheme.labelSmall?.copyWith(
                color: AppColors.cream.withValues(alpha: 0.88),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SideControlsCard extends StatelessWidget {
  const _SideControlsCard({
    super.key,
    required this.sideName,
    required this.accentColor,
    required this.actions,
    required this.onAction,
  });

  final String sideName;
  final Color accentColor;
  final List<ScoreActionPreset> actions;
  final ValueChanged<ScoreActionPreset> onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: accentColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  sideName,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: actions.map((action) {
                final isNegative = action.points < 0;
                return ActionChip(
                  avatar: CircleAvatar(
                    backgroundColor: isNegative
                        ? AppColors.errorLight
                        : accentColor,
                    child: Text(
                      action.formattedPoints,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.creamCard,
                      ),
                    ),
                  ),
                  label: Text(action.label),
                  onPressed: () => onAction(action),
                );
              }).toList(growable: false),
            ),
          ],
        ),
      ),
    );
  }
}
