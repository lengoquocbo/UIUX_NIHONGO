import 'package:flutter/material.dart';

class TestsHeroCard extends StatelessWidget {
  const TestsHeroCard({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 18, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: const Color(0xFF252525),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF655E59),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          const _MascotBadge(),
        ],
      ),
    );
  }
}

class _MascotBadge extends StatelessWidget {
  const _MascotBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62,
      height: 62,
      decoration: const BoxDecoration(
        color: Color(0xFFFFE8EC),
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFB95F4C),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          Positioned(
            left: 16,
            top: 14,
            child: _Ear(),
          ),
          Positioned(
            right: 16,
            top: 14,
            child: _Ear(),
          ),
          Positioned(
            bottom: 10,
            child: Container(
              width: 24,
              height: 14,
              decoration: BoxDecoration(
                color: const Color(0xFFF9E9D7),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Positioned(
            bottom: 8,
            right: 9,
            child: Container(
              width: 16,
              height: 18,
              decoration: BoxDecoration(
                color: const Color(0xFFC58D34),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Positioned(
            bottom: 13,
            right: 13,
            child: Container(
              width: 8,
              height: 2,
              color: const Color(0xFF6A4A1E),
            ),
          ),
        ],
      ),
    );
  }
}

class _Ear extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: const Color(0xFFB95F4C),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Center(
        child: Container(
          width: 5,
          height: 5,
          decoration: const BoxDecoration(
            color: Color(0xFFF9E9D7),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
