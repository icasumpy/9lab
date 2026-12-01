import 'question.dart';

class QuizBrain {
  int _questionNumber = 0;

  final List<Question> _questionBank = [
    Question(
      'Việt Nam có đường biên giới với Campuchia.',
      true,
    ),
    Question(
      'Thủ đô của Việt Nam là Thành phố Hồ Chí Minh.',
      false,
    ),
    Question(
      'Mặt Trời quay quanh Trái Đất.',
      false,
    ),
    Question(
      'Nước đóng băng ở 0 độ C.',
      true,
    ),
    Question(
      'Con người có 3 lá phổi.',
      false,
    ),
    Question(
      'Flutter được phát triển bởi Google.',
      true,
    ),
  ];

  String getQuestionText() {
    return _questionBank[_questionNumber].questionText;
  }

  bool getQuestionAnswer() {
    return _questionBank[_questionNumber].questionAnswer;
  }

  bool nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
      return false;
    }

    _questionNumber = 0;
    return true;
  }

  void reset() {
    _questionNumber = 0;
  }

  int get questionNumber => _questionNumber;
  int get questionCount => _questionBank.length;
}
