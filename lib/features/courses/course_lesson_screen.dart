import 'package:flutter/material.dart';

enum _LessonModule { grammar, kanji, listening, reading }

class CourseLessonScreen extends StatefulWidget {
  const CourseLessonScreen({super.key});

  @override
  State<CourseLessonScreen> createState() => _CourseLessonScreenState();
}

class _CourseLessonScreenState extends State<CourseLessonScreen> {
  _LessonModule _currentModule = _LessonModule.grammar;
  int _kanjiIndex = 0;
  int _listeningIndex = 0;

  static const _grammarPatterns = [
    '~naidesu, ~nara',
    '~to, ~kedo',
    '~kara ~ni kakete',
    '~made',
  ];

  static const _kanjiCards = [
    _KanjiCardData(
      kanji: '\u65E5',
      reading: 'nichi / hi',
      meaning: 'sun',
      example: 'watashi wa mainichi benkyou shimasu',
      accent: Color(0xFFE85A72),
      icon: Icons.light_mode_rounded,
    ),
    _KanjiCardData(
      kanji: '\u53CB',
      reading: 'tomo / yuu',
      meaning: 'friend',
      example: 'watashi no tomodachi wa yasashii desu',
      accent: Color(0xFFEE6D62),
      icon: Icons.people_alt_rounded,
    ),
    _KanjiCardData(
      kanji: '\u706B',
      reading: 'ka / hi',
      meaning: 'fire',
      example: 'hi wa atsui desu',
      accent: Color(0xFFFF7A59),
      icon: Icons.local_fire_department_rounded,
    ),
    _KanjiCardData(
      kanji: '\u6C34',
      reading: 'sui / mizu',
      meaning: 'water',
      example: 'mizu o nomimasu',
      accent: Color(0xFF4E9CFF),
      icon: Icons.water_drop_rounded,
    ),
    _KanjiCardData(
      kanji: '\u6728',
      reading: 'moku / ki',
      meaning: 'tree',
      example: 'ki no shita de yasumimasu',
      accent: Color(0xFF6DBB75),
      icon: Icons.park_rounded,
    ),
    _KanjiCardData(
      kanji: '\u91D1',
      reading: 'kin / kane',
      meaning: 'gold, money',
      example: 'okane ga hitsuyou desu',
      accent: Color(0xFFF2B544),
      icon: Icons.payments_rounded,
    ),
    _KanjiCardData(
      kanji: '\u571F',
      reading: 'do / tsuchi',
      meaning: 'earth',
      example: 'tsuchi wa kuroi desu',
      accent: Color(0xFFC78A58),
      icon: Icons.terrain_rounded,
    ),
    _KanjiCardData(
      kanji: '\u5B66',
      reading: 'gaku / mana',
      meaning: 'study',
      example: 'gakkou de benkyou shimasu',
      accent: Color(0xFF8B70FF),
      icon: Icons.menu_book_rounded,
    ),
    _KanjiCardData(
      kanji: '\u5148',
      reading: 'sen / saki',
      meaning: 'previous, ahead',
      example: 'sensei wa saki ni kimashita',
      accent: Color(0xFFEF5C92),
      icon: Icons.trending_up_rounded,
    ),
  ];

  static const _listeningQuestions = [
    _ListeningQuestion(
      prompt: 'Listen and choose the correct greeting.',
      options: ['A', 'B', 'C', 'D', 'E', 'F'],
    ),
    _ListeningQuestion(
      prompt: 'Choose the response that matches the conversation.',
      options: ['A', 'B', 'C'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F4F6),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 18,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFD5153B)),
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      color: Color(0xFFD5153B),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'TokyoNihongo',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: const Color(0xFFD5153B),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none_rounded),
                  ),
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFFE8B980),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Color(0xFF7F7B8C),
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.more_vert_rounded,
                            color: Color(0xFF7F7B8C),
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _buildModuleBody(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _LessonBottomNav(
                      currentModule: _currentModule,
                      onSelected: (module) {
                        setState(() {
                          _currentModule = module;
                        });
                      },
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

  Widget _buildModuleBody() {
    switch (_currentModule) {
      case _LessonModule.grammar:
        return const _GrammarModule(key: ValueKey('grammar'));
      case _LessonModule.kanji:
        return _KanjiModule(
          key: const ValueKey('kanji'),
          data: _kanjiCards[_kanjiIndex],
          onPrevious: _kanjiIndex == 0
              ? null
              : () => setState(() => _kanjiIndex -= 1),
          onNext: _kanjiIndex == _kanjiCards.length - 1
              ? null
              : () => setState(() => _kanjiIndex += 1),
        );
      case _LessonModule.listening:
        return _ListeningModule(
          key: const ValueKey('listening'),
          question: _listeningQuestions[_listeningIndex],
          pageIndex: _listeningIndex,
          pageCount: _listeningQuestions.length,
          onPrevious: _listeningIndex == 0
              ? null
              : () => setState(() => _listeningIndex -= 1),
          onNext: _listeningIndex == _listeningQuestions.length - 1
              ? null
              : () => setState(() => _listeningIndex += 1),
        );
      case _LessonModule.reading:
        return const _ReadingModule(key: ValueKey('reading'));
    }
  }
}

class _GrammarModule extends StatelessWidget {
  const _GrammarModule({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFE51639),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text(
                'Lesson 1',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            height: 128,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF393646), Color(0xFF9B4E65)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 16,
                  top: 16,
                  bottom: 16,
                  child: Container(
                    width: 92,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.ondemand_video_rounded,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE51639),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'Lesson 1',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'TIE\u0302NG NHA\u0323T C\u0102N BA\u0309N',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        'Luyen tu N3',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          for (final item in _CourseLessonScreenState._grammarPatterns) ...[
            Text(
              item,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: const Color(0xFF1F2230),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _KanjiModule extends StatelessWidget {
  const _KanjiModule({
    super.key,
    required this.data,
    this.onPrevious,
    this.onNext,
  });

  final _KanjiCardData data;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 124,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(
                    colors: [data.accent.withValues(alpha: 0.85), data.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Icon(data.icon, color: Colors.white, size: 52),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _InfoChip(label: 'vocabulary'),
                  _InfoChip(label: 'meaning'),
                  _InfoChip(label: data.meaning),
                  _InfoChip(label: 'example'),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                data.kanji,
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.w900,
                  color: data.accent,
                  height: 1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                data.reading,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF1F2230),
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                data.example,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF737887),
                    ),
              ),
            ],
          ),
        ),
        const Spacer(),
        Row(
          children: [
            _CircleActionButton(
              icon: Icons.arrow_back_rounded,
              onTap: onPrevious,
            ),
            const Spacer(),
            _CircleActionButton(
              icon: Icons.arrow_forward_rounded,
              onTap: onNext,
            ),
          ],
        ),
      ],
    );
  }
}

class _ListeningModule extends StatelessWidget {
  const _ListeningModule({
    super.key,
    required this.question,
    required this.pageIndex,
    required this.pageCount,
    this.onPrevious,
    this.onNext,
  });

  final _ListeningQuestion question;
  final int pageIndex;
  final int pageCount;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 132,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7FA),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE4E1E7)),
                ),
                child: const Icon(
                  Icons.library_music_rounded,
                  color: Color(0xFF9197A4),
                  size: 54,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                question.prompt,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF1E2230),
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.skip_previous_rounded, color: Color(0xFF7A7F8D)),
                  SizedBox(width: 10),
                  Icon(Icons.volume_up_rounded, color: Color(0xFF3B74FF)),
                  SizedBox(width: 10),
                  Icon(Icons.skip_next_rounded, color: Color(0xFF7A7F8D)),
                ],
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: question.options
                    .map(
                      (option) => Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFB05CFF),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x44585EFF),
                              blurRadius: 14,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            option,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
        const Spacer(),
        Row(
          children: [
            _CircleActionButton(
              icon: Icons.arrow_back_rounded,
              onTap: onPrevious,
            ),
            const Spacer(),
            Text(
              '${pageIndex + 1}/$pageCount',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: const Color(0xFF717786),
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const Spacer(),
            _CircleActionButton(
              icon: Icons.arrow_forward_rounded,
              onTap: onNext,
            ),
          ],
        ),
      ],
    );
  }
}

class _ReadingModule extends StatelessWidget {
  const _ReadingModule({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Align(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFE51639),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text(
                'Lesson 1',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x12000000),
                  blurRadius: 20,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '2gatsu 14ka wa, Nihon de wa Valentine no hi desu. '
                  'Onna no hito ga suki na otoko no hito e chocolate nado no present o suru hi ni narimashita. '
                  'Demo Burajiru de wa, 6gatsu 12nichi ga "Koibito no hi" to yobaremasu.',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.7,
                    color: Color(0xFF1F2230),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Burajiru de wa, dare ga dare ni nani o okurimasu ka?',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.7,
                    color: Color(0xFF1F2230),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 18),
                for (final option in const [
                  '(A) Women send chocolate to men they like.',
                  '(B) Men send chocolate to women they like.',
                  '(C) Lovers send photo frames.',
                  '(D) Everyone sends photo frames.',
                ]) ...[
                  Text(
                    option,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.55,
                      color: Color(0xFF313644),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _AnswerChoice(label: 'A'),
                    _AnswerChoice(label: 'B'),
                    _AnswerChoice(label: 'C'),
                    _AnswerChoice(label: 'D'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonBottomNav extends StatelessWidget {
  const _LessonBottomNav({
    required this.currentModule,
    required this.onSelected,
  });

  final _LessonModule currentModule;
  final ValueChanged<_LessonModule> onSelected;

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        module: _LessonModule.grammar,
        icon: Icons.auto_stories_outlined,
        activeIcon: Icons.auto_stories_rounded,
      ),
      (
        module: _LessonModule.kanji,
        icon: Icons.draw_outlined,
        activeIcon: Icons.draw_rounded,
      ),
      (
        module: _LessonModule.listening,
        icon: Icons.headphones_outlined,
        activeIcon: Icons.headphones_rounded,
      ),
      (
        module: _LessonModule.reading,
        icon: Icons.menu_book_outlined,
        activeIcon: Icons.menu_book_rounded,
      ),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x16000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: items.map((item) {
          final isActive = item.module == currentModule;
          return GestureDetector(
            onTap: () => onSelected(item.module),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 54,
              height: 46,
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFFFFE8ED)
                    : const Color(0xFFF8F8FA),
                borderRadius: BorderRadius.circular(16),
                boxShadow: isActive
                    ? const [
                        BoxShadow(
                          color: Color(0x2EDB3756),
                          blurRadius: 16,
                          offset: Offset(0, 6),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                isActive ? item.activeIcon : item.icon,
                color: isActive
                    ? const Color(0xFFD5153B)
                    : const Color(0xFF7E8390),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  const _CircleActionButton({
    required this.icon,
    this.onTap,
  });

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: onTap == null ? const Color(0xFFF1EFF3) : Colors.white,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Color(0x12000000),
              blurRadius: 10,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: onTap == null ? const Color(0xFFA2A7B3) : const Color(0xFF515665),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFE51639),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AnswerChoice extends StatelessWidget {
  const _AnswerChoice({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFFAB82FF),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x339975FF),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}

class _KanjiCardData {
  const _KanjiCardData({
    required this.kanji,
    required this.reading,
    required this.meaning,
    required this.example,
    required this.accent,
    required this.icon,
  });

  final String kanji;
  final String reading;
  final String meaning;
  final String example;
  final Color accent;
  final IconData icon;
}

class _ListeningQuestion {
  const _ListeningQuestion({
    required this.prompt,
    required this.options,
  });

  final String prompt;
  final List<String> options;
}
