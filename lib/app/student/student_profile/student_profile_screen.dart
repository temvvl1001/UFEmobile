import 'package:flutter/material.dart';
import 'package:ufe/app/login/login_main/login_main_screen.dart';
import 'package:ufe/app/student/student_profile/student_profile_bloc.dart';
import 'package:ufe/app/student/student_profile/widgets/student_profile_info.dart';
import 'package:ufe/app/student/student_profile/widgets/student_profile_name.dart';
import 'package:ufe/app/student/student_profile/widgets/student_profile_password.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/models/student_model.dart';

class StudentProfileScreen extends IOScreen {
  final StudentProfileBloc bloc;

  StudentProfileScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _StudentProfileScreenState createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends IOScreenState<StudentProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<StudentModel>(
        future: widget.bloc.student,
        builder: (context, snapshot) {
          return snapshot.hasData
              ? Container(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      StudentProfileName(
                        student: snapshot.requireData,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          StudentProfileInfo(
                            icon: Icons.person_outline,
                            title: snapshot.requireData.username,
                          ),
                          SizedBox(height: 15),
                          StudentProfileInfo(
                            icon: Icons.email_outlined,
                            title: snapshot.requireData.email,
                          ),
                        ],
                      ),
                      StudentProfilePassword(
                        onTapped: gotoLogin,
                      ),
                    ],
                  ),
                )
              : IOCircularIndicator();
        });
  }

  gotoLogin() async {
    await widget.bloc.deleteAll();
    Navigator.pushNamedAndRemoveUntil(
      context,
      LoginMainScreen.routeName,
      (route) => false,
    );
  }
}
