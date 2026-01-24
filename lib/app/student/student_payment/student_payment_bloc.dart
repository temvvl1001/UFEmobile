import 'package:ufe/app/student/student_payment/student_payment_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentPaymentBloc extends IOBloc {
  int current = 0;
  List<StudentPaymentModel> payments = [];

  getPayment() async {
    final _response = await StudentClient().getPayment();

    if (_response.isSuccess) {
      // current = _response.json['current'].listValue.first['total'].integerValue;
      payments = _response.json['data'].listValue
          .map((e) => StudentPaymentModel(e))
          .toList();
      loadingSubjc.add(false);
    } else {
      loadingSubjc
          .addError('Уучлаарай. Төлбөрийн мэдээлэл авахад алдаа гарлаа.');
    }
  }
}
