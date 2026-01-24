import 'package:g_json/g_json.dart';

class StudentGradeListModel {
  final String lessonGroupStudentId;
  final String lessonGroupId;
  final String lessonZGroupCode;
  final String studentId;
  final String lessonId;
  final String lessonCode;
  final String lessonName;
  final String lessonModuleId;

  StudentGradeListModel(JSON json)
      : lessonGroupStudentId = json['lesson_group_student_id'].stringValue,
        lessonGroupId = json['lesson_group_id'].stringValue,
        lessonZGroupCode = json['lesson_group_code'].stringValue,
        studentId = json['student_id'].stringValue,
        lessonId = json['lesson_id'].stringValue,
        lessonCode = json['lesson_code'].stringValue,
        lessonName = json['lessonName'].stringValue,
        lessonModuleId = json['lesson_module_id'].stringValue;
}
