import 'package:flutter/material.dart';

class KanjiSelectableTile extends StatelessWidget {
  const KanjiSelectableTile({
    super.key,
    required this.label,
    required this.selectionMode,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool selectionMode;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 18,
                child: selectionMode
                    ? Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? const Color(0xFFD2143A)
                              : Colors.transparent,
                          border: Border.all(
                            color: const Color(0xFFCFC8C3),
                          ),
                        ),
                      )
                    : null,
              ),
              Expanded(
                child: Center(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: const Color(0xFF2C2A2B),
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.1,
                        ),
                  ),
                ),
              ),
              const Icon(
                Icons.more_vert,
                size: 16,
                color: Color(0xFF4A4748),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
