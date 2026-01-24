import 'package:g_json/g_json.dart';

class SurveyQuestionModel {
  final int id;
  final String name;
  final String type;
  final List<SurveyAnswerModel> answers;

  SurveyQuestionModel.fromJson(JSON json)
      : id = json["questionId"].integerValue,
        name = json["questionName"].stringValue,
        type = json["answerType"].stringValue,
        answers = json["answers"]
            .listValue
            .map((item) => SurveyAnswerModel.fromJson(item))
            .toList();
}

class SurveyAnswerModel {
  final String name;
  final int id;

  SurveyAnswerModel.fromJson(JSON json)
      : id = json["answerId"].integerValue,
        name = json["answerTitle"].stringValue;
}
