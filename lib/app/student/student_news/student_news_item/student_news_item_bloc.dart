import 'package:ufe/app/student/student_news/student_news_list/student_news_list_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentNewsItemBloc extends IOBloc {
  final StudentNewsListModel model;

  late StudentNewsListModel main;
  late List<StudentNewsFileModel> fileList;

  StudentNewsItemBloc({required this.model});

  getNewsDetail() async {
    final _response = await StudentClient().getNewsDetail(model.id);

    if (_response.isSuccess) {
      main = StudentNewsListModel(_response.json['news']);
      fileList = _response.json['newsFiles'].listValue
          .map((item) => StudentNewsFileModel(item))
          .toList();
      loadingSubjc.add(false);
    } else {
      loadingSubjc.addError('');
    }
  }
}
