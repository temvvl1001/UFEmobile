import 'package:ufe/config/io_bloc.dart';

class LoginMainBloc extends IOBloc {
  final test = "LoginScreen";

  @override
  dispose() {
    super.dispose();
    print("disposed");
  }
}
