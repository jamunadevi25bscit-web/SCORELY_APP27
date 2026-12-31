import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_icons.dart';
import '../data/quiz_data.dart';

/// Interactive multiple-choice quiz testing knowledge of traditional Indian games.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<String> _optionLabels = ['A', 'B', 'C', 'D'];

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _isCompleted = false;
  final Map<int, int> _answers = <int, int>{};

  QuizQuestion get _currentQuestion => QuizData.questions[_currentIndex];

  void _selectOption(int index) {
    if (_selectedOptionIndex != null) return;
    setState(() {
      _selectedOptionIndex = index;
      _answers[_currentIndex] = index;
      if (index == _currentQuestion.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 >= QuizData.questions.length) {
      setState(() => _isCompleted = true);
    } else {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
      });
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOptionIndex = null;
      _isCompleted = false;
      _answers.clear();
    });
  }

  String _resultTitle(int score, int total) {
    final ratio = score / total;
    if (ratio == 1.0) return 'Heritage Master!';
    if (ratio >= 0.8) return 'Outstanding Knowledge!';
    if (ratio >= 0.6) return 'Well Played!';
    if (ratio >= 0.4) return 'Good Effort!';
    return 'Keep Exploring!';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final total = QuizData.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Games Quiz'),
        actions: [
          if (_currentIndex > 0 || _selectedOptionIndex != null || _isCompleted)
            IconButton(
              tooltip: 'Restart quiz',
              icon: const Icon(AppIcons.refresh),
              onPressed: _restartQuiz,
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: _isCompleted
          ? _buildResultsView(colorScheme, textTheme, total)
          : _buildQuestionView(colorScheme, textTheme, total),
    );
  }

  Widget _buildQuestionView(
    ColorScheme colorScheme,
    TextTheme textTheme,
    int total,
  ) {
    final question = _currentQuestion;
    final answered = _selectedOptionIndex != null;
    final isCorrect =
        answered && _selectedOptionIndex == question.correctIndex;
    final progress = (_currentIndex + (answered ? 1 : 0)) / total;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        // Progress & live score bar
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of $total',
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Row(
                mainAxisSize: .min,
                children: [
                  Icon(
                    AppIcons.trophy,
                    size: 15,
                    color: colorScheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Score: $_score',
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: colorScheme.surfaceContainerHigh,
            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
          ),
        ),
        const SizedBox(height: 18),

        // Question card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.brown, AppColors.orange],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.creamCard.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  question.gameName,
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.creamCard,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                question.question,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.creamCard,
                  fontWeight: FontWeight.w700,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 4 Answer Option Cards
        ...List.generate(question.options.length, (index) {
          final isSelected = _selectedOptionIndex == index;
          final isOptionCorrect = index == question.correctIndex;

          Color? tileColor;
          Color borderColor = colorScheme.outlineVariant;
          Color badgeColor = colorScheme.surfaceContainer;
          Color badgeTextColor = colorScheme.tertiary;
          IconData? statusIcon;

          if (answered) {
            if (isOptionCorrect) {
              tileColor = colorScheme.secondaryContainer;
              borderColor = colorScheme.secondary;
              badgeColor = colorScheme.secondary;
              badgeTextColor = AppColors.creamCard;
              statusIcon = AppIcons.check;
            } else if (isSelected) {
              tileColor = colorScheme.errorContainer;
              borderColor = colorScheme.error;
              badgeColor = colorScheme.error;
              badgeTextColor = AppColors.creamCard;
              statusIcon = AppIcons.wrong;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              clipBehavior: Clip.antiAlias,
              color: tileColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: borderColor,
                  width: answered && (isOptionCorrect || isSelected) ? 1.8 : 1,
                ),
              ),
              child: InkWell(
                onTap: answered ? null : () => _selectOption(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _optionLabels[index],
                          style: textTheme.labelLarge?.copyWith(
                            color: badgeTextColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          question.options[index],
                          style: textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      if (statusIcon != null) ...[
                        const SizedBox(width: 8),
                        Icon(
                          statusIcon,
                          size: 22,
                          color: isOptionCorrect
                              ? colorScheme.secondary
                              : colorScheme.error,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        }),

        // Feedback & explanation after answering
        if (answered) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isCorrect
                  ? colorScheme.secondaryContainer.withValues(alpha: 0.65)
                  : colorScheme.primaryContainer.withValues(alpha: 0.65),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Icon(
                      isCorrect ? AppIcons.check : AppIcons.lightbulb,
                      size: 18,
                      color: isCorrect
                          ? colorScheme.secondary
                          : colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isCorrect ? 'Correct!' : 'Not quite — learn more:',
                      style: textTheme.titleSmall?.copyWith(
                        color: isCorrect
                            ? colorScheme.onSecondaryContainer
                            : colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  question.explanation,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _nextQuestion,
              icon: Icon(
                _currentIndex + 1 >= total
                    ? AppIcons.trophy
                    : AppIcons.arrowForward,
              ),
              label: Text(
                _currentIndex + 1 >= total ? 'See Results' : 'Next Question',
              ),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResultsView(
    ColorScheme colorScheme,
    TextTheme textTheme,
    int total,
  ) {
    final percent = ((_score / total) * 100).round();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.green, AppColors.orange],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.creamCard.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  AppIcons.trophy,
                  size: 46,
                  color: AppColors.creamCard,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                _resultTitle(_score, total),
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.creamCard,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$_score / $total',
                style: textTheme.displayLarge?.copyWith(
                  color: AppColors.creamCard,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$percent% accuracy across traditional Indian games',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.cream.withValues(alpha: 0.94),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _restartQuiz,
            icon: const Icon(AppIcons.refresh),
            label: const Text('Play Again'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Answer Review',
          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        ...List.generate(QuizData.questions.length, (index) {
          final q = QuizData.questions[index];
          final picked = _answers[index];
          final right = picked == q.correctIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                leading: Icon(
                  right ? AppIcons.check : AppIcons.wrong,
                  color: right ? colorScheme.secondary : colorScheme.error,
                ),
                title: Text(
                  '${index + 1}. ${q.gameName}',
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  'Answer: ${q.options[q.correctIndex]}',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
