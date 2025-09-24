class QuestionOptionModel {
  final String questionText;
  final List<String> options;
  final int correctAnswer;

  QuestionOptionModel({
    required this.questionText,
    required this.options,
    required this.correctAnswer,
  });
}
