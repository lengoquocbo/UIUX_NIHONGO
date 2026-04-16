import 'package:flutter/material.dart';

class TestLevelData {
  const TestLevelData({
    this.level,
    this.leadingIcon,
    this.leadingEmoji,
    required this.title,
    required this.subtitle,
    this.rightLabel,
    this.rightValue,
    required this.accentColor,
    required this.leadingBackgroundColor,
    this.isLocked = false,
  });

  final String? level;
  final IconData? leadingIcon;
  final String? leadingEmoji;
  final String title;
  final String subtitle;
  final String? rightLabel;
  final String? rightValue;
  final Color accentColor;
  final Color leadingBackgroundColor;
  final bool isLocked;
}

class TestLevelTile extends StatelessWidget {
  const TestLevelTile({
    super.key,
    required this.data,
    this.onTap,
  });

  final TestLevelData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0F000000),
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: data.leadingBackgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Center(child: _LeadingContent(data: data)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: data.isLocked
                            ? const Color(0xFF7E7E84)
                            : const Color(0xFF252525),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      data.subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF8E8885),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              if (data.isLocked)
                const Icon(
                  Icons.lock_outline_rounded,
                  color: Color(0xFFD7D0CB),
                  size: 22,
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (data.rightLabel != null)
                      Text(
                        data.rightLabel!,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: const Color(0xFF8E8885),
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.3,
                        ),
                      ),
                    Text(
                      data.rightValue ?? '',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: const Color(0xFFEF4047),
                        fontWeight: FontWeight.w900,
                        height: 1,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LeadingContent extends StatelessWidget {
  const _LeadingContent({required this.data});

  final TestLevelData data;

  @override
  Widget build(BuildContext context) {
    if (data.leadingEmoji != null) {
      return Text(
        data.leadingEmoji!,
        style: const TextStyle(fontSize: 18),
      );
    }

    if (data.leadingIcon != null) {
      return Icon(
        data.leadingIcon,
        color: data.accentColor,
        size: 20,
      );
    }

    return Text(
      data.level ?? '',
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: data.accentColor,
            fontWeight: FontWeight.w900,
          ),
    );
  }
}
