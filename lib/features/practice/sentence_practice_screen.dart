import 'package:flutter/material.dart';

import 'sentence_lesson_detail_screen.dart';
import 'sentence_quiz_models.dart';
import 'widgets/sentence_lesson_tile.dart';
import 'widgets/sentence_status_chip.dart';

class SentencePracticeScreen extends StatelessWidget {
  const SentencePracticeScreen({super.key});

  static const _lessons = [
    SentenceLessonData(
      title: 'Lesson 1: Introduction to ~te',
      meta: '12 PATTERNS - 12/12 DONE',
      progress: 1,
      tagText: 'COMPLETED',
      tagType: SentenceTagType.completed,
    ),
    SentenceLessonData(
      title: 'Lesson 2: Question Particles (ka)',
      meta: '8 PATTERNS - 4/8 DONE',
      progress: 0.5,
      tagText: "TODAY'S PICK",
      tagType: SentenceTagType.pick,
    ),
    SentenceLessonData(
      title: 'Lesson 3: Introduction to ~masu',
      meta: '15 PATTERNS - 0/15 DONE',
      progress: 0,
      tagText: 'REVIEW',
      tagType: SentenceTagType.review,
    ),
    SentenceLessonData(
      title: 'Lesson 4: Possessive Particles (no)',
      meta: '10 PATTERNS - 0/10 DONE',
      progress: 0,
      tagText: 'NEW',
      tagType: SentenceTagType.newLabel,
    ),
    SentenceLessonData(
      title: 'Lesson 5: Adjectives (~i / ~na)',
      meta: '12 PATTERNS - 0/12 DONE',
      progress: 0,
      tagText: 'NEW',
      tagType: SentenceTagType.newLabel,
    ),
    SentenceLessonData(
      title: 'Lesson 6: Existence Verbs (arimasu / imasu)',
      meta: '10 PATTERNS - 2/10 DONE',
      progress: 0.2,
      tagText: 'REVIEW',
      tagType: SentenceTagType.review,
    ),
    SentenceLessonData(
      title: 'Lesson 7: Basic Particles (wa / ga / o)',
      meta: '14 PATTERNS - 14/14 DONE',
      progress: 1,
      tagText: 'COMPLETED',
      tagType: SentenceTagType.completed,
    ),
    SentenceLessonData(
      title: 'Lesson 8: Counting Numbers & Items (~tsu / ~hon / ~nin)',
      meta: '20 PATTERNS - 9/20 DONE',
      progress: 0.45,
      tagText: "TODAY'S PICK",
      tagType: SentenceTagType.pick,
    ),
  ];

  static const _lessonDetails = [
    SentenceLessonDetailData(
      breadcrumb: 'Lesson 1: ~te',
      lessonTitle: 'lesson1',
      heroLabel: 'Introduction to ~te',
      heroSubtitle: '12 patterns - 12/12 completed',
      heroProgress: 1,
      needsReview: [
        SentencePatternItem(
          jp: 'Mado o akete kudasai',
          en: 'Please open the window.',
          state: SentencePatternState.review,
        ),
        SentencePatternItem(
          jp: 'Ongaku o kiite imasu',
          en: 'I am listening to music.',
          state: SentencePatternState.review,
        ),
      ],
      newItems: [
        SentencePatternItem(
          jp: 'Tabete, sorekara benkyou shimasu',
          en: 'I eat, then study.',
          state: SentencePatternState.fresh,
        ),
        SentencePatternItem(
          jp: 'Tatte kudasai',
          en: 'Please stand up.',
          state: SentencePatternState.fresh,
        ),
      ],
      completedItems: [
        SentencePatternItem(
          jp: 'Mizu o nonde imasu',
          en: 'I am drinking water.',
          state: SentencePatternState.completed,
        ),
        SentencePatternItem(
          jp: 'Hon o yonde kudasai',
          en: 'Please read the book.',
          state: SentencePatternState.completed,
        ),
      ],
      quizLesson: SentenceQuizLessonData(
        appBarTitle: 'Lesson 1: ~te',
        categoryLabel: 'BASIC GRAMMAR',
        topicTitle: 'Introduction to ~te',
        structureLeft: 'Yonde kudasai',
        structureRight: 'Yonde imasu',
        meaning:
            'Use the ~te form to connect actions, make requests, and describe ongoing actions.',
        examplePrompt: 'Mado o akete kudasai',
        exampleAnswer: 'Please open the window.',
        note:
            'Use ~te kudasai for polite requests and ~te imasu for actions in progress.',
        reviewGuideTitle: 'Grammar Guide',
        reviewGuideBody:
            'The ~te form is a core connector in Japanese. It links actions and appears in requests and progressive forms.',
        reviewTip:
            'Pro tip: check whether the sentence asks for an action or describes an action in progress.',
        questions: [
          SentenceQuizQuestion(
            prompt: 'Mizu o nonde ( )',
            transliteration: 'mizu o nonde ( )',
            choices: ['imasu', 'desu', 'ka', 'no'],
            correctAnswer: 'imasu',
            explanation: 'Use ~te imasu to express an ongoing action.',
          ),
          SentenceQuizQuestion(
            prompt: 'Doa o akete ( )',
            transliteration: 'doa o akete ( )',
            choices: ['kudasai', 'suki', 'ga', 'arimasu'],
            correctAnswer: 'kudasai',
            explanation: 'Use ~te kudasai to make a polite request.',
          ),
          SentenceQuizQuestion(
            prompt: 'Hon o yonde ( )',
            transliteration: 'hon o yonde ( )',
            choices: ['imasu', 'wa', 'ka', 'deshita'],
            correctAnswer: 'imasu',
            explanation: 'The sentence means someone is reading a book now.',
          ),
        ],
      ),
    ),
    SentenceLessonDetailData(
      breadcrumb: 'Lesson 2: ~ka',
      lessonTitle: 'lesson2',
      heroLabel: 'Question Particles (ka)',
      heroSubtitle: '8 patterns - 4/8 completed',
      heroProgress: 0.5,
      needsReview: [
        SentencePatternItem(
          jp: 'Neko ga nihiki imasu',
          en: 'There are two cats.',
          state: SentencePatternState.review,
        ),
        SentencePatternItem(
          jp: 'Ame ga futte imasu',
          en: 'It is raining.',
          state: SentencePatternState.review,
        ),
      ],
      newItems: [
        SentencePatternItem(
          jp: 'Dochira ga yasui desu ka',
          en: 'Which one is cheaper?',
          state: SentencePatternState.fresh,
        ),
        SentencePatternItem(
          jp: 'Onaka ga sukimashita',
          en: 'I am hungry.',
          state: SentencePatternState.fresh,
        ),
      ],
      completedItems: [
        SentencePatternItem(
          jp: 'Watashi wa Nihon ga suki desu',
          en: 'I like Japan.',
          state: SentencePatternState.completed,
        ),
        SentencePatternItem(
          jp: 'Anata wa nani ga suki desu ka',
          en: 'What do you like?',
          state: SentencePatternState.completed,
        ),
      ],
      quizLesson: SentenceQuizLessonData(
        appBarTitle: 'Lesson 2: ~ka',
        categoryLabel: 'BASIC GRAMMAR',
        topicTitle: 'Question Particles (ka)',
        structureLeft: 'Watashi wa gakusei desu',
        structureRight: 'Watashi wa gakusei desu ka',
        meaning:
            'Use ka at the end of a sentence to turn a statement into a question.',
        examplePrompt: 'Ikimasu',
        exampleAnswer: 'Ikimasu ka?',
        note:
            'Do not use a question mark in formal Japanese when ka already marks the question.',
        reviewGuideTitle: 'Grammar Guide',
        reviewGuideBody:
            'The particle ka is attached at the end of a polite sentence to indicate a question. It often replaces rising intonation alone.',
        reviewTip:
            'Pro tip: if the speaker is asking, the sentence usually ends with ka.',
        questions: [
          SentenceQuizQuestion(
            prompt: 'Watashi wa Nihon ga ( ) desu',
            transliteration: 'watashi wa nihon ga ( ) desu',
            choices: ['suki', 'kirai', 'isogashii', 'samui'],
            correctAnswer: 'suki',
            explanation: 'Suki is used to express liking in this pattern.',
          ),
          SentenceQuizQuestion(
            prompt: 'Anata wa gakusei desu ( )',
            transliteration: 'anata wa gakusei desu ( )',
            choices: ['ka', 'ga', 'ni', 'de'],
            correctAnswer: 'ka',
            explanation: 'Ka turns the statement into a question.',
          ),
          SentenceQuizQuestion(
            prompt: 'Dochira ga yasui desu ( )',
            transliteration: 'dochira ga yasui desu ( )',
            choices: ['ka', 'o', 'wa', 'to'],
            correctAnswer: 'ka',
            explanation: 'Question sentences end with ka.',
          ),
        ],
      ),
    ),
    SentenceLessonDetailData(
      breadcrumb: 'Lesson 3: ~masu',
      lessonTitle: 'lesson3',
      heroLabel: 'Introduction to ~masu',
      heroSubtitle: '15 patterns - 0/15 completed',
      heroProgress: 0,
      needsReview: [
        SentencePatternItem(
          jp: 'Watashi wa mainichi benkyou shimasu',
          en: 'I study every day.',
          state: SentencePatternState.review,
        ),
      ],
      newItems: [
        SentencePatternItem(
          jp: 'Ashita Tokyo e ikimasu',
          en: 'I will go to Tokyo tomorrow.',
          state: SentencePatternState.fresh,
        ),
        SentencePatternItem(
          jp: 'Koohii o nomimasu',
          en: 'I drink coffee.',
          state: SentencePatternState.fresh,
        ),
      ],
      completedItems: [
        SentencePatternItem(
          jp: 'Sensei ni aimasu',
          en: 'I will meet the teacher.',
          state: SentencePatternState.completed,
        ),
      ],
      quizLesson: SentenceQuizLessonData(
        appBarTitle: 'Lesson 3: ~masu',
        categoryLabel: 'BASIC GRAMMAR',
        topicTitle: 'Introduction to ~masu',
        structureLeft: 'Tabemasu',
        structureRight: 'Nomimasu',
        meaning:
            'The ~masu form is the standard polite present and future form for verbs.',
        examplePrompt: 'Ashita Tokyo e ikimasu',
        exampleAnswer: 'I will go to Tokyo tomorrow.',
        note:
            'Use ~masu for polite statements in daily conversation and formal settings.',
        reviewGuideTitle: 'Grammar Guide',
        reviewGuideBody:
            'The ~masu ending is attached to verb stems to create a polite sentence. It covers present and future meaning depending on context.',
        reviewTip:
            'Pro tip: if the sentence is polite and action-based, look for the ~masu ending.',
        questions: [
          SentenceQuizQuestion(
            prompt: 'Watashi wa mainichi benkyou ( )',
            transliteration: 'watashi wa mainichi benkyou ( )',
            choices: ['shimasu', 'desu', 'ka', 'suki'],
            correctAnswer: 'shimasu',
            explanation: 'Shimasu is the polite verb ending for do.',
          ),
          SentenceQuizQuestion(
            prompt: 'Koohii o nomi ( )',
            transliteration: 'koohii o nomi ( )',
            choices: ['masu', 'ka', 'de', 'wa'],
            correctAnswer: 'masu',
            explanation: 'Nomimasu is the correct polite verb form.',
          ),
          SentenceQuizQuestion(
            prompt: 'Ashita kaisha e iki ( )',
            transliteration: 'ashita kaisha e iki ( )',
            choices: ['masu', 'ga', 'o', 'mo'],
            correctAnswer: 'masu',
            explanation: 'Ikimasu is the polite form of iku.',
          ),
        ],
      ),
    ),
    SentenceLessonDetailData(
      breadcrumb: 'Lesson 4: ~no',
      lessonTitle: 'lesson4',
      heroLabel: 'Possessive Particles (no)',
      heroSubtitle: '10 patterns - 0/10 completed',
      heroProgress: 0,
      needsReview: [
        SentencePatternItem(
          jp: 'Kore wa dare no hon desu ka',
          en: 'Whose book is this?',
          state: SentencePatternState.review,
        ),
      ],
      newItems: [
        SentencePatternItem(
          jp: 'Watashi no kaban desu',
          en: 'It is my bag.',
          state: SentencePatternState.fresh,
        ),
        SentencePatternItem(
          jp: 'Nihongo no sensei desu',
          en: 'A Japanese language teacher.',
          state: SentencePatternState.fresh,
        ),
      ],
      completedItems: [
        SentencePatternItem(
          jp: 'Tomodachi no jitensha desu',
          en: 'It is my friend\'s bicycle.',
          state: SentencePatternState.completed,
        ),
      ],
      quizLesson: SentenceQuizLessonData(
        appBarTitle: 'Lesson 4: ~no',
        categoryLabel: 'BASIC GRAMMAR',
        topicTitle: 'Possessive Particles (no)',
        structureLeft: 'Watashi no hon',
        structureRight: 'Nihongo no sensei',
        meaning:
            'The particle no links nouns and often shows possession or description.',
        examplePrompt: 'Kore wa dare no hon desu ka',
        exampleAnswer: 'Whose book is this?',
        note:
            'No can show ownership, relation, and category between two nouns.',
        reviewGuideTitle: 'Grammar Guide',
        reviewGuideBody:
            'The particle no connects one noun to another. It can mean possession, origin, or describe the type of the second noun.',
        reviewTip:
            'Pro tip: if two nouns are connected, no is often the missing link.',
        questions: [
          SentenceQuizQuestion(
            prompt: 'Watashi ( ) kaban desu',
            transliteration: 'watashi ( ) kaban desu',
            choices: ['no', 'ga', 'o', 'ka'],
            correctAnswer: 'no',
            explanation: 'No marks possession: my bag.',
          ),
          SentenceQuizQuestion(
            prompt: 'Nihongo ( ) sensei desu',
            transliteration: 'nihongo ( ) sensei desu',
            choices: ['no', 'de', 'ni', 'to'],
            correctAnswer: 'no',
            explanation: 'No links language and teacher.',
          ),
          SentenceQuizQuestion(
            prompt: 'Tomodachi ( ) jitensha desu',
            transliteration: 'tomodachi ( ) jitensha desu',
            choices: ['no', 'wa', 'ga', 'e'],
            correctAnswer: 'no',
            explanation: 'It is the friend\'s bicycle.',
          ),
        ],
      ),
    ),
    SentenceLessonDetailData(
      breadcrumb: 'Lesson 5: Adjectives',
      lessonTitle: 'lesson5',
      heroLabel: 'Adjectives (~i / ~na)',
      heroSubtitle: '12 patterns - 0/12 completed',
      heroProgress: 0,
      needsReview: [
        SentencePatternItem(
          jp: 'Kono heya wa shizuka desu',
          en: 'This room is quiet.',
          state: SentencePatternState.review,
        ),
      ],
      newItems: [
        SentencePatternItem(
          jp: 'Kono keeki wa oishii desu',
          en: 'This cake is delicious.',
          state: SentencePatternState.fresh,
        ),
        SentencePatternItem(
          jp: 'Sono machi wa nigiyaka desu',
          en: 'That town is lively.',
          state: SentencePatternState.fresh,
        ),
      ],
      completedItems: [
        SentencePatternItem(
          jp: 'Fuji-san wa takai desu',
          en: 'Mt. Fuji is tall.',
          state: SentencePatternState.completed,
        ),
      ],
      quizLesson: SentenceQuizLessonData(
        appBarTitle: 'Lesson 5: Adjectives',
        categoryLabel: 'BASIC GRAMMAR',
        topicTitle: 'Adjectives (~i / ~na)',
        structureLeft: 'Oishii desu',
        structureRight: 'Shizuka desu',
        meaning:
            'Japanese adjectives are mainly split into i-adjectives and na-adjectives.',
        examplePrompt: 'Kono keeki wa oishii desu',
        exampleAnswer: 'This cake is delicious.',
        note:
            'I-adjectives end with i. Na-adjectives need na before a noun but not before desu.',
        reviewGuideTitle: 'Grammar Guide',
        reviewGuideBody:
            'I-adjectives directly modify nouns, while na-adjectives use na before nouns. Both can end with desu in polite sentences.',
        reviewTip:
            'Pro tip: identify whether the adjective is an i-adjective or a na-adjective before completing the sentence.',
        questions: [
          SentenceQuizQuestion(
            prompt: 'Kono keeki wa ( ) desu',
            transliteration: 'kono keeki wa ( ) desu',
            choices: ['oishii', 'shizuka', 'gakusei', 'benkyou'],
            correctAnswer: 'oishii',
            explanation: 'Oishii is the correct i-adjective for delicious.',
          ),
          SentenceQuizQuestion(
            prompt: 'Kono heya wa ( ) desu',
            transliteration: 'kono heya wa ( ) desu',
            choices: ['shizuka', 'atsui', 'mizu', 'ka'],
            correctAnswer: 'shizuka',
            explanation: 'Shizuka is the correct na-adjective for quiet.',
          ),
          SentenceQuizQuestion(
            prompt: 'Sono machi wa ( ) desu',
            transliteration: 'sono machi wa ( ) desu',
            choices: ['nigiyaka', 'tabemasu', 'hon', 'ka'],
            correctAnswer: 'nigiyaka',
            explanation: 'Nigiyaka describes a lively town.',
          ),
        ],
      ),
    ),
  ];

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
                      'Sentence practice',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: const Color(0xFFD3143A),
                        fontWeight: FontWeight.w900,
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
                padding: const EdgeInsets.fromLTRB(6, 0, 6, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        children: [
                          Text(
                            'Practice',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: const Color(0xFFA2A6B2),
                            ),
                          ),
                          const Text(
                            '  /  ',
                            style: TextStyle(color: Color(0xFFA2A6B2)),
                          ),
                          Text(
                            'Sentences',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: const Color(0xFFD3143A),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF2D2437),
                            Color(0xFF3A2240),
                            Color(0xFF243248),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CONTINUE WHERE YOU LEFT OFF',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: const Color(0xFFF66272),
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Lesson 2: Question Particles (ka)',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '50% complete - 12 minutes left',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFFD0C6D8),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Container(
                            width: 104,
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEB143C),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Center(
                              child: Text(
                                'RESUME',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2),
                      child: Row(
                        children: [
                          SentenceStatusChip(label: 'ALL', isSelected: true),
                          SizedBox(width: 8),
                          SentenceStatusChip(label: 'IN PROGRESS'),
                          SizedBox(width: 8),
                          SentenceStatusChip(label: 'NOT STARTED'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (var i = 0; i < _lessons.length; i++) ...[
                      SentenceLessonTile(
                        data: _lessons[i],
                        onTap: i < _lessonDetails.length
                            ? () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => SentenceLessonDetailScreen(
                                      data: _lessonDetails[i],
                                    ),
                                  ),
                                );
                              }
                            : null,
                      ),
                      const SizedBox(height: 10),
                    ],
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
