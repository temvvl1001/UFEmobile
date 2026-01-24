import 'package:g_json/g_json.dart';

class QuizModel {
  final String descr;
  final List<QuizQuestionModel> questions;

  QuizModel(JSON json)
      : descr = json['descr'].stringValue,
        questions = json['questions']
            .listValue
            .map((e) => QuizQuestionModel(e))
            .toList();
}

class QuizQuestionModel {
  final String title;
  final int rightAnswer;
  final List<QuizAnswerModel> answers;

  QuizQuestionModel(JSON json)
      : title = json['title'].stringValue,
        rightAnswer = json['rightanswer'].integerValue,
        answers =
            json['answers'].listValue.map((e) => QuizAnswerModel(e)).toList();
}

class QuizAnswerModel {
  final int id;
  final String text;

  QuizAnswerModel(JSON json)
      : id = json['id'].integerValue,
        text = json['text'].stringValue;
}
