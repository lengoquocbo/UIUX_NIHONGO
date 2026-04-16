import 'package:flutter/material.dart';

enum _LessonModule { grammar, kanji, listening, reading }

class CourseLessonScreen extends StatefulWidget {
  const CourseLessonScreen({super.key});

  @override
  State<CourseLessonScreen> createState() => _CourseLessonScreenState();
}

class _CourseLessonScreenState extends State<CourseLessonScreen> {
  static const String _lessonHeroImage = 'assets/images/yama.jpg';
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
      title: 'Morning greeting at school',
      prompt: 'Listen and choose the correct greeting.',
      context: 'Daily life conversation • N5',
      imageAsset: 'assets/images/beauty scene.jpg',
      options: ['A', 'B', 'C', 'D', 'E', 'F'],
    ),
    _ListeningQuestion(
      title: 'Small talk before class',
      prompt: 'Choose the response that matches the conversation.',
      context: 'Everyday speaking • N5',
      imageAsset: 'assets/images/challenge_intro.jpg',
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
            height: 196,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x16000000),
                  blurRadius: 18,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      _CourseLessonScreenState._lessonHeroImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0x99312B39),
                          Color(0xCC6B3550),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 18,
                  top: 20,
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.ondemand_video_rounded,
                          color: Colors.white,
                          size: 34,
                        ),
                        SizedBox(height: 8),
                        Icon(
                          Icons.play_circle_fill_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18),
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
                        'TIENG NHAT CAN BAN',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Video lesson • N5 beginner',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.86),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(
                            Icons.play_circle_fill_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '12 min',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x10000000),
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'Lesson progress',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: const Color(0xFF35303C),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '35%',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: const Color(0xFFE51639),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: 0.35,
                    minHeight: 8,
                    backgroundColor: const Color(0xFFE9E4E8),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFFE51639),
                    ),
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
                height: 164,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  image: DecorationImage(
                    image: AssetImage(question.imageAsset),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0x662D2330),
                              Color(0xB3362845),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 14,
                      top: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE6E8),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Listening',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: const Color(0xFFD61F45),
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 16,
                      top: 18,
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.headphones_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            question.title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            question.context,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.88),
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
                  '2月14日は、日本ではバレンタインの日です。 '
                  '女の人が好きな男の人へチョコレートなどのプレゼントをする日になりました。 '
                  'でも、ブラジルでは、6月12日が「恋人の日」と呼ばれます。',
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
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE51639),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                'Complete',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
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
    required this.title,
    required this.prompt,
    required this.context,
    required this.imageAsset,
    required this.options,
  });

  final String title;
  final String prompt;
  final String context;
  final String imageAsset;
  final List<String> options;
}
