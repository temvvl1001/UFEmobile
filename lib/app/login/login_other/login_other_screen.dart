import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ufe/app/future/future_home/future_home_screen.dart';
import 'package:ufe/app/graduated/graduated_home/graduated_home_screen.dart';
import 'package:ufe/app/login/login_other/login_other_bloc.dart';
import 'package:ufe/app/login/login_other/widgets/login_other_social_button.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

import '../../../components/io_circular_indicator.dart';

class LoginOtherScreen extends IOScreen {
  static const routeName = 'LoginOtherScreen';

  final LoginOtherBloc bloc;

  LoginOtherScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _LoginOtherScreenState createState() => _LoginOtherScreenState();
}

class _LoginOtherScreenState extends IOScreenState<LoginOtherScreen> {
  late StreamSubscription graduatedListener;
  late StreamSubscription futureListener;

  @override
  void initState() {
    super.initState();
    graduatedListener = widget.bloc.graduatedLoginSubjc.listen((value) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        GraduatedHomeScreen.routeName,
        (route) => false,
      );
    });

    futureListener = widget.bloc.futureLoginSubjc.listen((value) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        FutureHomeScreen.routeName,
        (route) => false,
      );
    });
  }

  @override
  void dispose() {
    graduatedListener.cancel();
    futureListener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: IOColor.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: IOColor.background,
        title: Text(
          widget.bloc.title,
          style: IOTextStyle.headline5,
        ),
        iconTheme: IconThemeData(
          color: IOColor.iconInactive,
        ),
      ),
      body: StreamBuilder<bool>(
          initialData: false,
          stream: widget.bloc.loadingSubjc.stream,
          builder: (context, loadingSnap) {
            return AbsorbPointer(
              absorbing: loadingSnap.requireData,
              child: loadingSnap.requireData
                  ? IOCircularIndicator()
                  : Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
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
                                // LoginOtherSocialButton(
                                //   title: 'Фэйсбүүк хаягаар нэвтрэх',
                                //   icon: 'assets/icons/ic_facebook.png',
                                //   color: Color.fromRGBO(66, 103, 178, 1),
                                //   onPressed: () {
                                //     widget.bloc.loginWithFacebook();
                                //     // Navigator.pushNamed(context, GraduatedHomeScreen.routeName);
                                //   },
                                // ),
                                // SizedBox(height: 20),
                                LoginOtherSocialButton(
                                  title: 'Гүүгл хаягаар нэвтрэх',
                                  icon: 'assets/icons/ic_google.png',
                                  color: Color.fromRGBO(254, 57, 83, 1),
                                  onPressed: () {
                                    widget.bloc.loginWithGoogle();
                                  },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 20 + MediaQuery.of(context).padding.bottom,
                          )
                        ],
                      )),
            );
          }),
    );
  }
}
