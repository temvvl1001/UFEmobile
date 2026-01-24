import 'package:ufe/config/io_bloc.dart';
import 'package:ufe/models/student_dao.dart';
import 'package:ufe/models/student_model.dart';
import 'package:ufe/models/token_dao.dart';
import 'package:ufe/models/user_dao.dart';

class StudentProfileBloc extends IOBloc {
  Future<StudentModel> get student {
    return StudentDao().getFirst();
  }

  deleteAll() async {
    await TokenDao().deleteAll();
    await UserDao().deleteAll();
  }
}
