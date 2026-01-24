import 'dart:developer';
import 'package:g_json/g_json.dart';
import 'package:rxdart/subjects.dart';
import 'package:ufe/app/future/future_quiz/quiz_model.dart';

import '../../../client/consumer_client.dart';
import '../../../config/io_bloc.dart';
import 'quiz_list_model.dart';

class FutureQuizBloc extends IOBloc {
  final nextSubjc = PublishSubject<int>();
  final QuizListModel item;

  QuizModel quiz = QuizModel(JSON.nil);

  FutureQuizBloc({required this.item});

  getQuestions() async {
    loadingSubjc.add(true);
    final _response = await ConsumerClient().getQuizDetail(item.id);
    log(_response.data.rawString());
    if (_response.isSuccess) {
      quiz = QuizModel(_response.data);
      loadingSubjc.add(false);
    } else {
      loadingSubjc.addError(_response.message);
    }
  }

  checkQuiz(String percent, String alert) async {
    loadingSubjc.add(true);
    final _response = await ConsumerClient().checkQuiz(
      item.id.toString(),
      percent,
    );
    loadingSubjc.add(false);

    if (_response.isSuccess) {
      showSuccessSubjc.add(alert);
    } else {
      showErrorSubjc.add(_response.message);
    }
  }

  finish(int index) {
    final _percent = (index / quiz.questions.length * 100).toInt();
    final _text = 'Та $_percent% -ын амжилттай хариуллаа. '
        'Дахин хариулж оноогоо нэмэх боломжтой. Баярлалаа';
    checkQuiz(_percent.toString(), _text);
  }

  next(int index) {
    if (index == quiz.questions.length - 1) {
      final _text = 'Та 100% -ын амжилттай хариуллаа. Баярлалаа';
      checkQuiz('100', _text);
    } else {
      nextSubjc.add(index + 1);
    }
  }
}
