import 'package:flutter/material.dart';

import 'sentence_quiz_models.dart';

class SentenceQuizReviewScreen extends StatefulWidget {
  const SentenceQuizReviewScreen({
    super.key,
    required this.result,
  });

  final SentenceQuizResult result;

  @override
  State<SentenceQuizReviewScreen> createState() =>
      _SentenceQuizReviewScreenState();
}

class _SentenceQuizReviewScreenState extends State<SentenceQuizReviewScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final mistakes = widget.result.mistakes;
    final answer = mistakes[_index];
    final progress = (_index + 1) / mistakes.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: sentenceQuizAccent,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Review Mistakes',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF232730),
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${_index + 1} OF ${mistakes.length}',
                      style: const TextStyle(
                        color: sentenceQuizAccent,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 56),
                child: Text(
                  '${mistakes.length} mistakes to review',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF9EA3AF),
                      ),
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 4,
                  backgroundColor: const Color(0xFFE3E4E8),
                  valueColor: const AlwaysStoppedAnimation(sentenceQuizAccent),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'QUESTION',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: const Color(0xFFA1A6B0),
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.7,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      answer.question.prompt,
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: const Color(0xFF232730),
                                fontWeight: FontWeight.w900,
                              ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      answer.question.transliteration,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFFA6AAB5),
                          ),
                    ),
                    const SizedBox(height: 18),
                    _ReviewAnswerBox(
                      title: 'YOUR ANSWER',
                      value: answer.selectedAnswer,
                      icon: Icons.close_rounded,
                      iconColor: sentenceQuizAccent,
                    ),
                    const SizedBox(height: 10),
                    _ReviewAnswerBox(
                      title: 'CORRECT ANSWER',
                      value: answer.question.correctAnswer,
                      icon: Icons.check_rounded,
                      iconColor: const Color(0xFF45BB58),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 26),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1F4),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.volume_up_rounded,
                        color: sentenceQuizAccent,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'LISTEN',
                      style: TextStyle(
                        color: Color(0xFF7E8492),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  widget.result.lesson.appBarTitle,
                  style: const TextStyle(
                    color: Color(0xFF7D8390),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.result.lesson.reviewGuideTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF232730),
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.result.lesson.reviewGuideBody,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF646C78),
                      height: 1.45,
                    ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFECC7A1), Color(0xFF9A5F2B)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: const Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: EdgeInsets.all(14),
                    child: Text(
                      'Tip: read the sentence aloud before choosing.',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    if (_index < mistakes.length - 1) {
                      setState(() {
                        _index += 1;
                      });
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: sentenceQuizAccent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    _index < mistakes.length - 1 ? 'Next Review' : 'Done Review',
                    style: const TextStyle(fontWeight: FontWeight.w800),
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

class _ReviewAnswerBox extends StatelessWidget {
  const _ReviewAnswerBox({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7FA),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: iconColor.withOpacity(0.12),
            child: Icon(icon, color: iconColor, size: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: iconColor,
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: const Color(0xFF242831),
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
