import 'package:flutter/material.dart';

import 'sentence_quiz_models.dart';
import 'sentence_quiz_result_screen.dart';

class SentenceQuizScreen extends StatefulWidget {
  const SentenceQuizScreen({
    super.key,
    required this.lesson,
  });

  final SentenceQuizLessonData lesson;

  @override
  State<SentenceQuizScreen> createState() => _SentenceQuizScreenState();
}

class _SentenceQuizScreenState extends State<SentenceQuizScreen> {
  int _currentIndex = 0;
  int _lives = 5;
  String? _selectedAnswer;
  bool _answered = false;
  final List<SentenceQuizAnswer> _answers = [];

  SentenceQuizQuestion get _question => widget.lesson.questions[_currentIndex];

  @override
  Widget build(BuildContext context) {
    final progress = (_currentIndex + 1) / widget.lesson.questions.length;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 5,
                        backgroundColor: const Color(0xFFE6DFE0),
                        valueColor:
                            const AlwaysStoppedAnimation(sentenceQuizAccent),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.favorite_rounded,
                    color: sentenceQuizAccent,
                    size: 18,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$_lives',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: const Color(0xFF353842),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'CHOOSE THE CORRECT ANSWER',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: const Color(0xFF8B909A),
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.7,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: const BoxDecoration(
                            color: sentenceQuizAccent,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.volume_up_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _question.prompt,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: const Color(0xFF1D2230),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      height: 154,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF6B8AF), Color(0xFF8C2D20)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            left: 18,
                            right: 18,
                            bottom: 16,
                            child: Container(
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(0x20FFFFFF),
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                          ),
                          const Positioned(
                            right: 18,
                            top: 18,
                            child: Icon(
                              Icons.temple_buddhist_rounded,
                              color: Colors.white,
                              size: 42,
                            ),
                          ),
                          Positioned(
                            left: 18,
                            bottom: 20,
                            child: Text(
                              _question.transliteration,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Column(
                  children: [
                    for (final choice in _question.choices) ...[
                      _AnswerTile(
                        text: choice,
                        state: _choiceState(choice),
                        onTap: _answered
                            ? null
                            : () {
                                setState(() {
                                  _selectedAnswer = choice;
                                });
                              },
                      ),
                      const SizedBox(height: 10),
                    ],
                    const Spacer(),
                    if (_answered) _FeedbackBanner(answer: _answers.last),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _selectedAnswer == null
                            ? null
                            : _answered
                                ? _goNext
                                : _submitAnswer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _answered
                              ? (_answers.last.isCorrect
                                  ? const Color(0xFF63D100)
                                  : sentenceQuizAccent)
                              : const Color(0xFF63D100),
                          disabledBackgroundColor: const Color(0xFFD4D7DC),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Text(
                          _answered
                              ? (_currentIndex ==
                                      widget.lesson.questions.length - 1
                                  ? 'See Result'
                                  : 'Next')
                              : 'Check Answer',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _AnswerVisualState _choiceState(String choice) {
    if (!_answered) {
      return choice == _selectedAnswer
          ? _AnswerVisualState.selected
          : _AnswerVisualState.idle;
    }

    if (choice == _question.correctAnswer) {
      return _AnswerVisualState.correct;
    }

    if (choice == _selectedAnswer && choice != _question.correctAnswer) {
      return _AnswerVisualState.wrong;
    }

    return _AnswerVisualState.idle;
  }

  void _submitAnswer() {
    if (_selectedAnswer == null) {
      return;
    }

    final answer = SentenceQuizAnswer(
      question: _question,
      selectedAnswer: _selectedAnswer!,
    );

    setState(() {
      _answers.add(answer);
      _answered = true;
      if (!answer.isCorrect && _lives > 0) {
        _lives -= 1;
      }
    });
  }

  void _goNext() {
    if (_currentIndex == widget.lesson.questions.length - 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => SentenceQuizResultScreen(
            result: SentenceQuizResult(
              lesson: widget.lesson,
              answers: List<SentenceQuizAnswer>.unmodifiable(_answers),
              remainingLives: _lives,
            ),
          ),
        ),
      );
      return;
    }

    setState(() {
      _currentIndex += 1;
      _selectedAnswer = null;
      _answered = false;
    });
  }
}

enum _AnswerVisualState { idle, selected, correct, wrong }

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    required this.text,
    required this.state,
    this.onTap,
  });

  final String text;
  final _AnswerVisualState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (borderColor, backgroundColor, textColor, trailing) = switch (state) {
      _AnswerVisualState.selected => (
          sentenceQuizAccent,
          const Color(0xFFFFF1F4),
          const Color(0xFF1F2430),
          null,
        ),
      _AnswerVisualState.correct => (
          const Color(0xFF61C24D),
          const Color(0xFFF3FFF0),
          const Color(0xFF1F2430),
          const Icon(Icons.check_circle, color: Color(0xFF61C24D), size: 18),
        ),
      _AnswerVisualState.wrong => (
          sentenceQuizAccent,
          const Color(0xFFFFF5F6),
          const Color(0xFF1F2430),
          const Icon(Icons.cancel, color: sentenceQuizAccent, size: 18),
        ),
      _AnswerVisualState.idle => (
          const Color(0xFFE6E8ED),
          Colors.white,
          const Color(0xFF1F2430),
          null,
        ),
    };

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({required this.answer});

  final SentenceQuizAnswer answer;

  @override
  Widget build(BuildContext context) {
    final isCorrect = answer.isCorrect;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: isCorrect
            ? const Color(0xFFD4FF8A)
            : const Color(0xFFFFEEF1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isCorrect ? 'Correct!' : 'Correct answer: ${answer.question.correctAnswer}',
            style: TextStyle(
              color: isCorrect ? const Color(0xFF3C7D00) : sentenceQuizAccent,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            answer.question.explanation,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF39404B),
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
