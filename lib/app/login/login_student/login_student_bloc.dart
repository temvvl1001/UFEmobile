import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';
import 'package:ufe/models/student_dao.dart';
import 'package:ufe/models/student_model.dart';
import 'package:ufe/models/token_dao.dart';
import 'package:ufe/models/token_model.dart';

class LoginStudentBloc extends IOBloc {
  String username = '';
  String password = '';

  login() async {
    if (username.isEmpty && password.isEmpty) {
      showErrorSubjc.add('Нэвтрэх нэр нууц үгээ оруулна уу');
      return;
    }

    loadingSubjc.add(true);
    final _response = await StudentClient().login(
      username: username,
      password: password,
    );

    final _token = _response.json['token'].stringValue;

    if (_token.isNotEmpty) {
      final _tokenModel = TokenModel();
      _tokenModel.token = _token;
      _tokenModel.type = TokenType.student;

      await TokenDao().deleteAll();
      await TokenDao().insert(_tokenModel);
      getUserInfo();
    } else {
      loadingSubjc.add(false);
      showErrorSubjc.add(_response.message);
    }
  }

  getUserInfo() async {
    final _response = await StudentClient().getUserInfo();
    print("===== Full Response JSON: ${_response.json} =====");
    print("===== Response message: ${_response.message} =====");

    loadingSubjc.add(false);

    if (_response.isSuccess) {
      print("===== Student program: ${_response.json['program']} =====");

      final _student = StudentModel.fromJson(_response.json);
      await StudentDao().deleteAll();
      await StudentDao().insert(_student);

      showSuccessSubjc.add(_response.message);
    } else {
      showErrorSubjc.add(
          'Уучлаарай. Оюутны мэдээлэл авахад алдааг арлаа. Та дараа дахин оролдоно уу');
    }
  }
}
