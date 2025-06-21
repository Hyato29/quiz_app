// question_model.dart
class QuestionModel {
  final String questionText;
  final List<String> options;
  final int correctAnswer;

  QuestionModel({
    required this.questionText,
    required this.options,
    required this.correctAnswer,
  });

  // Convert to Map for JSON serialization
  Map<String, dynamic> toMap() {
    return {
      'questionText': questionText,
      'options': options,
      'correctAnswer': correctAnswer,
    };
  }

  // Create from Map for JSON deserialization
  factory QuestionModel.fromMap(Map<String, dynamic> map) {
    return QuestionModel(
      questionText: map['questionText'],
      options: List<String>.from(map['options']),
      correctAnswer: map['correctAnswer'],
    );
  }
}