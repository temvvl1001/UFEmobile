import 'package:flutter/material.dart';
import 'package:ufe/app/login/login_main/login_main_bloc.dart';
import 'package:ufe/app/login/login_other/login_other_screen.dart';
import 'package:ufe/app/login/login_student/login_student_screen.dart';
import 'package:ufe/components/io_button.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/models/token_model.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class LoginMainScreen extends IOScreen {
  static const routeName = "LoginScreen";

  final LoginMainBloc bloc;

  LoginMainScreen({required this.bloc}) : super(bloc: bloc);

  @override
  State createState() => _LoginScreenState();
}

class _LoginScreenState extends IOScreenState<LoginMainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: IOColor.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Hero(
                    tag: 'login ufe logo',
                    child: Image.asset(
                      'assets/images/ufe_logo.png',
                      width: 90,
                      height: 90,
                    ),
                  ),
                  SizedBox(height: 20),
                  Hero(
                    tag: 'login ufe title',
                    child: Text(
                      'Сайн байна уу?',
                      style: IOTextStyle.headline5,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Та оюутан уу, төгсөгч үү эсвэл элсэгч үү?',
                    style: IOTextStyle.subtitle1,
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Hero(
                    tag: 'login student button',
                    child: IOButton(
                      title: 'Оюутан',
                      type: IOButtonType.blue,
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          LoginStudentScreen.routeName,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                  IOButton(
                    title: 'Төгсөгч',
                    type: IOButtonType.white,
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        LoginOtherScreen.routeName,
                        arguments: TokenType.graduated,
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  IOButton(
                    title: 'Ирээдүйн оюутан',
                    type: IOButtonType.white,
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        LoginOtherScreen.routeName,
                        arguments: TokenType.newStudent,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
