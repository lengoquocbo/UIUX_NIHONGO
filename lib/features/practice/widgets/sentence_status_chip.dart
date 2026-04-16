import 'package:flutter/material.dart';

class SentenceStatusChip extends StatelessWidget {
  const SentenceStatusChip({
    super.key,
    required this.label,
    this.isSelected = false,
  });

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFED143D) : Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isSelected ? const Color(0xFFED143D) : const Color(0xFFE7E5E9),
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: isSelected ? Colors.white : const Color(0xFF8B909A),
                fontWeight: FontWeight.w900,
                letterSpacing: 0.2,
              ),
        ),
      ),
    );
  }
}
