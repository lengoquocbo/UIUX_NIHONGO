import 'package:flutter/material.dart';

import 'kanji_practice_screen.dart';
import 'sentence_practice_screen.dart';
import 'shadowing_practice_screen.dart';
import 'widgets/practice_action_button.dart';
import 'widgets/practice_daily_goal.dart';
import 'widgets/practice_section_card.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Practice',
              style: theme.textTheme.headlineLarge?.copyWith(
                color: const Color(0xFFBF0A30),
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
                height: 1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Choose how you want to practice today',
              style: theme.textTheme.titleMedium?.copyWith(
                color: const Color(0xFF687089),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 18),
            PracticeSectionCard(
              leadingIcon: Icons.edit_rounded,
              title: 'Kanji Practice',
              badgeText: 'RECOMMENDED',
              accentColor: const Color(0xFFED143D),
              illustration: const _KanjiIllustration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Learn to write and memorize',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF3A3A3A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Kanji using the traditional',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF3A3A3A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'stroke order rule.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF3A3A3A),
                    ),
                  ),
                  const SizedBox(height: 28),
                  PracticeActionButton(
                    label: 'Start',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const KanjiPracticeScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            PracticeSectionCard(
              leadingIcon: Icons.chat_bubble_outline_rounded,
              title: 'Sentence practice',
              accentColor: const Color(0xFFED143D),
              illustration: const _SentenceIllustration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  const PracticeDailyGoal(
                    label: 'DAILY GOAL',
                    progressText: '40% COMPLETE',
                    progress: 0.4,
                  ),
                  const SizedBox(height: 16),
                  PracticeActionButton(
                    label: 'Start',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const SentencePracticeScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            PracticeSectionCard(
              leadingIcon: Icons.mic_none_rounded,
              title: 'Shadowing With AI',
              badgeText: 'PRO',
              accentColor: const Color(0xFFED143D),
              illustration: const _VoiceWaveIllustration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Practice listening and speaking with',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF687089),
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'native accents to improve your intonation.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF687089),
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Center(child: _VoiceWaveIllustration()),
                  const SizedBox(height: 24),
                  PracticeActionButton(
                    label: 'Start Speaking',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ShadowingPracticeScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _KanjiIllustration extends StatelessWidget {
  const _KanjiIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 86,
      height: 86,
      decoration: const BoxDecoration(
        color: Color(0xFFF2F2F2),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: const [
            Text(
              'EI',
              style: TextStyle(
                color: Color(0x33ED143D),
                fontSize: 52,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              'EI',
              style: TextStyle(
                color: Color(0xFFED143D),
                fontSize: 44,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SentenceIllustration extends StatelessWidget {
  const _SentenceIllustration();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6F9),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'watashi wa nihon ga suki desu.',
            style: theme.textTheme.labelLarge?.copyWith(
              color: const Color(0xFFED143D),
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Watashi wa Nihon ga suki desu.',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF343434),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'watashiha nihon ga daisuki desu',
            style: theme.textTheme.bodySmall?.copyWith(
              color: const Color(0xFFA0A6B8),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              '"I like Japan."',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF777E8F),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VoiceWaveIllustration extends StatelessWidget {
  const _VoiceWaveIllustration();

  @override
  Widget build(BuildContext context) {
    const bars = [
      (height: 18.0, color: Color(0xFFF6C8D1)),
      (height: 28.0, color: Color(0xFFF3A5B7)),
      (height: 18.0, color: Color(0xFFF7D6DE)),
      (height: 40.0, color: Color(0xFFF4809C)),
      (height: 56.0, color: Color(0xFFED143D)),
      (height: 42.0, color: Color(0xFFF4809C)),
      (height: 26.0, color: Color(0xFFF3A5B7)),
      (height: 18.0, color: Color(0xFFF6C8D1)),
    ];

    return SizedBox(
      width: 90,
      height: 64,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final bar in bars) ...[
            Container(
              width: 4,
              height: bar.height,
              decoration: BoxDecoration(
                color: bar.color,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(width: 5),
          ],
        ],
      ),
    );
  }
}
