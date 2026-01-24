import 'package:g_json/g_json.dart';

class StudentTeacherDepartmentModel {
  final int id;
  final String departmentName;

  StudentTeacherDepartmentModel(JSON json)
      : id = json['id'].integerValue,
        departmentName = json['departmentName'].stringValue;
}
