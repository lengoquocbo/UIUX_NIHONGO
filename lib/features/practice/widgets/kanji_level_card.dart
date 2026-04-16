import 'package:flutter/material.dart';

import 'practice_action_button.dart';

class KanjiLevelData {
  const KanjiLevelData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.isLocked,
  });

  final String title;
  final String subtitle;
  final String description;
  final bool isLocked;
}

class KanjiLevelCard extends StatelessWidget {
  const KanjiLevelCard({
    super.key,
    required this.data,
    this.onStart,
  });

  final KanjiLevelData data;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = data.isLocked
        ? const Color(0x80C4153A)
        : const Color(0xFFD2143A);
    final bodyColor = data.isLocked
        ? const Color(0x66929195)
        : const Color(0xFF666A72);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            data.title,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            data.subtitle,
            style: theme.textTheme.labelMedium?.copyWith(
              color: bodyColor,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 12),
          if (data.isLocked) ...[
            const Icon(
              Icons.lock_outline_rounded,
              color: Color(0xFFD2143A),
              size: 24,
            ),
            const SizedBox(height: 6),
          ],
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: bodyColor,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 12),
          if (data.isLocked) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFD2143A),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'UPGRADE TO PRO',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.3,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'UNLOCKS AT LEVEL 5',
              style: theme.textTheme.labelSmall?.copyWith(
                color: const Color(0x88A3A3A3),
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 8),
          ],
          PracticeActionButton(
            label: 'START',
            isEnabled: !data.isLocked,
            onTap: onStart,
          ),
        ],
      ),
    );
  }
}
