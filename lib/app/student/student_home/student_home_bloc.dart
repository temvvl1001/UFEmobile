import 'package:rxdart/rxdart.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentHomeBloc extends IOBloc {
  final newsSubj = BehaviorSubject<List<StudentNewsListModel>>();

  List<StudentNewsListModel> news = [];

  @override
  dispose() {
    super.dispose();
  }

  getNews() async {
    final _response = await StudentClient().getNewsCategory();

    if (_response.json.exist('data')) {
      news = _response.json['data'].listValue
          .map(
            (item) => StudentNewsListModel(item),
          )
          .toList();
    }
    newsSubj.add(news);
  }
}
