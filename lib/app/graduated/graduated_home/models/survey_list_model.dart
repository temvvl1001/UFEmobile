import 'package:g_json/g_json.dart';

class SurveyListModel {
  final int id;
  final String name;
  final String type;
  final int sort;

  SurveyListModel.fromJson(JSON json)
      : id = json["sudalgaaId"].integerValue,
        name = json["sudalgaaName"].stringValue,
        type = json["sudalgaaType"].stringValue,
        sort = json["sort"].integerValue;
}
