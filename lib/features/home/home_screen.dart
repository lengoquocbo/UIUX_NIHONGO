import 'package:flutter/material.dart';

import 'widgets/course_progress_card.dart';
import 'widgets/home_header.dart';
import 'widgets/lesson_card.dart';
import 'widgets/recommendation_card.dart';
import 'widgets/task_item_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.displayName = 'Alex',
  });

  final String displayName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const HomeHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello $displayName \u3055\u3093',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF8F8A83),
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Your Journey',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF28241F),
                            height: 1,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8E4FE),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.local_fire_department_rounded,
                              size: 14,
                              color: Color(0xFFFF7B37),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '7-day streak!',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: const Color(0xFF564D89),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const CourseProgressCard(),
                  const SizedBox(height: 16),
                  Text(
                    'Current lesson',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF7C746B),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        LessonCard(
                          title: 'Lesson 1: Hiragana Basics (Hiragana)',
                          description:
                              'Learn the fundamental Japanese writing system Hiragana and how to read simple words.',
                        ),
                        SizedBox(width: 12),
                        LessonCard(
                          title: 'Lesson 2: Polite Greetings',
                          description:
                              'Learn polite everyday expressions and how to introduce yourself naturally.',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        'Daily Goals',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF27211C),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '3 / 5 completed',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFFD61F45),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const TaskItemTile(
                    title: 'Review 20 Kanji Flashcards',
                    isDone: true,
                  ),
                  const TaskItemTile(
                    title: 'Listen to 5m Podcast',
                    isDone: true,
                  ),
                  const TaskItemTile(
                    title: 'Complete Grammar Exercise',
                    isDone: true,
                  ),
                  const TaskItemTile(
                    title: 'Write 3 sentences in Keigo',
                  ),
                  const TaskItemTile(
                    title: 'Take a Weekly Mini-Quiz',
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Recommended for You',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF27211C),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        RecommendationCard(
                          label: 'DAILY KANJI',
                          title: 'YUME',
                          subtitle: 'Dream',
                          meta: 'Yume - 1',
                        ),
                        SizedBox(width: 12),
                        RecommendationCard(
                          label: 'LISTENING',
                          title: 'Podcast #4:\nTokyo Life',
                          subtitle: '',
                          meta: '12:04',
                          isPlayable: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
