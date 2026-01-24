import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedule_item_bloc.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/widgets/student_schedule_item_days.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/widgets/student_schedule_item_lessons.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/config/io_screen.dart';

class StudentScheduleItemScreen extends IOScreen {
  final StudentScheduleItemBloc bloc;

  StudentScheduleItemScreen({required this.bloc}) : super(bloc: bloc);
  @override
  State createState() => _State();
}

class _State extends IOScreenState<StudentScheduleItemScreen>
    with AutomaticKeepAliveClientMixin<StudentScheduleItemScreen> {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    widget.bloc.getSchedule();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return StreamBuilder<bool>(
      stream: widget.bloc.loadingSubjc.stream,
      builder: (context, snapshot) {
        return snapshot.hasData
            ? _build()
            : snapshot.hasError
                ? IOServiceFail(text: snapshot.error as String)
                : IOCircularIndicator();
      },
    );
  }

  _build() {
    return Column(
      children: [
        StudentScheduleItemDays(
          bloc: widget.bloc,
          selectedIndex: widget.bloc.index,
          onTapped: (indx) {
            setState(() {
              widget.bloc.index = indx;
              widget.bloc.controller.animateToPage(
                indx,
                duration: Duration(milliseconds: 100),
                curve: Curves.easeIn,
              );
            });
          },
        ),
        Expanded(
          child: widget.bloc.index >= 0
              ? PageView(
                  physics: NeverScrollableScrollPhysics(),
                  controller: widget.bloc.controller,
                  children: [
                    StudentScheduleItemLessons(
                      items: widget.bloc.mon,
                      current: widget.bloc.current,
                    ),
                    StudentScheduleItemLessons(
                      items: widget.bloc.tue,
                      current: widget.bloc.current,
                    ),
                    StudentScheduleItemLessons(
                      items: widget.bloc.wed,
                      current: widget.bloc.current,
                    ),
                    StudentScheduleItemLessons(
                      items: widget.bloc.thu,
                      current: widget.bloc.current,
                    ),
                    StudentScheduleItemLessons(
                      items: widget.bloc.fri,
                      current: widget.bloc.current,
                    ),
                    StudentScheduleItemLessons(
                      items: widget.bloc.sat,
                      current: widget.bloc.current,
                    ),
                    StudentScheduleItemLessons(
                      items: widget.bloc.sun,
                      current: widget.bloc.current,
                    ),
                  ],
                )
              : IONoData(),
        ),
      ],
    );
  }
}
