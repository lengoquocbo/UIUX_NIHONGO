import 'package:flutter/material.dart';

import 'jlpt_n5_test_screen.dart';
import 'widgets/test_category_tabs.dart';
import 'widgets/test_level_tile.dart';
import 'widgets/tests_hero_card.dart';

class TestsScreen extends StatefulWidget {
  const TestsScreen({super.key});

  @override
  State<TestsScreen> createState() => _TestsScreenState();
}

class _TestsScreenState extends State<TestsScreen> {
  int _selectedIndex = 0;

  static const _tabLabels = ['JLPT', 'NAT', 'JFT'];

  static const _jlptLevels = [
    TestLevelData(
      level: 'N5',
      title: 'Start',
      subtitle: 'Tests: 25',
      rightLabel: 'SCORE',
      rightValue: '80',
      accentColor: Color(0xFFF24A56),
      leadingBackgroundColor: Color(0xFFFFDDE1),
    ),
    TestLevelData(
      level: 'N4',
      title: 'Basic Japanese',
      subtitle: 'Tests: 25',
      rightLabel: 'SCORE',
      rightValue: '90',
      accentColor: Color(0xFFF24A56),
      leadingBackgroundColor: Color(0xFFFFDDE1),
    ),
    TestLevelData(
      level: 'N3',
      title: 'Welcome to Japan',
      subtitle: 'Tests: 25',
      rightLabel: 'SCORE',
      rightValue: '95',
      accentColor: Color(0xFFF24A56),
      leadingBackgroundColor: Color(0xFFFFDDE1),
    ),
    TestLevelData(
      level: 'N2',
      title: 'Professional',
      subtitle: 'Tests: 25',
      rightLabel: 'SCORE',
      rightValue: '90',
      accentColor: Color(0xFFF24A56),
      leadingBackgroundColor: Color(0xFFFFDDE1),
    ),
    TestLevelData(
      level: 'N1',
      title: 'Senior',
      subtitle: 'Tests: 25',
      rightLabel: 'SCORE',
      rightValue: '100',
      accentColor: Color(0xFFF24A56),
      leadingBackgroundColor: Color(0xFFFFDDE1),
    ),
  ];

  static const _natLevels = [
    TestLevelData(
      level: 'Q5',
      title: 'START',
      subtitle: 'Tests: 15',
      rightLabel: 'PASSING SCORE',
      rightValue: '80',
      accentColor: Color(0xFFF24A56),
      leadingBackgroundColor: Color(0xFFFFD5D8),
    ),
    TestLevelData(
      level: 'Q4',
      title: 'CONTINUE',
      subtitle: 'Tests: 12',
      rightLabel: 'PASSING SCORE',
      rightValue: '90',
      accentColor: Color(0xFF767CCB),
      leadingBackgroundColor: Color(0xFFDCDDFE),
    ),
    TestLevelData(
      level: 'Q3',
      title: 'START',
      subtitle: 'Tests: 10',
      rightLabel: 'PASSING SCORE',
      rightValue: '95',
      accentColor: Color(0xFFD6808F),
      leadingBackgroundColor: Color(0xFFFFDDE3),
    ),
    TestLevelData(
      level: 'Q2',
      title: 'LOCKED',
      subtitle: 'Tests: 10',
      accentColor: Color(0xFFC9C9C9),
      leadingBackgroundColor: Color(0xFFF2F2F2),
      isLocked: true,
    ),
    TestLevelData(
      level: 'Q1',
      title: 'LOCKED',
      subtitle: 'Tests: 10',
      accentColor: Color(0xFFC9C9C9),
      leadingBackgroundColor: Color(0xFFF2F2F2),
      isLocked: true,
    ),
  ];

  static const _jftLevels = [
    TestLevelData(
      leadingEmoji: '📚',
      title: 'Test 1',
      subtitle: 'Time: 60 Minutes',
      rightLabel: 'PASSING SCORE',
      rightValue: '200',
      accentColor: Color(0xFFE76E6E),
      leadingBackgroundColor: Color(0xFFFFD9D4),
    ),
    TestLevelData(
      leadingEmoji: '🧑🏻‍🏫',
      title: 'Test 2',
      subtitle: 'Time: 60 Minutes',
      rightLabel: 'PASSING SCORE',
      rightValue: '200',
      accentColor: Color(0xFF8D92E5),
      leadingBackgroundColor: Color(0xFFE0E4FF),
    ),
    TestLevelData(
      leadingIcon: Icons.menu_book_outlined,
      title: 'Test 3',
      subtitle: 'Time: 60 Minutes',
      accentColor: Color(0xFFBCBCBC),
      leadingBackgroundColor: Color(0xFFF0F0F0),
      isLocked: true,
    ),
    TestLevelData(
      leadingIcon: Icons.assignment_outlined,
      title: 'Test 4',
      subtitle: 'Time: 60 Minutes',
      accentColor: Color(0xFFBCBCBC),
      leadingBackgroundColor: Color(0xFFF0F0F0),
      isLocked: true,
    ),
    TestLevelData(
      leadingIcon: Icons.location_city_outlined,
      title: 'Test 5',
      subtitle: 'Time: 60 Minutes',
      accentColor: Color(0xFFBCBCBC),
      leadingBackgroundColor: Color(0xFFF0F0F0),
      isLocked: true,
    ),
    TestLevelData(
      leadingIcon: Icons.school_outlined,
      title: 'Test 6',
      subtitle: 'Time: 60 Minutes',
      accentColor: Color(0xFFBCBCBC),
      leadingBackgroundColor: Color(0xFFF0F0F0),
      isLocked: true,
    ),
  ];

  ({String title, String subtitle, List<TestLevelData> items}) get _currentContent {
    switch (_selectedIndex) {
      case 0:
        return (
          title: 'JLPT Mock Test',
          subtitle: 'Master the JLPT-Basic Certification',
          items: _jlptLevels,
        );
      case 1:
        return (
          title: 'NAT Mock Test',
          subtitle: 'Master the NAT-Basic Certification',
          items: _natLevels,
        );
      default:
        return (
          title: 'JFT Mock Test',
          subtitle: 'Master the JFT-Basic Certification',
          items: _jftLevels,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = _currentContent;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 24),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Row(
                children: [
                  const Icon(
                    Icons.menu_rounded,
                    color: Color(0xFF5B5859),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Test Center',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: const Color(0xFF231F20),
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const Spacer(),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFE3E6),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        'JD',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: const Color(0xFFEF4047),
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            TestCategoryTabs(
              categories: _tabLabels,
              selectedIndex: _selectedIndex,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
            const SizedBox(height: 18),
            TestsHeroCard(
              title: content.title,
              subtitle: content.subtitle,
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < content.items.length; i++) ...[
              TestLevelTile(
                data: content.items[i],
                onTap: _buildTileTapHandler(context, i),
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  VoidCallback? _buildTileTapHandler(BuildContext context, int index) {
    final isJlptN5 = _selectedIndex == 0 && index == 0;
    if (!isJlptN5) {
      return null;
    }

    return () {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const JlptN5TestScreen(),
        ),
      );
    };
  }
}
