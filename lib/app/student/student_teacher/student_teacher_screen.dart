import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_teacher/models/student_teacher_department_model.dart';
import 'package:ufe/app/student/student_teacher/student_teacher_bloc.dart';
import 'package:ufe/app/student/student_teacher/widgets/student_teacher_widget.dart';
import 'package:ufe/components/io_bottom_sheet.dart';
import 'package:ufe/components/io_button_picker.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/config/io_screen.dart';

class StudentTeacherScreen extends IOScreen {
  static const routeName = 'StudentTeacherScreen';
  final StudentTeacherBloc bloc;

  StudentTeacherScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _StudentTeacherScreenState createState() => _StudentTeacherScreenState();
}

class _StudentTeacherScreenState extends IOScreenState<StudentTeacherScreen> {
  @override
  void initState() {
    super.initState();
    widget.bloc.getDepartments();
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Багш нарын мэдээлэл',
      child: StreamBuilder<List<StudentTeacherDepartmentModel>>(
          stream: widget.bloc.departmentSubj.stream,
          builder: (context, departmentSnap) {
            return departmentSnap.hasData
                ? departmentSnap.requireData.isNotEmpty
                    ? Column(
                        children: [
                          _buildPicker(departmentSnap.requireData),
                          Expanded(
                            child: StreamBuilder<bool>(
                              initialData: true,
                              stream: widget.bloc.teacherSubj.stream,
                              builder: (context, teacherSnap) {
                                return teacherSnap.requireData
                                    ? IOCircularIndicator()
                                    : teacherSnap.hasError
                                        ? IOServiceFail()
                                        : widget.bloc.teachers.isEmpty
                                            ? IONoData()
                                            : _buildList();
                              },
                            ),
                          ),
                        ],
                      )
                    : IONoData()
                : departmentSnap.hasError
                    ? IOServiceFail()
                    : IOCircularIndicator();
          }),
    );
  }

  _buildPicker(List<StudentTeacherDepartmentModel> departments) {
    return Container(
      padding: EdgeInsets.all(20),
      child: IOButtonPicker(
        title: 'Тэнхим',
        value: widget.bloc.selectedDepartment.departmentName,
        onPressed: () {
          IOBottomSheet(
            values: departments.map((e) => e.departmentName).toList(),
            onTapped: (indx) {
              setState(() {
                widget.bloc.selectedDepartment = departments[indx];
                widget.bloc.getTechers();
              });
            },
          ).show(context);
        },
      ),
    );
  }

  _buildList() {
    final list = widget.bloc.teachers;
    return ListView.separated(
      itemBuilder: (context, index) {
        return StudentTeacherWidget(model: list[index]);
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 10);
      },
      padding: EdgeInsets.all(20),
      itemCount: list.length,
    );
  }
}
