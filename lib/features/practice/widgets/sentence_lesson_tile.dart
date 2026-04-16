import 'package:flutter/material.dart';

enum SentenceTagType { completed, pick, review, newLabel }

class SentenceLessonData {
  const SentenceLessonData({
    required this.title,
    required this.meta,
    required this.progress,
    required this.tagText,
    required this.tagType,
  });

  final String title;
  final String meta;
  final double progress;
  final String tagText;
  final SentenceTagType tagType;
}

class SentenceLessonTile extends StatelessWidget {
  const SentenceLessonTile({
    super.key,
    required this.data,
    this.onTap,
  });

  final SentenceLessonData data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0C000000),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      data.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: const Color(0xFF262A34),
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _SentenceTag(
                    text: data.tagText,
                    type: data.tagType,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                data.meta,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: const Color(0xFFA0A5B0),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: data.progress,
                        minHeight: 5,
                        backgroundColor: const Color(0xFFE8EBEF),
                        valueColor:
                            const AlwaysStoppedAnimation(Color(0xFF0B67E5)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${(data.progress * 100).round()}%',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: const Color(0xFF626976),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFFADB1BA),
                    size: 18,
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

class _SentenceTag extends StatelessWidget {
  const _SentenceTag({
    required this.text,
    required this.type,
  });

  final String text;
  final SentenceTagType type;

  @override
  Widget build(BuildContext context) {
    final (bgColor, textColor) = switch (type) {
      SentenceTagType.completed => (const Color(0xFFF1F1F3), const Color(0xFF7E8492)),
      SentenceTagType.pick => (const Color(0xFFFFEEF1), const Color(0xFFED143D)),
      SentenceTagType.review => (const Color(0xFFF1F4F8), const Color(0xFFA3A8B3)),
      SentenceTagType.newLabel => (const Color(0xFFF1F4F8), const Color(0xFF646C78)),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
            ),
      ),
    );
  }
}
