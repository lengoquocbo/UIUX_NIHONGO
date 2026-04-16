import 'package:flutter/material.dart';

import 'profile_info_card.dart';

class ProfileAwardsCard extends StatelessWidget {
  const ProfileAwardsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileCardShell(
      title: 'Award',
      leadingIcon: Icons.workspace_premium_outlined,
      child: const Wrap(
        alignment: WrapAlignment.center,
        spacing: 18,
        runSpacing: 18,
        children: [
          _AwardBadge(
            icon: Icons.local_fire_department_rounded,
            iconColor: Color(0xFFD5A31F),
            bgColor: Color(0xFFFFF6D9),
            borderColor: Color(0xFFF1D58C),
            label: '30-DAY STREAK',
          ),
          _AwardBadge(
            icon: Icons.menu_book_rounded,
            iconColor: Color(0xFFD50032),
            bgColor: Color(0xFFFFE9EE),
            borderColor: Color(0xFFF7B6C7),
            label: '100 KANJI MASTERED',
          ),
          _AwardBadge(
            icon: Icons.auto_awesome_rounded,
            iconColor: Color(0xFF4A7FF0),
            bgColor: Color(0xFFEAF1FF),
            borderColor: Color(0xFFBDD1FF),
            label: 'PERFECT SCORE',
          ),
          _AwardBadge(
            icon: Icons.school_rounded,
            iconColor: Color(0xFF8B57F2),
            bgColor: Color(0xFFF1E9FF),
            borderColor: Color(0xFFD5C0FF),
            label: "SENSEI'S CHOICE",
          ),
        ],
      ),
    );
  }
}

class _AwardBadge extends StatelessWidget {
  const _AwardBadge({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.borderColor,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final Color borderColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 76,
      child: Column(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
              border: Border.all(color: borderColor),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 18,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: const Color(0xFF8F8C97),
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}
