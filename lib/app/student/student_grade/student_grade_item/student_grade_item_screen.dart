import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_grade/student_grade_item/student_grade_item_bloc.dart';
import 'package:ufe/app/student/student_grade/student_grade_item/widgets/student_grade_item_description.dart';
import 'package:ufe/app/student/student_grade/student_grade_item/widgets/student_grade_item_detail.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/utils/extendtions/date.dart';

class StudentGradeItemScreen extends IOScreen {
  static const routeName = 'StudentGradeItemScreen';
  final StudentGradeIttemBloc bloc;
  StudentGradeItemScreen({required this.bloc}) : super(bloc: bloc);
  @override
  State createState() => _State();
}

class _State extends IOScreenState<StudentGradeItemScreen> {
  @override
  void initState() {
    super.initState();
    widget.bloc.getDetail();
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: widget.bloc.item.lessonName,
      child: StreamBuilder<Object>(
          stream: widget.bloc.loadingSubjc.stream,
          builder: (context, snapshot) {
            return snapshot.hasData
                ? _buildBody()
                : snapshot.hasError
                    ? IOServiceFail(text: snapshot.error as String)
                    : IOCircularIndicator();
          }),
    );
  }

  _buildBody() {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            height: 15,
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                StudentGradeItemDescription(
                  color: IOColor.green,
                  text: 'Авсан оноо',
                ),
                SizedBox(width: 15),
                StudentGradeItemDescription(
                  color: IOColor.orange,
                  text: 'Авах оноо',
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: IOColor.backgroundSecondary,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                StudentGradeItemDetail(
                  title: 'Нийт оноо',
                  point: widget.bloc.totalPoint.toString(),
                  grade: widget.bloc.totalGrade.toString(),
                ),
                Container(
                  height: 1,
                  color: IOColor.background,
                ),
                SizedBox(height: 10),
                ..._buildList()
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildList() {
    List<Widget> list = [];

    for (final item in widget.bloc.items) {
      list.add(StudentGradeItemDetail(
        title: item.curriculumMappingGradingTypeName,
        date: Date.getDate('yyyy-MM-dd', item.date),
        point: item.point.toString(),
        grade: item.avakhOnoo.toString(),
      ));
    }

    // Ирц
    list.add(StudentGradeItemDetail(
      title: 'Ирц',
      point: widget.bloc.totalPAttendance.toString(),
      grade: widget.bloc.totalGAttendance.toString(),
    ));

    // 💡 Шинэ дүнгийн төрөл
    list.add(StudentGradeItemDetail(
      title: 'Улирал дундын дүн',
      point: widget.bloc.midTermPoint.toString(),
      grade: widget.bloc.midTermGrade.toString(),
    ));

    list.add(StudentGradeItemDetail(
      title: 'Семестрийн дүн',
      point: widget.bloc.semesterPoint.toString(),
      grade: widget.bloc.semesterGrade.toString(),
    ));

    list.add(StudentGradeItemDetail(
      title: 'Бие даалт',
      point: widget.bloc.workPoint.toString(),
      grade: widget.bloc.workGrade.toString(),
    ));

    list.add(StudentGradeItemDetail(
      title: 'Хүмүүжил / Хандлага',
      point: widget.bloc.behaviorPoint.toString(),
      grade: widget.bloc.behaviorGrade.toString(),
    ));

    list.add(StudentGradeItemDetail(
      title: 'Улирал эцсийн дүн',
      point: widget.bloc.finalPoint.toString(),
      grade: widget.bloc.finalGrade.toString(),
    ));

    return list;
  }
}
