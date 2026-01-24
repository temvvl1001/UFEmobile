import 'package:rxdart/rxdart.dart';

class IOBloc {
  final loadingSubjc = BehaviorSubject<bool>();
  final showErrorSubjc = PublishSubject<String>();
  final showSuccessSubjc = PublishSubject<String>();

  dispose() {
    loadingSubjc.close();
    showErrorSubjc.close();
    showSuccessSubjc.close();
  }
}
