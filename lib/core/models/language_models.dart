class VocabularyWord {
  final String id;
  final String originalWord;
  final String translation;
  final String category; // e.g., 'Vocabulary', 'Grammar', 'Phrases'
  final String pronunciationHint;
  final String exampleSentence;

  VocabularyWord({
    required this.id,
    required this.originalWord,
    required this.translation,
    required this.category,
    required this.pronunciationHint,
    required this.exampleSentence,
  });
}

class QuizQuestion {
  final String id;
  final String questionText;
  final List<String> options;
  final String correctAnswer;

  QuizQuestion({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctAnswer,
  });
}