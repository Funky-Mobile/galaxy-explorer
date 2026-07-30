class QuestionModel {
  final int id;
  final String question;
  final List<AnswerModel> answers;
  final int correctAnswer;
  int? selectedAnswer;

  QuestionModel({required this.id, required this.question, required this.answers, this.selectedAnswer, required this.correctAnswer});
}

class AnswerModel {
  final int id;
  final String answer;
  final bool isCorrect;

  const AnswerModel({required this.id, required this.answer, required this.isCorrect});
}