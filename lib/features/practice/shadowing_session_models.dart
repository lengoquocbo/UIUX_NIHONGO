class ShadowingTopicData {
  const ShadowingTopicData({
    required this.title,
    required this.level,
    required this.duration,
    required this.practicedCount,
    required this.description,
    required this.scriptLines,
    required this.focusA,
    required this.focusB,
    required this.sentences,
  });

  final String title;
  final String level;
  final String duration;
  final String practicedCount;
  final String description;
  final List<String> scriptLines;
  final String focusA;
  final String focusB;
  final List<ShadowingSentenceData> sentences;
}

class ShadowingSentenceData {
  const ShadowingSentenceData({
    required this.aiLine,
    required this.userLine,
    required this.score,
  });

  final String aiLine;
  final String userLine;
  final int score;
}

const dailySmallTalkTopic = ShadowingTopicData(
  title: 'Daily Small Talk',
  level: 'BEGINNER',
  duration: '12 MIN',
  practicedCount: '670 PRACTICED',
  description:
      'Build confidence with casual conversations like greetings, weather talk, and daily life topics.',
  scriptLines: [
    '1. Ohayou gozaimasu. Kyou wa ii tenki desu ne.',
    '2. Sou desu ne. Sukoshi samui desu ga, sugoshi yasui desu.',
    '3. Kinou wa nani o shimashita ka.',
    '4. Watashi wa uchi de yomimashita.',
    '5. Ii desu ne. Mata hanashimashou.',
  ],
  focusA: 'Vocabulary',
  focusB: 'Pronunciation',
  sentences: [
    ShadowingSentenceData(
      aiLine: 'Ohayou gozaimasu. Kyou wa ii tenki desu ne.',
      userLine: 'Ohayou gozaimasu. Kyou wa ii tenki desu ne.',
      score: 8,
    ),
    ShadowingSentenceData(
      aiLine: 'Sou desu ne. Sukoshi samui desu ga, kimochi ii desu.',
      userLine: 'Sou desu ne. Sukoshi samui desu ga, kimochi ii desu.',
      score: 10,
    ),
    ShadowingSentenceData(
      aiLine: 'Kinou wa nani o shimashita ka.',
      userLine: 'Kinou wa tomodachi to hanashimashita.',
      score: 9,
    ),
    ShadowingSentenceData(
      aiLine: 'Watashi wa uchi de yomimashita.',
      userLine: 'Watashi wa uchi de hon o yomimashita.',
      score: 8,
    ),
    ShadowingSentenceData(
      aiLine: 'Ii desu ne. Mata hanashimashou.',
      userLine: 'Hai, mata hanashimashou.',
      score: 10,
    ),
  ],
);
