import 'package:flutter/material.dart';

import 'shadowing_session_models.dart';

class ShadowingTopicSummaryScreen extends StatelessWidget {
  const ShadowingTopicSummaryScreen({
    super.key,
    required this.topic,
  });

  final ShadowingTopicData topic;

  @override
  Widget build(BuildContext context) {
    final totalScore =
        topic.sentences.fold<int>(0, (sum, item) => sum + item.score);
    final averageScore = (totalScore / topic.sentences.length).round();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 22),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x12000000),
                  blurRadius: 18,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lesson Completed!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: const Color(0xFF20242E),
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'You finished ${topic.title} with an average score of $averageScore/10.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF7B828F),
                        height: 1.4,
                      ),
                ),
                const SizedBox(height: 18),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: averageScore / 10,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFE6E7EB),
                    valueColor: const AlwaysStoppedAnimation(Color(0xFFD3143A)),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Total points: $totalScore/50',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: const Color(0xFF3A404C),
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      var popped = 0;
                      Navigator.of(context).popUntil((route) {
                        popped += 1;
                        return popped >= 3 || route.isFirst;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD3143A),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
