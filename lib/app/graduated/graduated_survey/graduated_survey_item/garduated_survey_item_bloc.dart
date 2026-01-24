import 'package:rxdart/subjects.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_list_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_question_model.dart';
import 'package:ufe/client/consumer_client.dart';
import 'package:ufe/config/io_bloc.dart';
import 'package:ufe/models/user_dao.dart';

class GraduatedSurveyItemBloc extends IOBloc {
  final successSubj = PublishSubject<String>();
  final SurveyListModel model;
  List<SurveyQuestionModel> questions = [];
  List<Map<String, String>> answers = [];

  GraduatedSurveyItemBloc({required this.model});

  @override
  dispose() {
    successSubj.close();
    super.dispose();
  }

  getDetail() async {
    loadingSubjc.add(true);
    final _response = await ConsumerClient().getSurveyDetail(model.id);

    if (_response.isSuccess) {
      questions = _response.data.listValue
          .map(
            (json) => SurveyQuestionModel.fromJson(json),
          )
          .toList();
      loadingSubjc.add(false);
    } else {
      loadingSubjc.add(false);
      showErrorSubjc.add(_response.message);
    }
  }

  addTextAnswer(int qid, String text) {
    answers.add({'questionId': '$qid', 'answerText': text});
  }

  addButtonAnswer(int qid, int aid) {
    answers.add({'questionId': '$qid', 'answerId': '$aid'});
  }

  sendSurvey() async {
    final _user = await UserDao().getFirst();
    final _data = {
      'username': _user.firstName,
      'sudalgaaId': model.id,
      'answers': answers..toList(growable: false),
    };

    loadingSubjc.add(true);
    final _response = await ConsumerClient().sendSurvey(_data);
    loadingSubjc.add(false);

    if (_response.isSuccess) {
      successSubj.add('Баярлала. Таны судалгаа амжилттай илгээгдлээ.');
    } else {
      showErrorSubjc.add(_response.message);
    }
  }
}
