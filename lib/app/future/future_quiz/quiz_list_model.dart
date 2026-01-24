import 'package:g_json/g_json.dart';

class QuizListModel {
  final int id;
  final String name;
  final String img;
  final String step;
  final String description;
  final bool locked;

  QuizListModel(JSON json)
      : id = json['id'].integerValue,
        name = json['name'].stringValue,
        img = json['img'].stringValue,
        step = json['step'].stringValue,
        description = json['descr'].stringValue,
        locked = json['locked'].booleanValue;
}
