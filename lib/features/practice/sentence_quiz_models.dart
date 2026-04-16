import 'package:flutter/material.dart';

class SentenceQuizLessonData {
  const SentenceQuizLessonData({
    required this.appBarTitle,
    required this.categoryLabel,
    required this.topicTitle,
    required this.structureLeft,
    required this.structureRight,
    required this.meaning,
    required this.examplePrompt,
    required this.exampleAnswer,
    required this.note,
    required this.reviewGuideTitle,
    required this.reviewGuideBody,
    required this.reviewTip,
    required this.questions,
  });

  final String appBarTitle;
  final String categoryLabel;
  final String topicTitle;
  final String structureLeft;
  final String structureRight;
  final String meaning;
  final String examplePrompt;
  final String exampleAnswer;
  final String note;
  final String reviewGuideTitle;
  final String reviewGuideBody;
  final String reviewTip;
  final List<SentenceQuizQuestion> questions;
}

class SentenceQuizQuestion {
  const SentenceQuizQuestion({
    required this.prompt,
    required this.transliteration,
    required this.choices,
    required this.correctAnswer,
    required this.explanation,
  });

  final String prompt;
  final String transliteration;
  final List<String> choices;
  final String correctAnswer;
  final String explanation;
}

class SentenceQuizResult {
  const SentenceQuizResult({
    required this.lesson,
    required this.answers,
    required this.remainingLives,
  });

  final SentenceQuizLessonData lesson;
  final List<SentenceQuizAnswer> answers;
  final int remainingLives;

  int get correctCount => answers.where((answer) => answer.isCorrect).length;

  int get totalQuestions => answers.length;

  int get mistakesCount => answers.where((answer) => !answer.isCorrect).length;

  double get accuracy =>
      totalQuestions == 0 ? 0 : correctCount / totalQuestions;

  List<SentenceQuizAnswer> get mistakes =>
      answers.where((answer) => !answer.isCorrect).toList(growable: false);
}

class SentenceQuizAnswer {
  const SentenceQuizAnswer({
    required this.question,
    required this.selectedAnswer,
  });

  final SentenceQuizQuestion question;
  final String selectedAnswer;

  bool get isCorrect => selectedAnswer == question.correctAnswer;
}

const sentenceQuizAccent = Color(0xFFD3143A);
