import 'package:g_json/g_json.dart';
import 'package:rxdart/subjects.dart';
import 'package:ufe/app/graduated/graduated_home/models/job_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/news_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_list_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_model.dart';
import 'package:ufe/client/consumer_client.dart';
import 'package:ufe/config/io_bloc.dart';
import 'package:ufe/models/token_dao.dart';
import 'package:ufe/models/user_dao.dart';
import 'package:ufe/models/user_model.dart';

class GraduatedHomeBloc extends IOBloc {
  final userSubj = BehaviorSubject<UserModel>();
  final newsSubj = BehaviorSubject<List<NewsModel>>();
  final jobsSubj = BehaviorSubject<List<JobModel>>();
  final surveySubj = BehaviorSubject<SurveyModel>();

  UserModel user = UserModel.fromJson(JSON.nil);

  List<NewsModel> newsItem = [];
  List<JobModel> jobsItem = [];
  SurveyModel surveys = SurveyModel();

  @override
  dispose() {
    userSubj.close();
    newsSubj.close();
    jobsSubj.close();
    surveySubj.close();
    super.dispose();
  }

  String get graduateUrl {
    return Uri.dataFromString(
      "<iframe src='https://ufe.edu.mn/c/25' style='border:0px #ffffff none;' name='ufe-tugsugchid' scrolling='yes' frameborder='0' marginheight='0px' marginwidth='0px' height='100%' width='100%' allowfullscreen></iframe>",
      mimeType: 'text/html',
    ).toString();
  }

  String get diplomUrl {
    return Uri.dataFromString(
      "<iframe src='https://ufe.edu.mn/c/25' style='border:0px #ffffff none;' name='ufe-tugsugchid' scrolling='yes' frameborder='0' marginheight='0px' marginwidth='0px' height='100%' width='100%' allowfullscreen></iframe>",
      mimeType: 'text/html',
    ).toString();
  }

  getNews() async {
    final _response = await ConsumerClient().getNews(page: 1, pageSize: 60);

    if (_response.isSuccess) {
      newsItem = _response.data.listValue
          .map(
            (json) => NewsModel.fromJson(json),
          )
          .toList();
    }
    newsSubj.add(newsItem);
  }

  getSurveyList() async {
    final _response = await ConsumerClient().getSurveyList();

    if (_response.isSuccess) {
      surveys.intention = _response.json['zorilgo'].stringValue;
      surveys.list = _response.data.listValue
          .map(
            (json) => SurveyListModel.fromJson(json),
          )
          .toList();
    }

    surveySubj.add(surveys);
  }

  getJobList() async {
    final _response = await ConsumerClient().getJobs();

    if (_response.isSuccess) {
      jobsItem = _response.data.listValue
          .map(
            (json) => JobModel.fromJson(json),
          )
          .toList();
    }
    jobsSubj.add(jobsItem);
  }

  getUserInfo() async {
    final _response = await ConsumerClient().getUser();
    if (_response.isSuccess) {
      user = UserModel.fromJson(_response.data);
      await UserDao().deleteAll();
      await UserDao().insert(user);
    }
    userSubj.add(user);
  }

  deleteData() async {
    await UserDao().deleteAll();
    await TokenDao().deleteAll();
  }
}
