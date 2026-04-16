enum N5TestSection { vocabulary, grammarReading, listening }

class N5TestQuestion {
  const N5TestQuestion({
    required this.section,
    required this.instruction,
    required this.prompt,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });

  final N5TestSection section;
  final String instruction;
  final String prompt;
  final List<String> options;
  final String correctAnswer;
  final String explanation;
}

class N5TestAnswer {
  const N5TestAnswer({
    required this.question,
    required this.selectedAnswer,
  });

  final N5TestQuestion question;
  final String selectedAnswer;

  bool get isCorrect => selectedAnswer == question.correctAnswer;
}

class N5TestResult {
  const N5TestResult({
    required this.answers,
  });

  final List<N5TestAnswer> answers;

  int get totalQuestions => answers.length;

  int get correctCount => answers.where((item) => item.isCorrect).length;

  int get wrongCount => answers.where((item) => !item.isCorrect).length;

  double get accuracy => totalQuestions == 0 ? 0 : correctCount / totalQuestions;

  List<N5TestAnswer> get wrongAnswers =>
      answers.where((item) => !item.isCorrect).toList(growable: false);
}

const n5PracticeTest1Questions = [
  N5TestQuestion(
    section: N5TestSection.vocabulary,
    instruction:
        'Choose the hiragana reading that matches the highlighted word.',
    prompt: 'おふろに 入って すこし休んでから、べんきょうします。',
    options: ['はって', 'はいって', 'いって', 'いれって'],
    correctAnswer: 'はいって',
    explanation: '入って is read as haitte in this sentence.',
  ),
  N5TestQuestion(
    section: N5TestSection.vocabulary,
    instruction: 'Choose the correct meaning of the word.',
    prompt: 'きっぷ を かいます。',
    options: ['ticket', 'bag', 'window', 'map'],
    correctAnswer: 'ticket',
    explanation: 'Kippu means ticket.',
  ),
  N5TestQuestion(
    section: N5TestSection.vocabulary,
    instruction: 'Choose the best word to complete the sentence.',
    prompt: 'まいあさ 6じに ____。',
    options: ['おきます', 'ねます', 'のみます', 'あそびます'],
    correctAnswer: 'おきます',
    explanation: 'Oki masu means to wake up, which fits 6 o’clock every morning.',
  ),
  N5TestQuestion(
    section: N5TestSection.vocabulary,
    instruction: 'Choose the correct opposite meaning.',
    prompt: 'このへやは ひろいです。',
    options: ['せまい', 'たかい', 'おおきい', 'あかるい'],
    correctAnswer: 'せまい',
    explanation: 'Semai is the opposite of hiroi.',
  ),
  N5TestQuestion(
    section: N5TestSection.grammarReading,
    instruction: 'Choose the correct particle.',
    prompt: 'わたしは にほん ____ すきです。',
    options: ['が', 'を', 'に', 'で'],
    correctAnswer: 'が',
    explanation: 'Suki is commonly marked with が.',
  ),
  N5TestQuestion(
    section: N5TestSection.grammarReading,
    instruction: 'Choose the correct question ending.',
    prompt: 'あなたは がくせいです ____。',
    options: ['か', 'を', 'で', 'に'],
    correctAnswer: 'か',
    explanation: 'か turns the polite sentence into a question.',
  ),
  N5TestQuestion(
    section: N5TestSection.grammarReading,
    instruction: 'Choose the correct verb form.',
    prompt: 'まいにち こうえんで はしって ____。',
    options: ['います', 'です', 'でした', 'あります'],
    correctAnswer: 'います',
    explanation: 'Hashitte imasu expresses an ongoing habitual action.',
  ),
  N5TestQuestion(
    section: N5TestSection.grammarReading,
    instruction: 'Choose the sentence that best matches the meaning.',
    prompt: 'This is my friend’s umbrella.',
    options: [
      'これは ともだちの かさです。',
      'これは ともだちが かさです。',
      'これが ともだちを かさです。',
      'これは ともだちに かさです。'
    ],
    correctAnswer: 'これは ともだちの かさです。',
    explanation: 'の is used to show possession between friend and umbrella.',
  ),
  N5TestQuestion(
    section: N5TestSection.listening,
    instruction: 'Choose the reply that best fits the situation.',
    prompt: 'A: おはようございます。 B: ____',
    options: [
      'おはようございます。',
      'いただきます。',
      'ごちそうさまでした。',
      'いってきます。'
    ],
    correctAnswer: 'おはようございます。',
    explanation: 'The natural response to a morning greeting is the same greeting.',
  ),
  N5TestQuestion(
    section: N5TestSection.listening,
    instruction: 'Choose the best answer to the question.',
    prompt: 'A: きのう なにを しましたか。 B: ____',
    options: [
      'ほんを よみました。',
      'あした いきます。',
      'いま たべます。',
      'しずかです。'
    ],
    correctAnswer: 'ほんを よみました。',
    explanation: 'The question asks what the speaker did yesterday, so a past action fits.',
  ),
];
