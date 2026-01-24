import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ufe/app/forgot/forgot_screen.dart';
import 'package:ufe/app/login/login_student/login_student_bloc.dart';
import 'package:ufe/app/student/student_tabbar/student_tabbar_screen.dart';
import 'package:ufe/components/io_button.dart';
import 'package:ufe/components/io_textfield.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class LoginStudentScreen extends IOScreen {
  static const routeName = "LoginStudentScreen";

  final LoginStudentBloc bloc;

  LoginStudentScreen({required this.bloc}) : super(bloc: bloc);

  @override
  State createState() => _LoginStudentScreenState();
}

class _LoginStudentScreenState extends IOScreenState<LoginStudentScreen> {
  late StreamSubscription successListener;

  @override
  void initState() {
    super.initState();
    successListener = widget.bloc.showSuccessSubjc.listen((value) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        StudentTabbarScreen.routeName,
        (route) => false,
      );
    });
  }

  @override
  void dispose() {
    successListener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: IOColor.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: IOColor.background,
        title: Text(
          'Оюутан',
          style: IOTextStyle.headline5,
        ),
        iconTheme: IconThemeData(color: IOColor.iconInactive),
      ),
      body: StreamBuilder<bool>(
          initialData: false,
          stream: widget.bloc.loadingSubjc.stream,
          builder: (context, loadingSnap) {
            return AbsorbPointer(
              absorbing: loadingSnap.requireData,
              child: SafeArea(
                  bottom: true,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: constraints.maxHeight,
                            minHeight: constraints.maxHeight,
                          ),
                          child: Container(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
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
                                        'НЭВТРЭХ',
                                        style: IOTextStyle.headline5,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(height: 40),
                                    IOTextField(
                                      placeholder: 'Нэвтрэх нэр',
                                      prefixIcon: Icons.account_circle_outlined,
                                      type: IOTextFieldType.text,
                                      isValid: true,
                                      onChanged: (text) {
                                        widget.bloc.username = text;
                                      },
                                    ),
                                    SizedBox(height: 20),
                                    IOTextField(
                                      placeholder: 'Нууц үг',
                                      prefixIcon: Icons.lock_outline,
                                      type: IOTextFieldType.password,
                                      isValid: true,
                                      onChanged: (text) {
                                        widget.bloc.password = text;
                                      },
                                    ),
                                    SizedBox(height: 20),
                                    GestureDetector(
                                      onTap: toForgot,
                                      child: Text(
                                        'Нууц үг мартсан',
                                        textAlign: TextAlign.end,
                                        style: IOTextStyle.subtitle1.copyWith(
                                          color: IOColor.blue,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Hero(
                                  tag: 'login student button',
                                  child: IOButton(
                                    title: 'Нэвтрэх',
                                    type: IOButtonType.blue,
                                    isLoading: loadingSnap.requireData,
                                    onPressed: widget.bloc.login,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  )),
            );
          }),
    );
  }

  void toForgot() {
    Navigator.of(context).pushNamed(
      ForgotScreen.routeName,
    );
  }
}
