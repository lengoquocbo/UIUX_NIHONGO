import 'package:flutter/material.dart';

import 'n5_practice_test_models.dart';
import 'n5_practice_test_review_screen.dart';

class N5PracticeTestResultScreen extends StatelessWidget {
  const N5PracticeTestResultScreen({
    super.key,
    required this.result,
  });

  final N5TestResult result;

  @override
  Widget build(BuildContext context) {
    final scorePercent = (result.accuracy * 100).round();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FB),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Column(
                  children: [
                    Text(
                      'Practice Test 1 Complete',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: const Color(0xFF243041),
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${result.correctCount}/${result.totalQuestions}',
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: const Color(0xFFEF4047),
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    Text(
                      '$scorePercent% Accuracy',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF687385),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: result.accuracy,
                        minHeight: 6,
                        backgroundColor: const Color(0xFFE7E9EE),
                        valueColor:
                            const AlwaysStoppedAnimation(Color(0xFFEF4047)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _StatTile(
                      value: '${result.correctCount}',
                      label: 'CORRECT',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      value: '${result.wrongCount}',
                      label: 'WRONG',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatTile(
                      value: '$scorePercent%',
                      label: 'SCORE',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Review wrong answers',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF243041),
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              const SizedBox(height: 12),
              if (result.wrongAnswers.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Text(
                    'Perfect run. No mistakes to review.',
                    style: TextStyle(
                      color: Color(0xFF687385),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              else
                for (final answer in result.wrongAnswers) ...[
                  _WrongAnswerPreview(answer: answer),
                  const SizedBox(height: 12),
                ],
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: result.wrongAnswers.isEmpty
                      ? null
                      : () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => N5PracticeTestReviewScreen(
                                result: result,
                              ),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEF4047),
                    disabledBackgroundColor: const Color(0xFFF2A3A7),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Review Mistakes',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFF243041),
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFF99A1AF),
                  fontWeight: FontWeight.w900,
                ),
          ),
        ],
      ),
    );
  }
}

class _WrongAnswerPreview extends StatelessWidget {
  const _WrongAnswerPreview({required this.answer});

  final N5TestAnswer answer;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            answer.question.prompt,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: const Color(0xFF243041),
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            'Your answer: ${answer.selectedAnswer}',
            style: const TextStyle(
              color: Color(0xFFEF4047),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Correct: ${answer.question.correctAnswer}',
            style: const TextStyle(
              color: Color(0xFF35B458),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
