import 'package:g_json/g_json.dart';

class StudentScheduleLessonModel {
  final int id;
  final String lessonCode;
  final String lessonName;
  final int credit;

  StudentScheduleLessonModel(JSON json)
      : id = json['id'].integerValue,
        lessonCode = json['lessonCode'].stringValue,
        lessonName = json['lessonName'].stringValue,
        credit = json['credit'].integerValue;
}
