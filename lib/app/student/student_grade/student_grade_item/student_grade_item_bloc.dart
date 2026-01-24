import 'package:ufe/app/student/student_grade/student_grade_item/models/student_grade_itetm_model.dart';
import 'package:ufe/app/student/student_grade/student_grade_list/student_grade_list_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentGradeIttemBloc extends IOBloc {
  final StudentGradeListModel item;
  List<StudentGradeItemModel> items = [];
  double totalGrade = 0;
  double totalPoint = 0;
  double totalGAttendance = 0;
  double totalPAttendance = 0;
  double midTermPoint = 0;
  double midTermGrade = 0;
  double semesterPoint = 0;
  double semesterGrade = 0;
  double workPoint = 0;
  double workGrade = 0;
  double behaviorPoint = 0;
  double behaviorGrade = 0;
  double finalPoint = 0;
  double finalGrade = 0;

  StudentGradeIttemBloc({required this.item});

  getDetail() async {
    final _response = await StudentClient().getGradeDetail(
      item.lessonGroupStudentId,
    );

    if (_response.isSuccess) {
      totalGrade = _response.json['total']['avakhOnoo'].ddoubleValue;
      totalPoint = _response.json['total']['points'].ddoubleValue;

      midTermPoint = _response.json['midTerm']['points'].ddoubleValue;
      midTermGrade = _response.json['midTerm']['avakhOnoo'].ddoubleValue;

      semesterPoint = _response.json['semester']['points'].ddoubleValue;
      semesterGrade = _response.json['semester']['avakhOnoo'].ddoubleValue;

      workPoint = _response.json['work']['points'].ddoubleValue;
      workGrade = _response.json['work']['avakhOnoo'].ddoubleValue;

      behaviorPoint = _response.json['behavior']['points'].ddoubleValue;
      behaviorGrade = _response.json['behavior']['avakhOnoo'].ddoubleValue;

      finalPoint = _response.json['final']['points'].ddoubleValue;
      finalGrade = _response.json['final']['avakhOnoo'].ddoubleValue;

      final _attendance = _response.json['attendances'].listValue;
      if (_attendance.isNotEmpty) {
        totalGAttendance = double.parse(_attendance.first['total'].stringValue);
        totalPAttendance =
            double.parse(_attendance.first['attending'].stringValue);
      }

      items = _response.json['rawGrades'].listValue
          .map((e) => StudentGradeItemModel(e))
          .toList();
      loadingSubjc.add(false);
    } else {
      loadingSubjc.addError('Уучлаарай. Дүнгийн мэдээлэл авахад алдаа гарлаа.');
    }
  }
}
