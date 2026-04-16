import 'package:flutter/material.dart';

import 'shadowing_session_models.dart';
import 'shadowing_topic_summary_screen.dart';

class ShadowingTopicSessionScreen extends StatefulWidget {
  const ShadowingTopicSessionScreen({
    super.key,
    required this.topic,
  });

  final ShadowingTopicData topic;

  @override
  State<ShadowingTopicSessionScreen> createState() =>
      _ShadowingTopicSessionScreenState();
}

class _ShadowingTopicSessionScreenState
    extends State<ShadowingTopicSessionScreen> {
  int _currentIndex = 0;

  ShadowingSentenceData get _currentSentence =>
      widget.topic.sentences[_currentIndex];

  @override
  Widget build(BuildContext context) {
    final progress = (_currentIndex + 1) / widget.topic.sentences.length;
    final totalScore = widget.topic.sentences
        .take(_currentIndex + 1)
        .fold<int>(0, (sum, item) => sum + item.score);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'PROGRESS',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: const Color(0xFFA2A7B2),
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.6,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Sentence ${_currentIndex + 1}/${widget.topic.sentences.length}',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: const Color(0xFF20242E),
                                    fontWeight: FontWeight.w800,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.favorite_rounded,
                          color: Color(0xFFD3143A),
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$totalScore/50',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: const Color(0xFF272B35),
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 5,
                  backgroundColor: const Color(0xFFE1E3E8),
                  valueColor: const AlwaysStoppedAnimation(Color(0xFFD3143A)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
                children: [
                  const _ChatRole(label: 'AI TUTOR'),
                  const SizedBox(height: 6),
                  _SpeechBubble(
                    text: _currentSentence.aiLine,
                    isUser: false,
                  ),
                  const SizedBox(height: 14),
                  const _ChatRole(label: 'YOUR TURN'),
                  const SizedBox(height: 6),
                  _SpeechBubble(
                    text: _currentSentence.userLine,
                    isUser: true,
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: _ScoreBubble(score: _currentSentence.score),
                  ),
                  const SizedBox(height: 24),
                  _RecorderPanel(
                    onNext: _goNext,
                    isLast: _currentIndex == widget.topic.sentences.length - 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _goNext() {
    if (_currentIndex == widget.topic.sentences.length - 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ShadowingTopicSummaryScreen(topic: widget.topic),
        ),
      );
      return;
    }

    setState(() {
      _currentIndex += 1;
    });
  }
}

class _ChatRole extends StatelessWidget {
  const _ChatRole({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: const Color(0xFFB0B4BD),
            fontWeight: FontWeight.w900,
            letterSpacing: 0.6,
          ),
    );
  }
}

class _SpeechBubble extends StatelessWidget {
  const _SpeechBubble({
    required this.text,
    required this.isUser,
  });

  final String text;
  final bool isUser;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 250),
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: BoxDecoration(
          color: isUser ? const Color(0xFFD3143A) : Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: isUser ? Colors.white : const Color(0xFF232730),
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
        ),
      ),
    );
  }
}

class _ScoreBubble extends StatelessWidget {
  const _ScoreBubble({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
              color: Color(0xFFE8FBEE),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Color(0xFF46B95A),
              size: 16,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Perfect! $score/10\npoints',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: const Color(0xFF3EAA56),
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
          ),
        ],
      ),
    );
  }
}

class _RecorderPanel extends StatelessWidget {
  const _RecorderPanel({
    required this.onNext,
    required this.isLast,
  });

  final VoidCallback onNext;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              _WaveBar(height: 18, color: Color(0xFFF6B8C7)),
              SizedBox(width: 5),
              _WaveBar(height: 28, color: Color(0xFFF07C97)),
              SizedBox(width: 5),
              _WaveBar(height: 36, color: Color(0xFFD3143A)),
              SizedBox(width: 5),
              _WaveBar(height: 28, color: Color(0xFFF07C97)),
              SizedBox(width: 5),
              _WaveBar(height: 18, color: Color(0xFFF6B8C7)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const _RoundGhostButton(icon: Icons.refresh_rounded),
              const Spacer(),
              Container(
                width: 90,
                height: 90,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFE8EC),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD3143A),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.mic_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              _RoundGhostButton(
                icon: Icons.navigate_next_rounded,
                onTap: onNext,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            isLast ? 'FINISH & SCORE' : 'RECORDING...',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFFD3143A),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
          ),
        ],
      ),
    );
  }
}

class _RoundGhostButton extends StatelessWidget {
  const _RoundGhostButton({
    required this.icon,
    this.onTap,
  });

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: Color(0xFFF3F4F7),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: const Color(0xFF7D8491),
          ),
        ),
      ),
    );
  }
}

class _WaveBar extends StatelessWidget {
  const _WaveBar({
    required this.height,
    required this.color,
  });

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}
