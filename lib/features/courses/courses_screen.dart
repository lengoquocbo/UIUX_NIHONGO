import 'package:flutter/material.dart';

import 'course_purchase_screen.dart';
import 'n5_course_roadmap_screen.dart';
import 'widgets/course_banner_card.dart';
import 'widgets/course_list_tile.dart';
import 'widgets/favorite_course_card.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  static const _favoriteCourses = [
    FavoriteCourseData(
      title: 'Basic IT Japanese Vocab',
      price: '\$19.60',
      oldPrice: '\$26.60',
      rating: '5.0',
      badgeText: 'popular',
      imageAsset: 'assets/images/Japan.jpg',
    ),
    FavoriteCourseData(
      title: 'Conquer N4 Kanji Fast',
      price: '\$19.60',
      oldPrice: '\$26.60',
      rating: '5.0',
      badgeText: 'popular',
      imageAsset: 'assets/images/Mt_ Fuji.jpg',
    ),
    FavoriteCourseData(
      title: 'Daily Conversation Starter',
      price: '\$24.90',
      oldPrice: '\$31.90',
      rating: '4.9',
      badgeText: 'new',
      imageAsset: 'assets/images/yama.jpg',
    ),
    FavoriteCourseData(
      title: 'Japanese for Travel',
      price: '\$21.50',
      oldPrice: '\$28.00',
      rating: '4.8',
      badgeText: 'hot',
      imageAsset: 'assets/images/most Instagrammable places in Kyoto.jpg',
    ),
    FavoriteCourseData(
      title: 'Kana Writing Drill',
      price: '\$16.90',
      oldPrice: '\$22.90',
      rating: '5.0',
      badgeText: 'best',
      imageAsset: 'assets/images/Japan.jpg',
    ),
    FavoriteCourseData(
      title: 'Listening in Tokyo Life',
      price: '\$27.40',
      oldPrice: '\$34.90',
      rating: '4.9',
      badgeText: 'top',
      imageAsset: 'assets/images/download (14).jpg',
    ),
    FavoriteCourseData(
      title: 'Business Email Basics',
      price: '\$29.90',
      oldPrice: '\$39.90',
      rating: '4.8',
      badgeText: 'pro',
      imageAsset: 'assets/images/challenge_intro.jpg',
    ),
  ];

  static const _courses = [
    CourseListItemData(
      level: 'N5',
      title: 'N5 Beginner',
      meta: '40+ lessons - 4+ hours',
      progress: 0.66,
      imageAsset: 'assets/images/yama.jpg',
    ),
    CourseListItemData(
      level: 'N3',
      title: 'Master JLPT N3 Kanji',
      meta: '45 lessons - 5+ hours',
      progress: 0.24,
      imageAsset: 'assets/images/Japan.jpg',
    ),
    CourseListItemData(
      level: 'N4',
      title: 'Essential N4 IT',
      meta: '12 videos - 2 hours',
      progress: 0,
      imageAsset: 'assets/images/challenge_intro.jpg',
    ),
    CourseListItemData(
      level: 'N1',
      title: 'Workplace Japanese Skills',
      meta: '15 challenges',
      progress: 0.08,
      imageAsset: 'assets/images/beauty scene.jpg',
    ),
    CourseListItemData(
      level: 'N1',
      title: 'N1 Business Tech',
      meta: '6 chapters',
      progress: 0.22,
      imageAsset: 'assets/images/download (14).jpg',
    ),
    CourseListItemData(
      level: 'N3',
      title: 'Ho-Ren-So Practice Basics',
      meta: '10 lessons - 2+ hours',
      progress: 0.8,
      imageAsset: 'assets/images/download (15).jpg',
    ),
    CourseListItemData(
      level: 'N2',
      title: 'Shuukatsu Interview',
      meta: '12 lessons - 5+ hours',
      progress: 0.28,
      imageAsset: 'assets/images/most Instagrammable places in Kyoto.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: Stack(
        children: [
          const _CoursesBackdrop(),
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(10, 12, 10, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LEARNING JOURNEY',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: const Color(0x996B6664),
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.9,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'COURSES',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: const Color(0xFF1F2228),
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.1,
                    height: 0.95,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  height: 42,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE7E0DD)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.search_rounded,
                        color: Color(0xFFAAA5A8),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Search courses',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFA29BA0),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                CourseBannerCard(
                  onTap: () => _openPurchase(
                    context,
                    title: 'N4 Beginner',
                    price: '\$50',
                  ),
                ),
                const SizedBox(height: 16),
                _SectionTitle(label: 'FAVORITE'),
                const SizedBox(height: 10),
                SizedBox(
                  height: 212,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _favoriteCourses.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final item = _favoriteCourses[index];
                      return FavoriteCourseCard(
                        data: item,
                        onTap: () => _handleCourseTap(
                          context,
                          level: index == 0 ? 'N4' : 'N4',
                          title: item.title,
                          price: item.price,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                _SectionTitle(label: 'COURSES'),
                const SizedBox(height: 10),
                for (final course in _courses) ...[
                  CourseListTile(
                    data: course,
                    onTap: () => _handleCourseTap(
                      context,
                      level: course.level,
                      title: course.title,
                      price: _priceForLevel(course.level),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleCourseTap(
    BuildContext context, {
    required String level,
    required String title,
    required String price,
  }) {
    if (level == 'N5') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const N5CourseRoadmapScreen(),
        ),
      );
      return;
    }

    _openPurchase(
      context,
      title: title,
      price: price,
    );
  }

  void _openPurchase(
    BuildContext context, {
    required String title,
    required String price,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CoursePurchaseScreen(
          title: title,
          price: price,
        ),
      ),
    );
  }

  String _priceForLevel(String level) {
    switch (level) {
      case 'N1':
        return '\$79';
      case 'N2':
        return '\$65';
      case 'N3':
        return '\$59';
      case 'N4':
        return '\$50';
      default:
        return 'Free';
    }
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: const Color(0xFF181A1F),
                fontWeight: FontWeight.w900,
                letterSpacing: 0.3,
              ),
        ),
        const SizedBox(height: 3),
        Container(
          width: 86,
          height: 4,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFE9183A), Color(0xFFFC6174)],
            ),
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ],
    );
  }
}

class _CoursesBackdrop extends StatelessWidget {
  const _CoursesBackdrop();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -34,
            right: -24,
            child: Container(
              width: 168,
              height: 92,
              decoration: BoxDecoration(
                color: const Color(0x14E84968),
                borderRadius: BorderRadius.circular(60),
              ),
            ),
          ),
          const Positioned(
            top: 168,
            right: 10,
            child: _Watermark(
              text: '\u65E5',
              fontSize: 120,
            ),
          ),
          const Positioned(
            top: 560,
            left: -8,
            child: _Watermark(
              text: '\u6F22',
              fontSize: 104,
            ),
          ),
          const Positioned(
            top: 872,
            right: 8,
            child: _Watermark(
              text: 'N2',
              fontSize: 84,
            ),
          ),
        ],
      ),
    );
  }
}

class _Watermark extends StatelessWidget {
  const _Watermark({
    required this.text,
    required this.fontSize,
  });

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: const Color(0x0D780015),
        fontSize: fontSize,
        fontWeight: FontWeight.w900,
        height: 1,
      ),
    );
  }
}
