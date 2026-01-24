import 'package:ufe/app/student/student_plan/models/student_plan_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentPlanBloc extends IOBloc {
  String title = '';
  double totalCredit = 0;
  double gpa = 0;

  List<StudentPlanMainSectionModel> gradeItems = [];

  getPlan() async {
    final _response = await StudentClient().getPlan();

    if (_response.isSuccess) {
      title =
          _response.json['studentGpaCredit']['course_plan_name'].stringValue;
      totalCredit =
          _response.json['studentGpaCredit']['calc_dotood_credit'].ddoubleValue;
      gpa = _response.json['studentGpaCredit']['calc_dotood_gpa'].ddoubleValue;
      gradeItems = _response.json['generatedResult'].listValue
          .map((e) => StudentPlanMainSectionModel(e))
          .toList();
      loadingSubjc.add(false);
    } else {
      loadingSubjc.addError('Уучлаарай. Хичээлийн хуваарь авахад алдаа гарлаа');
    }
  }
}
