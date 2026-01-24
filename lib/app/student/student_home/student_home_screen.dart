import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_feedback/student_feedback_list/student_feedback_list_screen.dart';
import 'package:ufe/app/student/student_home/student_home_bloc.dart';
import 'package:ufe/app/student/student_home/widgets/student_feedback.dart';
import 'package:ufe/app/student/student_home/widgets/student_item_buttons.dart';
import 'package:ufe/app/student/student_home/widgets/student_news.dart';
import 'package:ufe/app/student/student_home/widgets/student_rule.dart';
import 'package:ufe/app/student/student_library/student_library_screen.dart';
import 'package:ufe/app/student/student_news/student_news_item/student_news_item_screen.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_model.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_screen.dart';
import 'package:ufe/app/student/student_rules/student_rules_screen.dart';
import 'package:ufe/app/student/student_teacher/student_teacher_screen.dart';
import 'package:ufe/app/student/student_union/student_union_screen.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/config/io_screen.dart';

class StudentHomeScreen extends IOScreen {
  final StudentHomeBloc bloc;

  StudentHomeScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _StudentHomeScreenState createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends IOScreenState<StudentHomeScreen> {
  @override
  void initState() {
    super.initState();
    widget.bloc.getNews();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StudentItemButtons(
            tappedLibrary: gotoLibrary,
            tappedStudentsUnion: gotoStudentsUnion,
            tappedTeachersInfo: gotoTeacher,
          ),
          SizedBox(height: 20),
          StudentRule(
            onTapped: () {
              Navigator.pushNamed(context, StudentRulesScreen.routeName);
            },
          ),
          SizedBox(height: 20),
          StudentNews(
            stream: widget.bloc.newsSubj.stream,
            onTappedItem: gotoNewsDetail,
            onTappedAll: gotoNewsList,
          ),
          SizedBox(height: 20),
          StudentFeedback(
            onTappedRule: gotoRule,
            onTappedFeedback: gotoFeedback,
          ),
        ],
      ),
    );
  }

  gotoLibrary() {
    Navigator.pushNamed(context, StudentLibraryScreen.routeName);
  }

  gotoStudentsUnion() {
    Navigator.pushNamed(context, StudentUnionScreen.routeName);
  }

  gotoTeacher() {
    Navigator.pushNamed(
      context,
      StudentTeacherScreen.routeName,
      arguments: widget.bloc.news,
    );
  }

  gotoNewsList() {
    Navigator.pushNamed(
      context,
      StudentsNewsListScreen.routeName,
      arguments: widget.bloc.news,
    );
  }

  gotoNewsDetail(StudentNewsListModel model) {
    Navigator.pushNamed(
      context,
      StudentNewsItemScreen.routeName,
      arguments: model,
    );
  }

  gotoRule() {
    final _model = WebViewModel(
      title: 'Санал гомдол',
      filePath: 'assets/html/student_feedback.html',
    );
    Navigator.pushNamed(context, WebViewScreen.routeName, arguments: _model);
  }

  gotoFeedback() {
    Navigator.pushNamed(context, StudentFeedbackListScreen.routeName);
  }
}
