import 'package:ufe/app/graduated/graduated_home/models/news_model.dart';
import 'package:ufe/config/io_bloc.dart';

class GraduatedNewsListBloc extends IOBloc {
  final List<NewsModel> listItem;

  GraduatedNewsListBloc({required this.listItem});
}
