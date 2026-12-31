import '../data/quiz_data.dart';

/// Calculated outcome for a single answered quiz question.
class QuizAnswerRecord {
  const QuizAnswerRecord({
    required this.question,
    required this.selectedIndex,
  });

  final QuizQuestion question;
  final int selectedIndex;

  bool get isCorrect => selectedIndex == question.correctIndex;
  String get selectedText => question.options[selectedIndex];
  String get correctText => question.options[question.correctIndex];
}

/// Automatically computed summary of a completed traditional games quiz.
class QuizResult {
  const QuizResult({
    required this.records,
    required this.correctCount,
    required this.wrongCount,
    required this.marksPerQuestion,
    required this.earnedMarks,
    required this.totalMarks,
    required this.percentage,
    required this.grade,
    required this.title,
    required this.status,
  });

  static const int defaultMarksPerQuestion = 10;

  final List<QuizAnswerRecord> records;
  final int correctCount;
  final int wrongCount;
  final int marksPerQuestion;
  final int earnedMarks;
  final int totalMarks;
  final double percentage;
  final String grade;
  final String title;
  final String status;

  int get totalQuestions => records.length;
  bool get isPassed => percentage >= 50.0;

  /// Automatically calculates marks, accuracy, grade, and final result status.
  factory QuizResult.calculate({
    required List<QuizQuestion> questions,
    required Map<int, int> answers,
    int marksPerQuestion = defaultMarksPerQuestion,
  }) {
    final records = <QuizAnswerRecord>[];
    var correct = 0;

    for (var i = 0; i < questions.length; i++) {
      final picked = answers[i];
      if (picked == null) continue;
      final record = QuizAnswerRecord(
        question: questions[i],
        selectedIndex: picked,
      );
      records.add(record);
      if (record.isCorrect) {
        correct++;
      }
    }

    final totalQ = questions.length;
    final wrong = records.length - correct;
    final totalMarks = totalQ * marksPerQuestion;
    final earnedMarks = correct * marksPerQuestion;
    final percentage = totalQ == 0 ? 0.0 : (correct / totalQ) * 100.0;

    final String grade;
    final String title;
    final String status;

    if (percentage == 100.0) {
      grade = 'A+';
      title = 'Heritage Master!';
      status = 'Excellent';
    } else if (percentage >= 80.0) {
      grade = 'A';
      title = 'Outstanding Knowledge!';
      status = 'Passed';
    } else if (percentage >= 60.0) {
      grade = 'B';
      title = 'Well Played!';
      status = 'Passed';
    } else if (percentage >= 50.0) {
      grade = 'C';
      title = 'Good Effort!';
      status = 'Passed';
    } else {
      grade = 'D';
      title = 'Keep Exploring!';
      status = 'Try Again';
    }

    return QuizResult(
      records: records,
      correctCount: correct,
      wrongCount: wrong,
      marksPerQuestion: marksPerQuestion,
      earnedMarks: earnedMarks,
      totalMarks: totalMarks,
      percentage: percentage,
      grade: grade,
      title: title,
      status: status,
    );
  }
}
