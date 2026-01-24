import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ufe/app/student/student_grade/student_grade_item/student_grade_item_screen.dart';
import 'package:ufe/app/student/student_grade/student_grade_list/student_grade_list_bloc.dart';
import 'package:ufe/app/student/student_grade/student_grade_list/student_grade_list_model.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentGradeListScreen extends IOScreen {
  static const routeName = 'StudentGradeListScreen';
  final StudentGradeListBloc bloc;
  StudentGradeListScreen({required this.bloc}) : super(bloc: bloc);
  @override
  State createState() => _State();
}

class _State extends IOScreenState<StudentGradeListScreen> {
  List<StudentGradeListModel> get _list {
    return widget.bloc.list;
  }

  @override
  void initState() {
    super.initState();
    widget.bloc.getList();
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Дүн',
      child: StreamBuilder<bool>(
          stream: widget.bloc.loadingSubjc.stream,
          builder: (context, snapshot) {
            return snapshot.hasData
                ? _list.isNotEmpty
                    ? _buildList()
                    : IONoData()
                : snapshot.hasError
                    ? IOServiceFail(text: snapshot.error as String)
                    : IOCircularIndicator();
          }),
    );
  }

  _buildList() {
    return AnimationLimiter(
      child: ListView.separated(
        itemBuilder: (context, index) {
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: Duration(milliseconds: 375),
            child: SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: _ListWidget(
                  model: _list[index],
                  onTapped: gototDetail,
                ),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: 10);
        },
        padding: EdgeInsets.all(20),
        itemCount: widget.bloc.list.length,
      ),
    );
  }

  gototDetail(StudentGradeListModel model) {
    Navigator.pushNamed(
      context,
      StudentGradeItemScreen.routeName,
      arguments: model,
    );
  }
}

class _ListWidget extends StatelessWidget {
  final StudentGradeListModel model;
  final Function(StudentGradeListModel) onTapped;
  _ListWidget({required this.model, required this.onTapped});
  @override
  Widget build(BuildContext context) {
    return IOInkwell(
      onTapped: () {
        onTapped(model);
      },
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: IOColor.backgroundSecondary,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: RichText(
                maxLines: 5,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: model.lessonCode,
                      style: IOTextStyle.subtitle1,
                    ),
                    TextSpan(
                      text: ' - ',
                      style: IOTextStyle.paragraph1,
                    ),
                    TextSpan(
                      text: model.lessonName,
                      style: IOTextStyle.paragraph1,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 10),
            Icon(
              Icons.arrow_right_alt_outlined,
              color: IOColor.orange,
              size: 24,
            )
          ],
        ),
      ),
    );
  }
}
