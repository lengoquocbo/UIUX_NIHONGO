import 'package:flutter/material.dart';

import 'kanji_word_list_screen.dart';
import 'kanji_flashcard_screen.dart';
import 'kanji_writing_practice_screen.dart';
import 'widgets/kanji_level_card.dart';

class KanjiPracticeScreen extends StatelessWidget {
  const KanjiPracticeScreen({super.key});

  static const _n5Items = [
    KanjiWordEntry(
      label: '\u65E5 (DAY/SUN)',
      practice: KanjiWritingPracticeData(
        kanji: '\u65E5',
        meaning: 'Sun / Day',
        level: 'JLPT N5',
        strokeCount: 4,
        kunyomi: ['\u3072', '\u3073', '\u304B'],
        onyomi: ['\u30CB\u30C1', '\u30B8\u30C4'],
      ),
      flashcard: KanjiFlashcardData(
        kanji: '\u65E5',
        reading: '\u3072',
        level: 'JLPT N5',
        meaning: 'Sun / Day',
        mnemonic: 'Think of the square shape as the sun framed in the sky over one full day.',
        example: 'Example: \u65E5\u66DC\u65E5 means Sunday.',
      ),
    ),
    KanjiWordEntry(
      label: '\u6708 (MONTH/MOON)',
      practice: KanjiWritingPracticeData(
        kanji: '\u6708',
        meaning: 'Month',
        level: 'JLPT N5',
        strokeCount: 4,
        kunyomi: ['\u3064\u304D'],
        onyomi: ['\u30B2\u30C4', '\u30AC\u30C4'],
      ),
      flashcard: KanjiFlashcardData(
        kanji: '\u6708',
        reading: '\u3064\u304D',
        level: 'JLPT N5',
        meaning: 'Month',
        mnemonic: 'The shape resembles a crescent moon tucked inside a window.',
        example: 'Example: \u4E00\u6708 means January.',
      ),
    ),
    KanjiWordEntry(
      label: '\u706B (FIRE)',
      practice: KanjiWritingPracticeData(
        kanji: '\u706B',
        meaning: 'Fire',
        level: 'JLPT N5',
        strokeCount: 4,
        kunyomi: ['\u3072', '\u307B-'],
        onyomi: ['\u30AB'],
      ),
      flashcard: KanjiFlashcardData(
        kanji: '\u706B',
        reading: '\u3072',
        level: 'JLPT N5',
        meaning: 'Fire',
        mnemonic: 'The strokes spread like sparks rising from a central flame.',
        example: 'Example: \u706B\u5C71 means volcano.',
      ),
    ),
    KanjiWordEntry(
      label: '\u6C34 (WATER)',
      practice: KanjiWritingPracticeData(
        kanji: '\u6C34',
        meaning: 'Water',
        level: 'JLPT N5',
        strokeCount: 4,
        kunyomi: ['\u307F\u305A'],
        onyomi: ['\u30B9\u30A4'],
      ),
      flashcard: KanjiFlashcardData(
        kanji: '\u6C34',
        reading: '\u307F\u305A',
        level: 'JLPT N5',
        meaning: 'Water',
        mnemonic: 'The side strokes look like drops splashing away from a stream.',
        example: 'Example: \u6C34\u66DC\u65E5 means Wednesday.',
      ),
    ),
    KanjiWordEntry(
      label: '\u6728 (TREE)',
      practice: KanjiWritingPracticeData(
        kanji: '\u6728',
        meaning: 'Tree',
        level: 'JLPT N5',
        strokeCount: 4,
        kunyomi: ['\u304D', '\u3053-'],
        onyomi: ['\u30DC\u30AF', '\u30E2\u30AF'],
      ),
      flashcard: KanjiFlashcardData(
        kanji: '\u6728',
        reading: '\u304D',
        level: 'JLPT N5',
        meaning: 'Tree',
        mnemonic: 'A vertical trunk with spreading branches makes this tree easy to picture.',
        example: 'Example: \u6728\u66DC\u65E5 means Thursday.',
      ),
    ),
    KanjiWordEntry(label: 'KIN (GOLD/MONEY)'),
    KanjiWordEntry(label: 'TSUCHI (EARTH)'),
    KanjiWordEntry(label: 'TOSHI (YEAR)'),
    KanjiWordEntry(label: 'TOKI (TIME/HOUR)'),
    KanjiWordEntry(label: 'FUN (MINUTE)'),
    KanjiWordEntry(label: 'IMA (NOW)'),
    KanjiWordEntry(label: 'SAKI (PREVIOUS)'),
    KanjiWordEntry(label: 'MAI (EVERY)'),
    KanjiWordEntry(label: 'GAKU (STUDY)'),
    KanjiWordEntry(label: 'KOU (SCHOOL)'),
    KanjiWordEntry(label: 'SENSEI (TEACHER/PREVIOUS)'),
    KanjiWordEntry(label: 'KAI (MEET)'),
    KanjiWordEntry(label: 'SHA (COMPANY)'),
    KanjiWordEntry(label: 'IN (MEMBER)'),
    KanjiWordEntry(label: 'HON (BOOK)'),
    KanjiWordEntry(label: 'GO (LANGUAGE)'),
    KanjiWordEntry(label: 'BUN (SENTENCE)'),
    KanjiWordEntry(label: 'JI (CHARACTER)'),
    KanjiWordEntry(label: 'IKU (GO)'),
    KanjiWordEntry(label: 'KURU (COME)'),
    KanjiWordEntry(label: 'IU (SAY)'),
    KanjiWordEntry(label: 'TABERU (EAT)'),
    KanjiWordEntry(label: 'KAU (BUY)'),
    KanjiWordEntry(label: 'YOMU (READ)'),
  ];

  static const _n4Items = [
    KanjiWordEntry(label: 'ASA (MORNING)'),
    KanjiWordEntry(label: 'HIRU (NOON)'),
    KanjiWordEntry(label: 'YORU (NIGHT)'),
    KanjiWordEntry(label: 'DENSHA (TRAIN)'),
    KanjiWordEntry(label: 'EKI (STATION)'),
    KanjiWordEntry(label: 'MACHI (TOWN)'),
    KanjiWordEntry(label: 'MICHI (ROAD)'),
    KanjiWordEntry(label: 'BYOUIN (HOSPITAL)'),
    KanjiWordEntry(label: 'GINKOU (BANK)'),
    KanjiWordEntry(label: 'YUUBIN (POST OFFICE)'),
    KanjiWordEntry(label: 'RYOKOU (TRAVEL)'),
    KanjiWordEntry(label: 'TENKI (WEATHER)'),
    KanjiWordEntry(label: 'TOMODACHI (FRIEND)'),
    KanjiWordEntry(label: 'KAZOKU (FAMILY)'),
    KanjiWordEntry(label: 'SHIGOTO (WORK)'),
    KanjiWordEntry(label: 'KAISHA (OFFICE)'),
    KanjiWordEntry(label: 'JIKAN (TIME)'),
    KanjiWordEntry(label: 'BENKYOU (STUDY HARD)'),
    KanjiWordEntry(label: 'DENWA (PHONE)'),
    KanjiWordEntry(label: 'SHITSUMON (QUESTION)'),
    KanjiWordEntry(label: 'KOTAERU (ANSWER)'),
    KanjiWordEntry(label: 'KURUMA (CAR)'),
    KanjiWordEntry(label: 'JITENSHA (BICYCLE)'),
    KanjiWordEntry(label: 'TATEMONO (BUILDING)'),
    KanjiWordEntry(label: 'CHIKAKU (NEAR)'),
    KanjiWordEntry(label: 'TOOI (FAR)'),
    KanjiWordEntry(label: 'OMOSHIROI (INTERESTING)'),
    KanjiWordEntry(label: 'TAISETSU (IMPORTANT)'),
    KanjiWordEntry(label: 'ANZEN (SAFE)'),
  ];

  static const _levels = [
    KanjiLevelData(
      title: 'KANJI_N5',
      subtitle: 'BEGINNER',
      description:
          'Build your kanji foundation\nlearn basic radicals and the most\ncommon kanji used in everyday\nsituations.',
      isLocked: false,
    ),
    KanjiLevelData(
      title: 'KANJI_N4',
      subtitle: 'ELEMENTARY',
      description:
          'Expand your core knowledge\nLearn more Kanji and patterns used\nin daily conversations and simple\ntexts.',
      isLocked: false,
    ),
    KanjiLevelData(
      title: 'KANJI_N3',
      subtitle: 'ELEMENTARY',
      description:
          'Expand your knowledge\nLearn more Kanji and patterns used\nin daily conversations and simple\ntexts.',
      isLocked: true,
    ),
    KanjiLevelData(
      title: 'KANJI_N2',
      subtitle: 'ELEMENTARY',
      description:
          'Expand your knowledge\nLearn more Kanji and patterns used\nin daily conversations and simple\ntexts.',
      isLocked: true,
    ),
    KanjiLevelData(
      title: 'KANJI_N1',
      subtitle: 'ELEMENTARY',
      description:
          'Expand your knowledge\nLearn more Kanji and patterns used\nin daily conversations and simple\ntexts.',
      isLocked: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4EFE8),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(10, 4, 10, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  'Kanji practice',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: const Color(0xFFD2143A),
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < _levels.length; i++) ...[
                KanjiLevelCard(
                  data: _levels[i],
                  onStart: i == 0
                      ? () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const KanjiWordListScreen(
                                title: 'KanjiN5',
                                items: _n5Items,
                              ),
                            ),
                          );
                        }
                      : i == 1
                          ? () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const KanjiWordListScreen(
                                    title: 'KanjiN4',
                                    items: _n4Items,
                                  ),
                                ),
                              );
                            }
                          : null,
                ),
                const SizedBox(height: 14),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
