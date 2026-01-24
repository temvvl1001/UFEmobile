import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedule_item_bloc.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedule_item_screen.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_list/student_schedule_list_bloc.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_list/student_schedule_semister_model.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_scaffold_tabbar.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/config/io_screen.dart';

class StudentScheduleListScreen extends IOScreen {
  static const routeName = 'StudentScheduleListScreen';
  final StudentScheduleListBloc bloc;

  StudentScheduleListScreen({required this.bloc}) : super(bloc: bloc);
  @override
  State createState() => _State();
}

class _State extends IOScreenState<StudentScheduleListScreen> {
  final _title = 'Хичээлийн хуваарь';

  List<StudentScheduleSemesterModel> get _semesters {
    return widget.bloc.semesters;
  }

  @override
  void initState() {
    super.initState();
    widget.bloc.getSemister();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: widget.bloc.loadingSubjc.stream,
      builder: (context, snapshot) {
        return snapshot.hasData
            ? _semesters.isNotEmpty
                ? IOScaffoldTabbar(
                    title: _title,
                    titles: _semesters.map((e) => e.semesterName).toList(),
                    childs: _semesters.map((e) {
                      final _bloc = StudentScheduleItemBloc(semester: e);
                      return StudentScheduleItemScreen(bloc: _bloc);
                    }).toList(),
                    scrollable: true,
                  )
                : IOScaffold(
                    title: _title,
                    child: IONoData(),
                  )
            : IOScaffold(
                title: _title,
                child: snapshot.hasError
                    ? IOServiceFail(text: snapshot.error as String)
                    : IOCircularIndicator());
      },
    );
  }
}
