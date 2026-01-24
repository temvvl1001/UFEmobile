import 'package:rxdart/subjects.dart';
import 'package:ufe/app/student/student_teacher/models/student_teacher_department_model.dart';
import 'package:ufe/app/student/student_teacher/models/student_teacher_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentTeacherBloc extends IOBloc {
  final departmentSubj = PublishSubject<List<StudentTeacherDepartmentModel>>();
  final teacherSubj = PublishSubject<bool>();

  late StudentTeacherDepartmentModel selectedDepartment;
  List<StudentTeacherDepartmentModel> departments = [];
  List<StudentTeacherModel> teachers = [];

  @override
  dispose() {
    departmentSubj.close();
    teacherSubj.close();
    super.dispose();
  }

  getDepartments() async {
    final _response = await StudentClient().getTeacherDepartment();

    if (_response.isSuccess) {
      departments = _response.json['data'].listValue
          .map((e) => StudentTeacherDepartmentModel(e))
          .toList();

      if (departments.isNotEmpty) {
        selectedDepartment = departments.first;
        getTechers();
      }
      departmentSubj.add(departments);
    } else {
      departmentSubj.addError('');
    }
  }

  getTechers() async {
    teacherSubj.add(true);
    final _response = await StudentClient().getTeacherList(
      selectedDepartment.id,
      1,
    );

    if (_response.isSuccess) {
      teachers = _response.json['data'].listValue
          .map((e) => StudentTeacherModel(e))
          .toList();
      teacherSubj.add(false);
    } else {
      teacherSubj.addError('');
    }
  }
}
