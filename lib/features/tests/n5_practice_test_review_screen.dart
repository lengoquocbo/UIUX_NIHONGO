import 'package:flutter/material.dart';

import 'n5_practice_test_models.dart';

class N5PracticeTestReviewScreen extends StatefulWidget {
  const N5PracticeTestReviewScreen({
    super.key,
    required this.result,
  });

  final N5TestResult result;

  @override
  State<N5PracticeTestReviewScreen> createState() =>
      _N5PracticeTestReviewScreenState();
}

class _N5PracticeTestReviewScreenState extends State<N5PracticeTestReviewScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final wrongAnswers = widget.result.wrongAnswers;
    final answer = wrongAnswers[_index];
    final progress = (_index + 1) / wrongAnswers.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: const Text(
          'Review Mistakes',
          style: TextStyle(
            color: Color(0xFF243041),
            fontWeight: FontWeight.w800,
          ),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_index + 1} of ${wrongAnswers.length}',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: const Color(0xFFEF4047),
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 5,
                backgroundColor: const Color(0xFFE6E8ED),
                valueColor: const AlwaysStoppedAnimation(Color(0xFFEF4047)),
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ReviewCard(
                      title: 'Question',
                      child: Text(
                        answer.question.prompt,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: const Color(0xFF243041),
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _AnswerCard(
                      title: 'Your Answer',
                      value: answer.selectedAnswer,
                      color: const Color(0xFFEF4047),
                      icon: Icons.close_rounded,
                    ),
                    const SizedBox(height: 12),
                    _AnswerCard(
                      title: 'Correct Answer',
                      value: answer.question.correctAnswer,
                      color: const Color(0xFF35B458),
                      icon: Icons.check_rounded,
                    ),
                    const SizedBox(height: 14),
                    _ReviewCard(
                      title: 'Why',
                      child: Text(
                        answer.question.explanation,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF687385),
                              height: 1.5,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_index < wrongAnswers.length - 1) {
                    setState(() {
                      _index += 1;
                    });
                  } else {
                    Navigator.of(context).pop();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF4047),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  _index < wrongAnswers.length - 1 ? 'Next Review' : 'Done Review',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFF99A1AF),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.7,
                ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String title;
  final String value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: color.withOpacity(0.12),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: const Color(0xFF253041),
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
