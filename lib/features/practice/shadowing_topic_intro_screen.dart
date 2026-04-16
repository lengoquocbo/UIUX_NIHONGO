import 'package:flutter/material.dart';

import 'shadowing_session_models.dart';
import 'shadowing_topic_session_screen.dart';
import 'widgets/practice_action_button.dart';

class ShadowingTopicIntroScreen extends StatelessWidget {
  const ShadowingTopicIntroScreen({
    super.key,
    required this.topic,
  });

  final ShadowingTopicData topic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CURRENT MODULE',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: const Color(0xFFEE718A),
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.7,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _IntroHeroCard(topic: topic),
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final line in topic.scriptLines) ...[
                              Text(
                                line,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: const Color(0xFF585F6D),
                                  height: 1.45,
                                ),
                              ),
                              const SizedBox(height: 6),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: _FocusCard(
                              icon: Icons.menu_book_outlined,
                              label: topic.focusA,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _FocusCard(
                              icon: Icons.record_voice_over_outlined,
                              label: topic.focusB,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              PracticeActionButton(
                label: 'Start Practice',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ShadowingTopicSessionScreen(topic: topic),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntroHeroCard extends StatelessWidget {
  const _IntroHeroCard({required this.topic});

  final ShadowingTopicData topic;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF88A4D7), Color(0xFF35548F)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE3EA),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              topic.level,
              style: const TextStyle(
                color: Color(0xFFCA3355),
                fontSize: 9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            topic.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            topic.description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: const Color(0xFFE3E8F4),
                  height: 1.35,
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.timelapse_rounded, size: 14, color: Colors.white70),
              const SizedBox(width: 4),
              Text(
                topic.duration,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.whatshot_outlined, size: 14, color: Colors.white70),
              const SizedBox(width: 4),
              Text(
                topic.practicedCount,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FocusCard extends StatelessWidget {
  const _FocusCard({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF6A7180)),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: const Color(0xFF22252E),
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}
