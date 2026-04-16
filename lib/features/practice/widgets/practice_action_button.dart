import 'package:flutter/material.dart';

class PracticeActionButton extends StatelessWidget {
  const PracticeActionButton({
    super.key,
    required this.label,
    this.onTap,
    this.isEnabled = true,
  });

  final String label;
  final VoidCallback? onTap;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isEnabled
        ? const Color(0xFFED143D)
        : const Color(0xFFF06B82);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isEnabled ? onTap : null,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          width: double.infinity,
          height: 48,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
