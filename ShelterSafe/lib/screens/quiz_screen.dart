import 'package:flutter/material.dart';
import '../data/quiz_data.dart';
import '../models/app_models.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/illustrations.dart';

class QuizHubScreen extends StatelessWidget {
  const QuizHubScreen({super.key});

  IconData _iconForCategory(String cat) {
    switch (cat) {
      case 'Shelters':
        return Icons.home_work_rounded;
      case 'Flood':
        return Icons.water_rounded;
      case 'Earthquake':
        return Icons.public_rounded;
      case 'Cyclone':
        return Icons.cyclone_rounded;
      case 'Fire':
        return Icons.local_fire_department_rounded;
      case 'Landslide':
        return Icons.terrain_rounded;
      default:
        return Icons.all_inclusive_rounded;
    }
  }

  Color _colorForCategory(String cat) {
    switch (cat) {
      case 'Shelters':
        return AppColors.primary;
      case 'Flood':
        return AppColors.flood;
      case 'Earthquake':
        return AppColors.earthquake;
      case 'Cyclone':
        return AppColors.cyclone;
      case 'Fire':
        return AppColors.fire;
      case 'Landslide':
        return AppColors.landslide;
      default:
        return AppColors.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Quiz'),
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Score Summary Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primary, AppColors.primaryDark],
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.emoji_events_rounded,
                              color: Color(0xFFFFD166), size: 26),
                          SizedBox(width: 8),
                          Text(
                            'Your Quiz Stats',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          _StatBox(
                            label: 'Attempts',
                            value: '${appState.quizAttempts.length}',
                          ),
                          const SizedBox(width: 10),
                          _StatBox(
                            label: 'Correct',
                            value: '${appState.totalCorrectAnswers}',
                            accent: const Color(0xFF7AE5B1),
                          ),
                          const SizedBox(width: 10),
                          _StatBox(
                            label: 'Incorrect',
                            value: '${appState.totalIncorrectAnswers}',
                            accent: const Color(0xFFFFA599),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                const SectionHeader(title: 'Choose a Quiz'),
                const SizedBox(height: 10),

                ...QuizData.categories.map((cat) {
                  final qCount = QuizData.getQuestionsForCategory(cat).length;
                  final best = appState.getBestScorePercent(cat);
                  final color = _colorForCategory(cat);
                  final icon = _iconForCategory(cat);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => QuizPlayScreen(category: cat),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: color
                                      .withValues(alpha: isDark ? 0.24 : 0.13),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(icon, color: color, size: 24),
                              ),
                              const SizedBox(width: 13),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cat == 'All Topics'
                                          ? 'Full Safety Challenge'
                                          : '$cat Safety Quiz',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      '$qCount MCQ questions${best != null ? ' • Best: ${best.round()}%' : ''}',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: isDark
                                            ? AppColors.darkTextSecondary
                                            : AppColors.lightTextSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (best != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: (best >= 70
                                            ? AppColors.success
                                            : AppColors.warning)
                                        .withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '${best.round()}%',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12.5,
                                      color: best >= 70
                                          ? AppColors.success
                                          : AppColors.warning,
                                    ),
                                  ),
                                )
                              else
                                const Icon(Icons.play_arrow_rounded),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),

                if (appState.quizAttempts.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const SectionHeader(title: 'Recent Results'),
                  const SizedBox(height: 8),
                  ...appState.quizAttempts.take(5).map((attempt) {
                    final pct = attempt.percentage.round();
                    final passed = pct >= 60;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: (passed
                                    ? AppColors.success
                                    : AppColors.emergency)
                                .withValues(alpha: 0.14),
                            child: Text(
                              '$pct%',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: passed
                                    ? AppColors.success
                                    : AppColors.emergency,
                              ),
                            ),
                          ),
                          title: Text(
                            attempt.category,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            '${attempt.correctAnswers} correct • ${attempt.incorrectAnswers} incorrect • Total ${attempt.totalQuestions}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;

  const _StatBox({
    required this.label,
    required this.value,
    this.accent = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: accent,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuizPlayScreen extends StatefulWidget {
  final String category;

  const QuizPlayScreen({super.key, required this.category});

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen> {
  late List<QuizQuestion> _questions;
  int _currentIndex = 0;
  final Map<int, int> _selectedAnswers = {};
  bool _finished = false;
  bool _recorded = false;

  @override
  void initState() {
    super.initState();
    _questions = QuizData.getQuestionsForCategory(widget.category);
  }

  int get _correctCount {
    var count = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_selectedAnswers[i] == _questions[i].correctIndex) count++;
    }
    return count;
  }

  int get _incorrectCount => _questions.length - _correctCount;

  Future<void> _finishQuiz() async {
    setState(() => _finished = true);
    if (!_recorded) {
      _recorded = true;
      final attempt = QuizAttempt(
        id: 'qa_${DateTime.now().millisecondsSinceEpoch}',
        category: widget.category,
        totalQuestions: _questions.length,
        correctAnswers: _correctCount,
        incorrectAnswers: _incorrectCount,
        completedAt: DateTime.now(),
      );
      await AppStateScope.of(context).recordQuizAttempt(attempt);
    }
  }

  void _retryQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedAnswers.clear();
      _finished = false;
      _recorded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('${widget.category} Quiz')),
        body: const Center(child: Text('No questions available for this topic.')),
      );
    }

    if (_finished) {
      final correct = _correctCount;
      final incorrect = _incorrectCount;
      final total = _questions.length;
      final pct = ((correct / total) * 100).round();
      final passed = pct >= 60;

      return Scaffold(
        appBar: AppBar(
          title: const Text('Quiz Results'),
        ),
        body: SafeArea(
          child: ResponsiveContainer(
            maxWidth: 720,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: passed
                            ? [AppColors.success, const Color(0xFF136841)]
                            : [AppColors.warning, const Color(0xFFA85E0A)],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          passed
                              ? Icons.workspace_premium_rounded
                              : Icons.replay_circle_filled_rounded,
                          color: Colors.white,
                          size: 56,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          passed ? 'Safety Ready!' : 'Keep Practicing!',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${widget.category} • Score: $correct / $total ($pct%)',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.92),
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            _StatBox(
                              label: 'Total Score',
                              value: '$pct%',
                            ),
                            const SizedBox(width: 10),
                            _StatBox(
                              label: 'Correct',
                              value: '$correct',
                              accent: const Color(0xFFB5FFDA),
                            ),
                            const SizedBox(width: 10),
                            _StatBox(
                              label: 'Incorrect',
                              value: '$incorrect',
                              accent: const Color(0xFFFFC1B8),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _retryQuiz,
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Retry Quiz'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.check_rounded),
                          label: const Text('Done'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  const SectionHeader(title: 'Answer Review'),
                  const SizedBox(height: 10),
                  ..._questions.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final q = entry.value;
                    final picked = _selectedAnswers[idx];
                    final isRight = picked == q.correctIndex;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    isRight
                                        ? Icons.check_circle_rounded
                                        : Icons.cancel_rounded,
                                    color: isRight
                                        ? AppColors.success
                                        : AppColors.emergency,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Q${idx + 1}. ${q.question}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13.8,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (!isRight && picked != null) ...[
                                Text(
                                  'Your answer: ${q.options[picked]}',
                                  style: const TextStyle(
                                    color: AppColors.emergency,
                                    fontSize: 12.8,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 3),
                              ],
                              Text(
                                'Correct answer: ${q.options[q.correctIndex]}',
                                style: const TextStyle(
                                  color: AppColors.success,
                                  fontSize: 12.8,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                q.explanation,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  height: 1.38,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary,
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
            ),
          ),
        ),
      );
    }

    final question = _questions[_currentIndex];
    final selected = _selectedAnswers[_currentIndex];
    final hasAnswered = selected != null;
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.category} Quiz'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_currentIndex + 1}/${_questions.length}',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ResponsiveContainer(
          maxWidth: 700,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.14),
                  ),
                ),
                const SizedBox(height: 18),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            question.category.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          question.question,
                          style: const TextStyle(
                            fontSize: 17.5,
                            fontWeight: FontWeight.w800,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Options
                ...question.options.asMap().entries.map((entry) {
                  final optIdx = entry.key;
                  final optText = entry.value;
                  final isPicked = selected == optIdx;
                  final isCorrect = optIdx == question.correctIndex;

                  Color borderColor =
                      isDark ? AppColors.darkBorder : AppColors.lightBorder;
                  Color bgColor =
                      isDark ? AppColors.darkSurface : AppColors.lightSurface;
                  IconData? trailingIcon;
                  Color? trailingColor;

                  if (hasAnswered) {
                    if (isCorrect) {
                      borderColor = AppColors.success;
                      bgColor = AppColors.success.withValues(alpha: 0.12);
                      trailingIcon = Icons.check_circle_rounded;
                      trailingColor = AppColors.success;
                    } else if (isPicked) {
                      borderColor = AppColors.emergency;
                      bgColor = AppColors.emergency.withValues(alpha: 0.12);
                      trailingIcon = Icons.cancel_rounded;
                      trailingColor = AppColors.emergency;
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Material(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: hasAnswered
                            ? null
                            : () => setState(
                                  () => _selectedAnswers[_currentIndex] = optIdx,
                                ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 15,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: borderColor,
                              width: hasAnswered && (isCorrect || isPicked)
                                  ? 1.8
                                  : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: hasAnswered && isCorrect
                                      ? AppColors.success
                                      : hasAnswered && isPicked
                                          ? AppColors.emergency
                                          : AppColors.primary
                                              .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  String.fromCharCode(65 + optIdx),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                    color: hasAnswered && (isCorrect || isPicked)
                                        ? Colors.white
                                        : AppColors.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  optText,
                                  style: const TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              if (trailingIcon != null)
                                Icon(trailingIcon, color: trailingColor),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),

                if (hasAnswered) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: (selected == question.correctIndex
                              ? AppColors.success
                              : AppColors.emergency)
                          .withValues(alpha: isDark ? 0.16 : 0.09),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selected == question.correctIndex
                              ? 'Correct!'
                              : 'Incorrect — Correct option is ${String.fromCharCode(65 + question.correctIndex)}',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: selected == question.correctIndex
                                ? AppColors.success
                                : AppColors.emergency,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          question.explanation,
                          style: const TextStyle(fontSize: 13, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 22),

                Row(
                  children: [
                    if (_currentIndex > 0) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              setState(() => _currentIndex -= 1),
                          child: const Text('Previous'),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: !hasAnswered
                            ? null
                            : () {
                                if (_currentIndex + 1 < _questions.length) {
                                  setState(() => _currentIndex += 1);
                                } else {
                                  _finishQuiz();
                                }
                              },
                        child: Text(
                          _currentIndex + 1 < _questions.length
                              ? 'Next Question'
                              : 'View Total Score',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
