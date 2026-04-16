import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'widgets/ai_chat_dialog.dart';
import 'widgets/course_progress_card.dart';
import 'widgets/home_header.dart';
import 'widgets/lesson_card.dart';
import 'widgets/recommendation_card.dart';
import 'widgets/task_item_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.displayName = 'Alex',
  });

  final String displayName;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const double _assistantWidth = 148;
  static const double _assistantHeight = 184;
  static const double _assistantPadding = 8;

  Offset? _assistantOffset;
  bool _showAssistant = true;

  Offset _resolvedAssistantOffset(Size size) {
    final maxX = math.max(
      _assistantPadding,
      size.width - _assistantWidth - _assistantPadding,
    );
    final maxY = math.max(
      _assistantPadding,
      size.height - _assistantHeight - _assistantPadding,
    );

    final fallback = Offset(maxX, maxY);
    final current = _assistantOffset ?? fallback;

    return Offset(
      current.dx.clamp(_assistantPadding, maxX).toDouble(),
      current.dy.clamp(_assistantPadding, maxY).toDouble(),
    );
  }

  void _moveAssistant(Size size, Offset delta) {
    final current = _resolvedAssistantOffset(size);
    final maxX = math.max(
      _assistantPadding,
      size.width - _assistantWidth - _assistantPadding,
    );
    final maxY = math.max(
      _assistantPadding,
      size.height - _assistantHeight - _assistantPadding,
    );

    setState(() {
      _assistantOffset = Offset(
        (current.dx + delta.dx).clamp(_assistantPadding, maxX).toDouble(),
        (current.dy + delta.dy).clamp(_assistantPadding, maxY).toDouble(),
      );
    });
  }

  Future<void> _showAssistantMessage() async {
    await showDialog<void>(
      context: context,
      builder: (_) => const AiChatDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final viewportSize = Size(
            constraints.maxWidth,
            constraints.maxHeight,
          );
          final assistantOffset = _resolvedAssistantOffset(viewportSize);

          return Stack(
            children: [
              Positioned.fill(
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
                              'Hello ${widget.displayName} さん',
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
                                    style: theme.textTheme.headlineMedium
                                        ?.copyWith(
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
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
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
                                    imageAsset: 'assets/images/Japan.jpg',
                                  ),
                                  SizedBox(width: 12),
                                  LessonCard(
                                    title: 'Lesson 2: Polite Greetings',
                                    description:
                                        'Learn polite everyday expressions and how to introduce yourself naturally.',
                                    imageAsset:
                                        'assets/images/most Instagrammable places in Kyoto.jpg',
                                  ),
                                  SizedBox(width: 12),
                                  LessonCard(
                                    title: 'Lesson 3: Numbers and Time',
                                    description:
                                        'Practice counting, telling the time, and using numbers in everyday Japanese situations.',
                                    imageAsset: 'assets/images/Mt_ Fuji.jpg',
                                  ),
                                  SizedBox(width: 12),
                                  LessonCard(
                                    title: 'Lesson 4: Family and Friends',
                                    description:
                                        'Build vocabulary for family members, relationships, and casual self-introductions.',
                                    imageAsset: 'assets/images/japan (1).jpg',
                                  ),
                                  SizedBox(width: 12),
                                  LessonCard(
                                    title: 'Lesson 5: Ordering Food',
                                    description:
                                        'Learn useful phrases for restaurants, menus, and ordering meals with confidence.',
                                    imageAsset:
                                        'assets/images/beauty scene.jpg',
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
              ),
              if (_showAssistant)
                Positioned(
                  left: assistantOffset.dx,
                  top: assistantOffset.dy,
                  child: _FloatingAIBear(
                    onClose: () {
                      setState(() {
                        _showAssistant = false;
                      });
                    },
                    onTap: () => _showAssistantMessage(),
                    onPanUpdate: (details) {
                      _moveAssistant(viewportSize, details.delta);
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _FloatingAIBear extends StatelessWidget {
  const _FloatingAIBear({
    required this.onClose,
    required this.onTap,
    required this.onPanUpdate,
  });

  final VoidCallback onClose;
  final VoidCallback onTap;
  final GestureDragUpdateCallback onPanUpdate;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: onPanUpdate,
      child: SizedBox(
        width: 148,
        height: 184,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 0,
              right: 16,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onClose,
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFD27C74),
                        width: 1.5,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x16000000),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: Color(0xFF8C4D49),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 14,
              left: 0,
              right: 0,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(28),
                  child: Container(
                    height: 146,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF8F0),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: const Color(0xFFC56B60),
                        width: 2.5,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x18000000),
                          blurRadius: 16,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.fromLTRB(10, 14, 10, 20),
                    child: const Center(
                      child: _BearMascot(),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFD61F45), Color(0xFFFF7A64)],
                  ),
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33D61F45),
                      blurRadius: 14,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Chat AI',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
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

class _BearMascot extends StatelessWidget {
  const _BearMascot();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 98,
      height: 108,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 10,
            top: 2,
            child: _BearEar(),
          ),
          Positioned(
            right: 10,
            top: 2,
            child: _BearEar(),
          ),
          Positioned(
            left: 14,
            right: 14,
            top: 16,
            child: Container(
              height: 58,
              decoration: BoxDecoration(
                color: const Color(0xFFC45E55),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: const Color(0xFF6E3835),
                  width: 2,
                ),
              ),
            ),
          ),
          Positioned(
            left: 8,
            top: 38,
            child: _BearCheek(),
          ),
          Positioned(
            right: 8,
            top: 38,
            child: _BearCheek(),
          ),
          const Positioned(
            left: 30,
            top: 38,
            child: _BearEye(),
          ),
          const Positioned(
            right: 30,
            top: 38,
            child: _BearEye(),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 49,
            child: Center(
              child: Container(
                width: 12,
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFF512A2B),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            top: 56,
            child: Center(
              child: Icon(
                Icons.remove_rounded,
                color: Color(0xFF512A2B),
                size: 18,
              ),
            ),
          ),
          Positioned(
            left: 22,
            right: 22,
            bottom: 18,
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFA8D5C1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFF5E8077),
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(6, 8, 2, 8),
                      child: _BookMarks(
                        lines: const ['元', 'じ'],
                      ),
                    ),
                  ),
                  Container(
                    width: 2,
                    color: const Color(0xFF5E8077),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(2, 8, 6, 8),
                      child: _BookMarks(
                        lines: const ['イ', 'ン'],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 24,
            child: _BearPaw(),
          ),
          Positioned(
            right: 16,
            bottom: 24,
            child: _BearPaw(),
          ),
          Positioned(
            left: 18,
            bottom: 2,
            child: _BearFoot(),
          ),
          Positioned(
            right: 18,
            bottom: 2,
            child: _BearFoot(),
          ),
          Positioned(
            right: -2,
            bottom: 18,
            child: Transform.rotate(
              angle: -0.8,
              child: Container(
                width: 28,
                height: 14,
                decoration: BoxDecoration(
                  color: const Color(0xFFC45E55),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: const Color(0xFF6E3835),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BearEar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFFFEDDD),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF6E3835),
          width: 2,
        ),
      ),
      child: Center(
        child: Container(
          width: 11,
          height: 11,
          decoration: const BoxDecoration(
            color: Color(0xFF77B39B),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class _BearCheek extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7EE),
        borderRadius: BorderRadius.circular(18),
      ),
    );
  }
}

class _BearEye extends StatelessWidget {
  const _BearEye();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(
            color: Color(0xFF4F2728),
            shape: BoxShape.circle,
          ),
        ),
        Positioned(
          left: 2,
          top: 1,
          child: Container(
            width: 3,
            height: 3,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

class _BearPaw extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 18,
      decoration: BoxDecoration(
        color: const Color(0xFFA54F4D),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

class _BearFoot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: const Color(0xFFA54F4D),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF6E3835),
          width: 1.2,
        ),
      ),
    );
  }
}

class _BookMarks extends StatelessWidget {
  const _BookMarks({required this.lines});

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: lines
          .map(
            (line) => Text(
              line,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: const Color(0xFF49655F),
                fontWeight: FontWeight.w900,
              ),
            ),
          )
          .toList(),
    );
  }
}
