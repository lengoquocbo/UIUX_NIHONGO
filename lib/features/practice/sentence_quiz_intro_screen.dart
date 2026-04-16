import 'package:flutter/material.dart';

import 'sentence_quiz_models.dart';
import 'sentence_quiz_screen.dart';

class SentenceQuizIntroScreen extends StatelessWidget {
  const SentenceQuizIntroScreen({
    super.key,
    required this.lesson,
  });

  final SentenceQuizLessonData lesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 10),
              child: Row(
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
                      lesson.appBarTitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF24252A),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: sentenceQuizAccent,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0C000000),
                            blurRadius: 14,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lesson.categoryLabel,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: const Color(0xFFF29AAC),
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            lesson.topicTitle,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: const Color(0xFF1F2430),
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 14),
                          _InfoLabel(label: 'STRUCTURE'),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: _StructureChip(text: lesson.structureLeft),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 18,
                                  color: sentenceQuizAccent,
                                ),
                              ),
                              Expanded(
                                child: _StructureChip(text: lesson.structureRight),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _InfoLabel(label: 'MEANING'),
                          const SizedBox(height: 8),
                          Text(
                            lesson.meaning,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF69707F),
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _InfoLabel(label: 'EXAMPLES'),
                          const SizedBox(height: 8),
                          _ExampleCard(
                            prompt: lesson.examplePrompt,
                            answer: lesson.exampleAnswer,
                          ),
                          const SizedBox(height: 14),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE9ED),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.warning_amber_rounded,
                                  color: sentenceQuizAccent,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    lesson.note,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: const Color(0xFF7B5660),
                                      fontWeight: FontWeight.w600,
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
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => SentenceQuizScreen(lesson: lesson),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: sentenceQuizAccent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text(
                          'Start Practice',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (_) => SentenceQuizScreen(lesson: lesson),
                          ),
                        );
                      },
                      child: const Text(
                        'Skip & Practice',
                        style: TextStyle(
                          color: Color(0xFF747B88),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoLabel extends StatelessWidget {
  const _InfoLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: const Color(0xFF9AA0AD),
            fontWeight: FontWeight.w900,
            letterSpacing: 0.8,
          ),
    );
  }
}

class _StructureChip extends StatelessWidget {
  const _StructureChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: const Color(0xFF20242E),
              fontWeight: FontWeight.w800,
            ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({
    required this.prompt,
    required this.answer,
  });

  final String prompt;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7FB),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              prompt,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: const Color(0xFF23252E),
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: sentenceQuizAccent,
            ),
          ),
          Expanded(
            child: Text(
              answer,
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: sentenceQuizAccent,
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
