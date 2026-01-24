import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class ForgotBloc extends IOBloc {
  String username = '';

  login() async {
    if (username.isEmpty) {
      showErrorSubjc.add('Оюутны кодоо оруулна уу');
      return;
    }

    loadingSubjc.add(true);
    final _response = await StudentClient().forgot(username: username);
    loadingSubjc.add(false);

    if (_response.message.isEmpty) {
      showSuccessSubjc.add(
        'Таны бүртгэлтэй мэйл хаягруу нууц үг сэргээх линк явууллаа',
      );
    } else {
      showErrorSubjc.add(_response.message);
    }
  }
}
