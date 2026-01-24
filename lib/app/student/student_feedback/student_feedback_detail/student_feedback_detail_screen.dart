import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_feedback/student_feedback_detail/student_feedback_detail_bloc.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';

class StudentFeedbackDetailScreen extends IOScreen {
  static const routeName = 'StudentFeedbackDetailScreen';
  final StudentFeedbackDetailBloc bloc;

  StudentFeedbackDetailScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _State createState() => _State();
}

class _State extends IOScreenState<StudentFeedbackDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Санал гомдол',
      child: Container(),
    );
  }
}
