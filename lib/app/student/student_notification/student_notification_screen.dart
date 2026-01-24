import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_notification/student_notification_bloc.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';

class StudentNotificationScreen extends IOScreen {
  static const routeName = 'StudentNotificationScreen';
  final StudentNotificationBloc bloc;

  StudentNotificationScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _State createState() => _State();
}

class _State extends IOScreenState<StudentNotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Мэдэгдэл',
      child: Container(),
    );
  }
}
