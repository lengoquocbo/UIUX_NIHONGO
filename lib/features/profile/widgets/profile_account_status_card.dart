import 'package:flutter/material.dart';

import 'profile_info_card.dart';

class ProfileAccountStatusCard extends StatelessWidget {
  const ProfileAccountStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ProfileCardShell(
      title: 'Account Status',
      leadingIcon: Icons.shield_outlined,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4F6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFF2E3E7)),
            ),
            child: Row(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD50032),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.star_rounded,
                    size: 10,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Member Premium',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF3A2F35),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  'ACTIVE',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: const Color(0xFFD50032),
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _StatusMeta(
                  label: 'date',
                  value: '10/2023',
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: _StatusMeta(
                  label: 'User ID',
                  value: '#JP8888',
                  valueColor: const Color(0xFFD50032),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusMeta extends StatelessWidget {
  const _StatusMeta({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: const Color(0xFF9197A8),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: valueColor ?? const Color(0xFF3B4255),
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
