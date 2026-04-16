import 'package:flutter/material.dart';

class TestCategoryTabs extends StatelessWidget {
  const TestCategoryTabs({
    super.key,
    required this.categories,
    required this.selectedIndex,
    this.onTap,
  });

  final List<String> categories;
  final int selectedIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE9E3DE)),
      ),
      child: Row(
        children: List.generate(categories.length, (index) {
          final isSelected = index == selectedIndex;

          return Expanded(
            child: InkWell(
              onTap: () => onTap?.call(index),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                decoration: BoxDecoration(
                  color:
                      isSelected ? const Color(0xFFEF4047) : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Center(
                  child: Text(
                    categories[index],
                    style: theme.textTheme.labelLarge?.copyWith(
                      color:
                          isSelected ? Colors.white : const Color(0xFFB2A9A2),
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
