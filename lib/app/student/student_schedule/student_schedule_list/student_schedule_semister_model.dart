import 'package:g_json/g_json.dart';

class StudentScheduleSemesterModel {
  final int id;
  final String semesterName;

  StudentScheduleSemesterModel(JSON json)
      : id = json['id'].integerValue,
        semesterName = json['semesterName'].stringValue;
}
