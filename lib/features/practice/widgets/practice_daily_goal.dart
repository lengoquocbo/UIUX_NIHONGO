import 'package:flutter/material.dart';

class PracticeDailyGoal extends StatelessWidget {
  const PracticeDailyGoal({
    super.key,
    required this.label,
    required this.progressText,
    required this.progress,
  });

  final String label;
  final String progressText;
  final double progress;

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
              style: theme.textTheme.labelMedium?.copyWith(
                color: const Color(0xFF555A67),
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
            const Spacer(),
            Text(
              progressText,
              style: theme.textTheme.labelMedium?.copyWith(
                color: const Color(0xFFED143D),
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            backgroundColor: const Color(0xFFE6E6E6),
            valueColor: const AlwaysStoppedAnimation(Color(0xFFA34458)),
          ),
        ),
      ],
    );
  }
}
