import 'package:flutter/material.dart';

class RecommendationCard extends StatelessWidget {
  const RecommendationCard({
    super.key,
    required this.label,
    required this.title,
    required this.subtitle,
    required this.meta,
    this.isPlayable = false,
  });

  final String label;
  final String title;
  final String subtitle;
  final String meta;
  final bool isPlayable;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 170,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFF8C8378),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF2C2723),
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
          ),
          const Spacer(),
          if (subtitle.isNotEmpty) ...[
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF443E39),
                  ),
            ),
            const SizedBox(height: 4),
          ],
          Row(
            children: [
              Text(
                meta,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF8C8378),
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const Spacer(),
              if (isPlayable)
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE5E1FF),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    size: 16,
                    color: Color(0xFF6B61C6),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
