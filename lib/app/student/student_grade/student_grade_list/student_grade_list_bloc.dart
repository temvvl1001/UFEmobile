import 'package:ufe/app/student/student_grade/student_grade_list/student_grade_list_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentGradeListBloc extends IOBloc {
  List<StudentGradeListModel> list = [];

  getList() async {
    final _reseponse = await StudentClient().getGradeList();

    if (_reseponse.isSuccess) {
      list = _reseponse.data.listValue
          .map((e) => StudentGradeListModel(e))
          .toList();
      loadingSubjc.add(false);
    } else {
      loadingSubjc.addError('Уучлаарай. Дүнгийн мэдээлэл авахад алдаа гарлаа');
    }
  }
}
