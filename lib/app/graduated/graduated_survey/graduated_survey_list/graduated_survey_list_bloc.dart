import 'package:ufe/app/graduated/graduated_home/models/survey_list_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_model.dart';
import 'package:ufe/config/io_bloc.dart';

class GraduatedSurveyListBloc extends IOBloc {
  final SurveyModel model;
  List<SurveyListModel> get list {
    return model.list;
  }

  GraduatedSurveyListBloc({required this.model});
}
