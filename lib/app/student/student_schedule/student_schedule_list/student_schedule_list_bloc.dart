import 'package:ufe/app/student/student_schedule/student_schedule_list/student_schedule_semister_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentScheduleListBloc extends IOBloc {
  List<StudentScheduleSemesterModel> semesters = [];

  getSemister() async {
    final _response = await StudentClient().getSemister();

    if (_response.isSuccess) {
      semesters = _response.json['semesters'].listValue
          .map((e) => StudentScheduleSemesterModel(e))
          .toList();
      loadingSubjc.add(false);
    } else {
      loadingSubjc.addError('Уучлаарай. Хичээлийн хуваарь авахад алдаа гарлаа');
    }
  }
}
