import 'package:flutter/material.dart';

import '../../models/token_dao.dart';
import '../../models/token_model.dart';
import '../../theme/io_color.dart';
import '../future/future_home/future_home_screen.dart';
import '../graduated/graduated_home/graduated_home_screen.dart';
import '../login/login_main/login_main_screen.dart';
import '../student/student_tabbar/student_tabbar_screen.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = 'SplashScreen';

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 1)).then(
      (_) {
        start();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: IOColor.background,
      child: Center(
        child: Image.asset(
          'assets/images/ufe_logo.png',
          width: 200,
          height: 200,
        ),
      ),
    );
  }

  Future<String> get initialRoute async {
    final _token = await TokenDao().getFirst();
    switch (_token.type) {
      case TokenType.graduated:
        return GraduatedHomeScreen.routeName;
      case TokenType.student:
        return StudentTabbarScreen.routeName;
      case TokenType.newStudent:
        return FutureHomeScreen.routeName;
      default:
        return LoginMainScreen.routeName;
    }
  }

  start() async {
    Navigator.pushReplacementNamed(
      context,
      await initialRoute,
    );
  }
}
