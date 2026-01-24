import 'package:g_json/g_json.dart';
import 'package:rxdart/subjects.dart';
import 'package:ufe/app/future/future_home/models/future_image_model.dart';
import 'package:ufe/app/future/future_quiz/quiz_list_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/news_model.dart';
import 'package:ufe/client/consumer_client.dart';
import 'package:ufe/config/io_bloc.dart';
import 'package:ufe/models/token_dao.dart';
import 'package:ufe/models/user_dao.dart';
import 'package:ufe/models/user_model.dart';

import '../../webview_screen/webview_model.dart';

class FutureHomeBloc extends IOBloc {
  final userSubj = BehaviorSubject<UserModel>();
  final imageSubj = BehaviorSubject<Map<List<FutureImageModel>, int>>();
  final quizSubj = BehaviorSubject<Map<List<QuizListModel>, int>>();
  final newsSubj = BehaviorSubject<List<NewsModel>>();

  UserModel user = UserModel.fromJson(JSON.nil);
  List<FutureImageModel> imageItem = [];
  List<QuizListModel> quizItem = [];
  List<NewsModel> newsItem = [];

  final enrollment = WebViewModel(
    title: 'Элсэлт',
    url: Uri.dataFromString(
      "<iframe src='https://admission.ufe.edu.mn'"
      "style='border:0px #ffffff none;' name='ufe-tugsugchid' scrolling='yes' "
      "frameborder='0' marginheight='0px' marginwidth='0px' height='100%' "
      "width='100%' allowfullscreen></iframe>",
      mimeType: 'text/html',
    ).toString(),
  );

  final student = WebViewModel(
    title: 'Шинэ оюутан',
    url: Uri.dataFromString(
      "<iframe src='https://ufe.edu.mn'"
      " style='border:0px #ffffff none;' name='ufe-shine-oyutan' "
      "scrolling='yes' frameborder='0' marginheight='0px' marginwidth='0px'"
      " height='100%' width='100%' allowfullscreen></iframe>",
      mimeType: 'text/html',
    ).toString(),
  );

  final streetview = WebViewModel(
    title: '360 танилцуулга',
    url: "https://www.ufe.edu.mn/360/SEZISVirtualtour.html",
  );

  @override
  dispose() {
    userSubj.close();
    newsSubj.close();
    quizSubj.close();
    imageSubj.close();
    super.dispose();
  }

  getNews() async {
    final _response = await ConsumerClient().getNews(
      page: 1,
      pageSize: 60,
      isElsegch: true,
    );

    if (_response.isSuccess) {
      newsItem = _response.data.listValue
          .map(
            (json) => NewsModel.fromJson(json),
          )
          .toList();
    }
    newsSubj.add(newsItem);
  }

  getUserInfo(bool updateQuiz) async {
    final _response = await ConsumerClient().getUser();
    if (_response.isSuccess) {
      user = UserModel.fromJson(_response.data);
      await UserDao().deleteAll();
      await UserDao().insert(user);

      userSubj.add(user);

      if (updateQuiz) {
        getImages();
        // getQuizList();
      }
    } else {
      userSubj.addError('error');
    }
  }

  getImages() async {
    final _response = await ConsumerClient().getImageList();
    if (_response.isSuccess) {
      imageItem =
          _response.data.listValue.map((e) => FutureImageModel(e)).toList();
      quizItem = _response.json['quizTypes'].listValue
          .map((e) => QuizListModel(e))
          .toList();
    }
    imageSubj.add({imageItem: user.point});
    quizSubj.add({quizItem: user.point});
  }

  // getQuizList() async {
  //   final _response = await ConsumerClient().getQuizeList();
  //   if (_response.isSuccess) {
  //     quizItem = _response.data.listValue.map((e) => QuizListModel(e)).toList();
  //   }
  //   quizSubj.add({quizItem: user.point});
  // }

  deleteData() async {
    await UserDao().deleteAll();
    await TokenDao().deleteAll();
  }
}
