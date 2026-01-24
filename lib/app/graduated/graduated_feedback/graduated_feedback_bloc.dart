import 'package:rxdart/rxdart.dart';
import 'package:rxdart/subjects.dart';
import 'package:ufe/client/consumer_client.dart';
import 'package:ufe/config/io_bloc.dart';

class GraduatedFeedbackBloc extends IOBloc {
  final titleSubj = PublishSubject<String>();
  final bodySubj = PublishSubject<String>();

  String titleText = '';
  String bodyText = '';

  Stream<bool> get titleValid => titleSubj.map((text) {
        titleText = text;
        return titleText.isNotEmpty;
      });
  Stream<bool> get bodyValid => bodySubj.map((text) {
        bodyText = text;
        return bodyText.isNotEmpty;
      });

  Stream<bool> get validation => CombineLatestStream.combine2(
        titleValid,
        bodyValid,
        (a, b) {
          return a && b;
        },
      );

  @override
  dispose() {
    titleSubj.close();
    bodySubj.close();
    super.dispose();
  }

  sendFeedback() async {
    loadingSubjc.add(true);
    final _response = await ConsumerClient().sendFeedback(
      title: titleText,
      body: bodyText,
    );
    loadingSubjc.add(false);

    if (_response.isSuccess) {
      showSuccessSubjc.add('Таны санал хүсэлт амжилттай илгээгдлээ');
    } else {
      showErrorSubjc.add(_response.message);
    }
  }
}
