import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_plan/student_plan_bloc.dart';
import 'package:ufe/app/student/student_plan/widgets/student_plan_footer.dart';
import 'package:ufe/app/student/student_plan/widgets/student_plan_main_section.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/config/io_screen.dart';

class StudentPlanScreen extends IOScreen {
  static const routeName = 'StudentPlanScreen';
  final StudentPlanBloc bloc;

  StudentPlanScreen({required this.bloc}) : super(bloc: bloc);

  @override
  State<StudentPlanScreen> createState() => _StudentPlanScreenState();
}

class _StudentPlanScreenState extends State<StudentPlanScreen> {
  @override
  void initState() {
    super.initState();
    widget.bloc.getPlan();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: widget.bloc.loadingSubjc.stream,
      builder: (context, snapshot) {
        return snapshot.hasData
            ? IOScaffold(
                title: 'Сургалтын төлөвлөгөө',
                child: Column(
                  children: [
                    Expanded(
                      child: ListView(
                        children: widget.bloc.gradeItems
                            .map((e) => StudentPlanMainSection(item: e))
                            .toList(),
                      ),
                    ),
                    StudentPlanFooter(
                      title: widget.bloc.title,
                      totalCredit: widget.bloc.totalCredit,
                      gpa: widget.bloc.gpa,
                    ),
                  ],
                ),
              )
            : IOScaffold(
                title: 'Сургалтын төлөвлөгөө',
                child: snapshot.hasError
                    ? IOServiceFail(text: snapshot.error as String)
                    : IOCircularIndicator(),
              );
      },
    );
  }
}
