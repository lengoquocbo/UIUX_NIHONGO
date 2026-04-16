import 'package:flutter/material.dart';

import 'sentence_quiz_intro_screen.dart';
import 'sentence_quiz_models.dart';

class SentenceLessonDetailData {
  const SentenceLessonDetailData({
    required this.breadcrumb,
    required this.lessonTitle,
    required this.heroLabel,
    required this.heroSubtitle,
    required this.heroProgress,
    required this.needsReview,
    required this.newItems,
    required this.completedItems,
    this.quizLesson,
  });

  final String breadcrumb;
  final String lessonTitle;
  final String heroLabel;
  final String heroSubtitle;
  final double heroProgress;
  final List<SentencePatternItem> needsReview;
  final List<SentencePatternItem> newItems;
  final List<SentencePatternItem> completedItems;
  final SentenceQuizLessonData? quizLesson;
}

class SentencePatternItem {
  const SentencePatternItem({
    required this.jp,
    required this.en,
    required this.state,
  });

  final String jp;
  final String en;
  final SentencePatternState state;
}

enum SentencePatternState { review, fresh, completed }

class SentenceLessonDetailScreen extends StatelessWidget {
  const SentenceLessonDetailScreen({
    super.key,
    required this.data,
  });

  final SentenceLessonDetailData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Color(0xFFD3143A),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      data.breadcrumb,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF22242A),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.more_vert_rounded,
                      color: Color(0xFF343434),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Practice',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFFA2A6B2),
                          ),
                        ),
                        const Text(
                          ' > ',
                          style: TextStyle(color: Color(0xFFA2A6B2)),
                        ),
                        Text(
                          'Sentences',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFFA2A6B2),
                          ),
                        ),
                        const Text(
                          ' > ',
                          style: TextStyle(color: Color(0xFFA2A6B2)),
                        ),
                        Text(
                          data.lessonTitle,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFFD3143A),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _SentenceHeroCard(data: data),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: data.quizLesson == null
                            ? null
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => SentenceQuizIntroScreen(
                                      lesson: data.quizLesson!,
                                    ),
                                  ),
                                );
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD20F38),
                          disabledBackgroundColor: const Color(0xFFE3A7B5),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Continue Practice',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              width: 22,
                              height: 22,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.play_arrow_rounded,
                                color: Color(0xFFD20F38),
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    _SentenceSection(
                      title: 'NEEDS REVIEW',
                      items: data.needsReview,
                    ),
                    const SizedBox(height: 18),
                    _SentenceSection(
                      title: 'NEW',
                      items: data.newItems,
                    ),
                    const SizedBox(height: 18),
                    _SentenceSection(
                      title: 'COMPLETED',
                      items: data.completedItems,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SentenceHeroCard extends StatelessWidget {
  const _SentenceHeroCard({required this.data});

  final SentenceLessonDetailData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFFAA0C2E), Color(0xFF7F132B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'MASTERY TRACK',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: const Color(0xFFFFD6DD),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            data.heroLabel,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            data.heroSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFFFFE5E9),
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: data.heroProgress,
              minHeight: 7,
              backgroundColor: const Color(0xFFFAE9EC),
              valueColor: const AlwaysStoppedAnimation(Color(0xFFFF1E4D)),
            ),
          ),
        ],
      ),
    );
  }
}

class _SentenceSection extends StatelessWidget {
  const _SentenceSection({
    required this.title,
    required this.items,
  });

  final String title;
  final List<SentencePatternItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: const Color(0xFF6A7280),
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
        ),
        const SizedBox(height: 10),
        for (final item in items) ...[
          _SentencePatternCard(item: item),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _SentencePatternCard extends StatelessWidget {
  const _SentencePatternCard({required this.item});

  final SentencePatternItem item;

  @override
  Widget build(BuildContext context) {
    final (bgColor, iconBgColor, iconColor) = switch (item.state) {
      SentencePatternState.review => (
          const Color(0xFFFFF6D8),
          Colors.white,
          const Color(0xFFF6A11A),
        ),
      SentencePatternState.fresh => (
          Colors.white,
          const Color(0xFFF1F4F8),
          const Color(0xFF6B7280),
        ),
      SentencePatternState.completed => (
          const Color(0xFFEFFFF7),
          Colors.white,
          const Color(0xFF10B981),
        ),
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, 3),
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
                  item.jp,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF1F2430),
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.en,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF8E94A1),
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          _CircleIconButton(
            backgroundColor: iconBgColor,
            iconColor: iconColor,
            icon: Icons.volume_up_rounded,
          ),
          const SizedBox(width: 8),
          if (item.state == SentencePatternState.review)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE3A7),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text(
                'REVIEW',
                style: TextStyle(
                  color: Color(0xFF9C5A00),
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.2,
                ),
              ),
            )
          else
            _CircleIconButton(
              backgroundColor: iconBgColor,
              iconColor: iconColor,
              icon: item.state == SentencePatternState.completed
                  ? Icons.check_rounded
                  : Icons.star_border_rounded,
            ),
          const SizedBox(width: 6),
          const Icon(
            Icons.chevron_right_rounded,
            color: Color(0xFFBEC4CD),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.backgroundColor,
    required this.iconColor,
    required this.icon,
  });

  final Color backgroundColor;
  final Color iconColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: 18,
      ),
    );
  }
}
