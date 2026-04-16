import 'package:flutter/material.dart';

import 'course_lesson_screen.dart';

class N5CourseRoadmapScreen extends StatelessWidget {
  const N5CourseRoadmapScreen({super.key});

  static final List<_RoadmapStage> _stages = List<_RoadmapStage>.generate(36, (
    index,
  ) {
    if (index == 0) {
      return const _RoadmapStage(
        title: 'N5 Beginner Intro',
        subtitle: 'Start here and learn the study flow',
        kind: _RoadmapStageKind.intro,
        isUnlocked: true,
        lessonNumber: 0,
      );
    }

    final lessonNumber = index <= 30 ? index : index - 5;
    final isReview = index > 0 && index < 36 && index % 6 == 0;

    if (isReview) {
      final reviewTarget = (index ~/ 6) * 5;
      return _RoadmapStage(
        title: 'Review Lesson $reviewTarget',
        subtitle: 'Quick recap before the next block',
        kind: _RoadmapStageKind.review,
        isUnlocked: reviewTarget <= 5,
        lessonNumber: reviewTarget,
      );
    }

    return _RoadmapStage(
      title: 'N5 Lesson $lessonNumber',
      subtitle: _lessonSubtitle(lessonNumber),
      kind: _RoadmapStageKind.lesson,
      isUnlocked: lessonNumber <= 5,
      lessonNumber: lessonNumber,
    );
  });

  const N5CourseRoadmapScreen._();

  static String _lessonSubtitle(int lessonNumber) {
    const topics = [
      'Greetings and self introduction',
      'Numbers and classroom words',
      'Basic particles and sentence order',
      'Daily routine verbs',
      'Family and simple descriptions',
      'Time, dates, and schedules',
      'Directions and places',
      'Shopping and money',
      'Food and restaurant basics',
      'Likes, dislikes, and hobbies',
    ];
    return topics[(lessonNumber - 1) % topics.length];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F2FB),
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned.fill(child: _RoadmapBackground()),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      ),
                      Expanded(
                        child: Text(
                          'N5 Roadmap',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: const Color(0xFF1F2230),
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.more_vert_rounded),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFFFFF), Color(0xFFF3EAFE)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x14000000),
                          blurRadius: 24,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Free N5 Learning Path',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: const Color(0xFF1E2230),
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '30 lessons, review checkpoints, and a clear order to follow.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF676C7A),
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: const [
                            Expanded(
                              child: _StatPill(
                                label: 'Unlocked',
                                value: '5 Lessons',
                                icon: Icons.lock_open_rounded,
                                color: Color(0xFF12A16A),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: _StatPill(
                                label: 'Current Goal',
                                value: 'Reach Review 1',
                                icon: Icons.flag_rounded,
                                color: Color(0xFFD3143A),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                    itemCount: _stages.length,
                    itemBuilder: (context, index) {
                      final stage = _stages[index];
                      return _RoadmapTimelineTile(
                        stage: stage,
                        index: index,
                        isLast: index == _stages.length - 1,
                        onTap: stage.isUnlocked
                            ? () => _handleStageTap(context, stage)
                            : null,
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleStageTap(BuildContext context, _RoadmapStage stage) {
    if (stage.kind == _RoadmapStageKind.lesson && stage.lessonNumber == 1) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const CourseLessonScreen(),
        ),
      );
    }
  }
}

class _RoadmapBackground extends StatelessWidget {
  const _RoadmapBackground();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -30,
            right: -10,
            child: Container(
              width: 170,
              height: 120,
              decoration: BoxDecoration(
                color: const Color(0x1FD88FFF),
                borderRadius: BorderRadius.circular(40),
              ),
            ),
          ),
          Positioned(
            top: 220,
            left: -50,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: const Color(0x16C589FF),
                borderRadius: BorderRadius.circular(48),
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            right: -30,
            child: Container(
              width: 210,
              height: 240,
              decoration: BoxDecoration(
                color: const Color(0x18B394FF),
                borderRadius: BorderRadius.circular(56),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoadmapTimelineTile extends StatelessWidget {
  const _RoadmapTimelineTile({
    required this.stage,
    required this.index,
    required this.isLast,
    this.onTap,
  });

  final _RoadmapStage stage;
  final int index;
  final bool isLast;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isLeft = index.isEven;
    final accent = switch (stage.kind) {
      _RoadmapStageKind.intro => const Color(0xFF2C7A9A),
      _RoadmapStageKind.review => const Color(0xFF7B61FF),
      _RoadmapStageKind.lesson => const Color(0xFFD3143A),
    };

    return SizedBox(
      height: 110,
      child: Row(
        children: [
          Expanded(
            child: isLeft
                ? _StageCard(
                    stage: stage,
                    accent: accent,
                    alignLeft: true,
                    onTap: onTap,
                  )
                : const SizedBox.shrink(),
          ),
          SizedBox(
            width: 56,
            child: Column(
              children: [
                Container(
                  width: 6,
                  height: 14,
                  decoration: BoxDecoration(
                    color: index == 0
                        ? Colors.transparent
                        : const Color(0xFFD8C7EA),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: stage.isUnlocked
                        ? accent.withValues(alpha: 0.16)
                        : const Color(0xFFF0EEF2),
                    border: Border.all(
                      color: stage.isUnlocked
                          ? accent
                          : const Color(0xFFD8D2D8),
                      width: 2,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x12000000),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: stage.isUnlocked
                            ? accent
                            : const Color(0xFFA49DA6),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 6,
                    margin: const EdgeInsets.only(top: 4),
                    decoration: BoxDecoration(
                      color: isLast
                          ? Colors.transparent
                          : const Color(0xFFD8C7EA),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: isLeft
                ? const SizedBox.shrink()
                : _StageCard(
                    stage: stage,
                    accent: accent,
                    alignLeft: false,
                    onTap: onTap,
                  ),
          ),
        ],
      ),
    );
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({
    required this.stage,
    required this.accent,
    required this.alignLeft,
    this.onTap,
  });

  final _RoadmapStage stage;
  final Color accent;
  final bool alignLeft;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignLeft ? Alignment.centerLeft : Alignment.centerRight,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 150),
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color:
                  Colors.white.withValues(alpha: stage.isUnlocked ? 0.96 : 0.76),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: stage.isUnlocked ? accent : const Color(0xFFD7D1D8),
                width: 1.5,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x12000000),
                  blurRadius: 16,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        stage.title,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: const Color(0xFF1D2230),
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                    if (!stage.isUnlocked)
                      const Icon(
                        Icons.lock_rounded,
                        size: 16,
                        color: Color(0xFFA6A0AA),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  stage.subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF747A87),
                        height: 1.35,
                      ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: stage.isUnlocked
                        ? accent.withValues(alpha: 0.1)
                        : const Color(0xFFF2F0F3),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    stage.isUnlocked ? 'Start' : 'Locked',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color:
                              stage.isUnlocked ? accent : const Color(0xFFA49DA6),
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: const Color(0xFF888E9A),
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: const Color(0xFF1E2230),
                        fontWeight: FontWeight.w900,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _RoadmapStageKind { intro, lesson, review }

class _RoadmapStage {
  const _RoadmapStage({
    required this.title,
    required this.subtitle,
    required this.kind,
    required this.isUnlocked,
    required this.lessonNumber,
  });

  final String title;
  final String subtitle;
  final _RoadmapStageKind kind;
  final bool isUnlocked;
  final int lessonNumber;
}
