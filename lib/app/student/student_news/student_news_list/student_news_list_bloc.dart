import 'package:ufe/app/student/student_news/student_news_list/student_news_list_model.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentsNewsListBloc extends IOBloc {
  final List<StudentNewsListModel> list;

  StudentsNewsListBloc({required this.list});
}
