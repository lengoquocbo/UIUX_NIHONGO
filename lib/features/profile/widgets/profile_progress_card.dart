import 'package:flutter/material.dart';

import 'profile_info_card.dart';

class ProfileProgressCard extends StatelessWidget {
  const ProfileProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProfileCardShell(
      title: 'Skill & Progress',
      leadingIcon: Icons.bar_chart_rounded,
      child: Column(
        children: [
          _ProgressRow(label: 'Kanji', value: 0.85, percentText: '85%'),
          SizedBox(height: 16),
          _ProgressRow(label: 'Grammar', value: 0.72, percentText: '72%'),
          SizedBox(height: 16),
          _ProgressRow(label: 'Listening', value: 0.60, percentText: '60%'),
        ],
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({
    required this.label,
    required this.value,
    required this.percentText,
  });

  final String label;
  final double value;
  final String percentText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF2A2526),
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Text(
              percentText,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFFD50032),
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            minHeight: 7,
            value: value,
            backgroundColor: const Color(0xFFEAEAEA),
            valueColor: const AlwaysStoppedAnimation(Color(0xFFD50032)),
          ),
        ),
      ],
    );
  }
}
