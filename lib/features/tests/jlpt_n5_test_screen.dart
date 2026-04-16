import 'package:flutter/material.dart';

import 'n5_practice_test_screen.dart';
import 'widgets/test_category_tabs.dart';

class JlptN5TestScreen extends StatefulWidget {
  const JlptN5TestScreen({super.key});

  @override
  State<JlptN5TestScreen> createState() => _JlptN5TestScreenState();
}

class _JlptN5TestScreenState extends State<JlptN5TestScreen> {
  int _selectedTabIndex = 0;

  static const _tabLabels = ['Full Test', 'Mini Test', 'Skill Test'];

  static const _fullTests = [
    _JlptTestCardData(
      title: 'Practice Test 1',
      subtitle: 'Time: 90 Min',
      score: '80',
      leadingIcon: Icons.description_rounded,
      leadingBackgroundColor: Color(0xFFFFE7EA),
    ),
    _JlptTestCardData(
      title: 'Practice Test 2',
      subtitle: 'Time: 90 Min',
      score: '80',
      leadingIcon: Icons.description_rounded,
      leadingBackgroundColor: Color(0xFFFFE7EA),
    ),
    _JlptTestCardData(
      title: 'Practice Test 3',
      subtitle: 'Time: 90 Min',
      score: '80',
      leadingIcon: Icons.description_rounded,
      leadingBackgroundColor: Color(0xFFFFE7EA),
      isLocked: true,
    ),
    _JlptTestCardData(
      title: 'Practice Test 4',
      subtitle: 'Time: 90 Min',
      score: '80',
      leadingIcon: Icons.description_rounded,
      leadingBackgroundColor: Color(0xFFFFE7EA),
      isLocked: true,
    ),
  ];

  static const _miniTests = [
    _JlptTestCardData(
      title: 'Practice Test 1',
      subtitle: 'Time: 45 Min',
      score: '80',
      leadingIcon: Icons.description_rounded,
      leadingBackgroundColor: Color(0xFFFFE7EA),
    ),
    _JlptTestCardData(
      title: 'Practice Test 2',
      subtitle: 'Time: 45 Min',
      score: '80',
      leadingIcon: Icons.description_rounded,
      leadingBackgroundColor: Color(0xFFFFE7EA),
    ),
    _JlptTestCardData(
      title: 'Practice Test 3',
      subtitle: 'Time: 45 Min',
      score: '80',
      leadingIcon: Icons.description_rounded,
      leadingBackgroundColor: Color(0xFFFFE7EA),
      isLocked: true,
    ),
    _JlptTestCardData(
      title: 'Practice Test 4',
      subtitle: 'Time: 45 Min',
      score: '80',
      leadingIcon: Icons.description_rounded,
      leadingBackgroundColor: Color(0xFFFFE7EA),
      isLocked: true,
    ),
  ];

  static const _skillSections = [
    (
      title: 'Vocabulary Modules',
      items: [
        _JlptTestCardData(
          title: 'Vocabulary Test 1',
          subtitle: 'Time: 10 Min',
          score: '19',
          leadingIcon: Icons.description_rounded,
          leadingBackgroundColor: Color(0xFFFFE7EA),
        ),
        _JlptTestCardData(
          title: 'Vocabulary Test 2',
          subtitle: 'Time: 10 Min',
          score: '19',
          leadingIcon: Icons.description_rounded,
          leadingBackgroundColor: Color(0xFFFFE7EA),
        ),
        _JlptTestCardData(
          title: 'Vocabulary Test 3',
          subtitle: 'Time: 10 Min',
          score: '19',
          leadingIcon: Icons.description_rounded,
          leadingBackgroundColor: Color(0xFFFFE7EA),
          isLocked: true,
        ),
        _JlptTestCardData(
          title: 'Vocabulary Test 4',
          subtitle: 'Time: 10 Min',
          score: '19',
          leadingIcon: Icons.description_rounded,
          leadingBackgroundColor: Color(0xFFFFE7EA),
          isLocked: true,
        ),
      ],
    ),
    (
      title: 'Reading Comprehension',
      items: [
        _JlptTestCardData(
          title: 'Reading Test 1',
          subtitle: 'Time: 20 Min',
          score: '19',
          leadingIcon: Icons.description_rounded,
          leadingBackgroundColor: Color(0xFFFFE7EA),
          isLocked: true,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEF4047),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'JLPT N5',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 0.2,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert_rounded),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Container(
              height: 16,
              color: const Color(0xFFEF4047),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TestCategoryTabs(
                      categories: _tabLabels,
                      selectedIndex: _selectedTabIndex,
                      onTap: (index) {
                        setState(() {
                          _selectedTabIndex = index;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    ..._buildCurrentContent(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCurrentContent() {
    switch (_selectedTabIndex) {
      case 0:
        return _fullTests
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _JlptTestCard(
                  data: item,
                  onStart: item.title == 'Practice Test 1'
                      ? () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const N5PracticeTestScreen(),
                            ),
                          );
                        }
                      : null,
                ),
              ),
            )
            .toList();
      case 1:
        return _miniTests
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _JlptTestCard(data: item),
              ),
            )
            .toList();
      default:
        final widgets = <Widget>[];
        for (final section in _skillSections) {
          widgets.add(
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 12),
              child: Text(
                section.title,
                style: const TextStyle(
                  color: Color(0xFF2D3447),
                  fontSize: 24 / 1.3333333333,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          );
          for (final item in section.items) {
            widgets.add(
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _JlptTestCard(data: item),
              ),
            );
          }
          widgets.add(const SizedBox(height: 10));
        }
        return widgets;
    }
  }
}

class _JlptTestCardData {
  const _JlptTestCardData({
    required this.title,
    required this.subtitle,
    required this.score,
    required this.leadingIcon,
    required this.leadingBackgroundColor,
    this.isLocked = false,
  });

  final String title;
  final String subtitle;
  final String score;
  final IconData leadingIcon;
  final Color leadingBackgroundColor;
  final bool isLocked;
}

class _JlptTestCard extends StatelessWidget {
  const _JlptTestCard({
    required this.data,
    this.onStart,
  });

  final _JlptTestCardData data;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final titleColor =
        data.isLocked ? const Color(0xFF777A83) : const Color(0xFF232B3B);
    final metaColor = data.isLocked
        ? const Color(0xFFB0B4BE)
        : const Color(0xFF9AA0AC);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: data.leadingBackgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              data.leadingIcon,
              color: const Color(0xFFEF4047),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        data.title,
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.collections_bookmark_outlined,
                          size: 14,
                          color: data.isLocked
                              ? const Color(0xFFD6DAE1)
                              : const Color(0xFFC9CFDB),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          data.isLocked
                              ? Icons.lock_outline_rounded
                              : Icons.download_for_offline_outlined,
                          size: 14,
                          color: data.isLocked
                              ? const Color(0xFFF09AA2)
                              : const Color(0xFFC9CFDB),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        data.subtitle,
                        style: TextStyle(
                          color: metaColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      'SCORE: ${data.score}',
                      style: const TextStyle(
                        color: Color(0xFFEF5B65),
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 34,
                  child: ElevatedButton(
                    onPressed: data.isLocked ? null : (onStart ?? () {}),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF4047),
                      disabledBackgroundColor: const Color(0xFFF29AA3),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    child: const Text(
                      'Start',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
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
