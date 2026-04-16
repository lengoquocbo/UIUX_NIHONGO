import 'package:flutter/material.dart';

import 'n5_practice_test_models.dart';
import 'n5_practice_test_result_screen.dart';

class N5PracticeTestScreen extends StatefulWidget {
  const N5PracticeTestScreen({super.key});

  @override
  State<N5PracticeTestScreen> createState() => _N5PracticeTestScreenState();
}

class _N5PracticeTestScreenState extends State<N5PracticeTestScreen> {
  int _currentIndex = 0;
  String? _selectedAnswer;
  final Map<int, String> _answers = {};

  N5TestQuestion get _question => n5PracticeTest1Questions[_currentIndex];

  @override
  Widget build(BuildContext context) {
    final progress = (_currentIndex + 1) / n5PracticeTest1Questions.length;
    final sectionIndex = switch (_question.section) {
      N5TestSection.vocabulary => 0,
      N5TestSection.grammarReading => 1,
      N5TestSection.listening => 2,
    };

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: OutlinedButton(
          onPressed: _finishTest,
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Color(0xFFA9D3C5)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          child: const Text(
            'Finish Test',
            style: TextStyle(
              color: Color(0xFF5D9484),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        centerTitle: false,
        actions: const [
          Icon(Icons.grid_view_rounded, size: 20),
          SizedBox(width: 16),
          Icon(Icons.settings_rounded, size: 20),
          SizedBox(width: 16),
          Icon(Icons.pause_circle_filled_rounded, size: 20),
          SizedBox(width: 14),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 4),
          Text(
            '00:19:54',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFFAFB7C3),
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 10),
          _SectionTabs(selectedIndex: sectionIndex),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                Text(
                  '${_currentIndex + 1}/${n5PracticeTest1Questions.length}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: const Color(0xFF243041),
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const Spacer(),
                const Icon(Icons.favorite_border_rounded,
                    color: Color(0xFF8D97A8)),
                const SizedBox(width: 12),
                const Icon(Icons.error_outline_rounded,
                    color: Color(0xFF8D97A8)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 4,
                backgroundColor: const Color(0xFFE3E7ED),
                valueColor: const AlwaysStoppedAnimation(Color(0xFF4BA89A)),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InstructionCard(question: _question),
                  const SizedBox(height: 16),
                  _PromptCard(prompt: _question.prompt),
                  const SizedBox(height: 16),
                  for (var i = 0; i < _question.options.length; i++) ...[
                    _OptionTile(
                      number: i + 1,
                      text: _question.options[i],
                      isSelected: _selectedAnswer == _question.options[i],
                      onTap: () {
                        setState(() {
                          _selectedAnswer = _question.options[i];
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
            child: Row(
              children: [
                Expanded(
                  child: _BottomAction(
                    label: 'PREVIOUS',
                    icon: Icons.arrow_back_rounded,
                    onTap: _currentIndex == 0
                        ? null
                        : () {
                            setState(() {
                              _currentIndex -= 1;
                              _selectedAnswer = _answers[_currentIndex];
                            });
                          },
                  ),
                ),
                Expanded(
                  child: _BottomAction(
                    label: 'SKIP',
                    icon: Icons.fast_forward_rounded,
                    onTap: _goNext,
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: _selectedAnswer == null
                          ? null
                          : () {
                              _answers[_currentIndex] = _selectedAnswer!;
                              _goNext();
                            },
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        width: 62,
                        height: 62,
                        decoration: BoxDecoration(
                          color: _selectedAnswer == null
                              ? const Color(0xFFF2A3A7)
                              : const Color(0xFFEF4047),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _goNext() {
    if (_currentIndex == n5PracticeTest1Questions.length - 1) {
      _finishTest();
      return;
    }

    setState(() {
      _currentIndex += 1;
      _selectedAnswer = _answers[_currentIndex];
    });
  }

  void _finishTest() {
    if (_selectedAnswer != null) {
      _answers[_currentIndex] = _selectedAnswer!;
    }

    final answers = <N5TestAnswer>[];
    for (var i = 0; i < n5PracticeTest1Questions.length; i++) {
      answers.add(
        N5TestAnswer(
          question: n5PracticeTest1Questions[i],
          selectedAnswer: _answers[i] ?? '',
        ),
      );
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => N5PracticeTestResultScreen(
          result: N5TestResult(answers: answers),
        ),
      ),
    );
  }
}

class _SectionTabs extends StatelessWidget {
  const _SectionTabs({required this.selectedIndex});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    const labels = ['Vocabulary', 'Grammar &\nReading', 'Listening'];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: List.generate(labels.length, (index) {
          final isSelected = index == selectedIndex;

          return Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected
                        ? const Color(0xFFEF4047)
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                labels[index],
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? const Color(0xFFEF4047)
                          : const Color(0xFF687385),
                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                    ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _InstructionCard extends StatelessWidget {
  const _InstructionCard({required this.question});

  final N5TestQuestion question;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FBF8),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'INSTRUCTION',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFF6D788B),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.7,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            question.instruction,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: const Color(0xFF243041),
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
          ),
        ],
      ),
    );
  }
}

class _PromptCard extends StatelessWidget {
  const _PromptCard({required this.prompt});

  final String prompt;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        prompt,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: const Color(0xFF243041),
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.number,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  final int number;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF6EB9B0)
                  : const Color(0xFFE4E7ED),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: const Color(0xFFF1F4F8),
                child: Text(
                  '$number',
                  style: const TextStyle(
                    color: Color(0xFF687385),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF243041),
                        fontWeight: FontWeight.w700,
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

class _BottomAction extends StatelessWidget {
  const _BottomAction({
    required this.label,
    required this.icon,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onTap != null;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color:
                  isEnabled ? const Color(0xFF7D8798) : const Color(0xFFC6CCD6),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: isEnabled
                        ? const Color(0xFF7D8798)
                        : const Color(0xFFC6CCD6),
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
