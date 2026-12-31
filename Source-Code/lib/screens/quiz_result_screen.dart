import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../models/quiz_result.dart';
import '../providers/app_state_provider.dart';
import 'quiz_screen.dart';

/// Displays automatically calculated quiz scores, correct answers,
/// total marks, final grade/status, detailed answer review, and restart option.
class QuizResultScreen extends StatelessWidget {
  const QuizResultScreen({
    super.key,
    required this.result,
    this.onRestart,
  });

  final QuizResult result;
  final VoidCallback? onRestart;

  void _restartQuiz(BuildContext context) {
    if (onRestart != null) {
      onRestart!();
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => const QuizScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final percentText = '${result.percentage.round()}%';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Result'),
        actions: [
          IconButton(
            tooltip: 'Restart quiz',
            icon: const Icon(AppIcons.refresh),
            onPressed: () => _restartQuiz(context),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 32),
        children: [
          // Final Result Hero Banner
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: result.isPassed
                    ? const [AppColors.green, AppColors.orange]
                    : const [AppColors.brown, AppColors.orange],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: (result.isPassed ? AppColors.green : AppColors.brown)
                      .withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.creamCard.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    'FINAL RESULT · ${result.status.toUpperCase()}',
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.creamCard,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: 82,
                  height: 82,
                  decoration: BoxDecoration(
                    color: AppColors.creamCard.withValues(alpha: 0.22),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.creamCard,
                      width: 2.5,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    result.grade,
                    style: textTheme.displaySmall?.copyWith(
                      color: AppColors.creamCard,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  result.title,
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.creamCard,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${result.earnedMarks} / ${result.totalMarks} Marks ($percentText)',
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.cream.withValues(alpha: 0.96),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Automatic Score Breakdown Grid
          Row(
            children: [
              Expanded(
                child: _ResultStatCard(
                  icon: AppIcons.check,
                  label: 'Correct Answers',
                  value: '${result.correctCount} / ${result.totalQuestions}',
                  color: colorScheme.secondary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ResultStatCard(
                  icon: AppIcons.wrong,
                  label: 'Wrong Answers',
                  value: '${result.wrongCount}',
                  color: colorScheme.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _ResultStatCard(
                  icon: AppIcons.trophy,
                  label: 'Total Marks',
                  value: '${result.earnedMarks} / ${result.totalMarks}',
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ResultStatCard(
                  icon: AppIcons.scoringMethod,
                  label: 'Accuracy',
                  value: percentText,
                  color: colorScheme.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Icon(
                    AppIcons.calculate,
                    size: 18,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Scoring formula: ${result.correctCount} correct × ${result.marksPerQuestion} marks = ${result.earnedMarks} marks',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Restart & Home Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                    context.read<AppStateProvider>().setSelectedIndex(0);
                  },
                  icon: const Icon(AppIcons.home),
                  label: const Text('Back Home'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _restartQuiz(context),
                  icon: const Icon(AppIcons.refresh),
                  label: const Text('Restart Quiz'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Detailed Answer Review
          Text(
            'Correct Answers & Review',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...List.generate(result.records.length, (index) {
            final record = result.records[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            record.isCorrect ? AppIcons.check : AppIcons.wrong,
                            size: 20,
                            color: record.isCorrect
                                ? colorScheme.secondary
                                : colorScheme.error,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Q${index + 1} · ${record.question.gameName}',
                              style: textTheme.titleSmall?.copyWith(
                                color: colorScheme.onSurface,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: record.isCorrect
                                  ? colorScheme.secondaryContainer
                                  : colorScheme.errorContainer,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              record.isCorrect
                                  ? '+${result.marksPerQuestion} pts'
                                  : '0 pts',
                              style: textTheme.labelSmall?.copyWith(
                                color: record.isCorrect
                                    ? colorScheme.onSecondaryContainer
                                    : colorScheme.onErrorContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        record.question.question,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (!record.isCorrect)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            'Your answer: ${record.selectedText}',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.error,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      Text(
                        'Correct answer: ${record.correctText}',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ResultStatCard extends StatelessWidget {
  const _ResultStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        child: Column(
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(height: 6),
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
