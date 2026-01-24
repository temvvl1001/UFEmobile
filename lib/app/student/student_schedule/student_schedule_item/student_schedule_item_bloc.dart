import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedule_itetm_model.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedult_lesson_model.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_list/student_schedule_semister_model.dart';
import 'package:ufe/client/student_client.dart';
import 'package:ufe/config/io_bloc.dart';

class StudentScheduleItemBloc extends IOBloc {
  final StudentScheduleSemesterModel semester;

  List<StudentScheduleItemModel> mon = [];
  List<StudentScheduleItemModel> tue = [];
  List<StudentScheduleItemModel> wed = [];
  List<StudentScheduleItemModel> thu = [];
  List<StudentScheduleItemModel> fri = [];
  List<StudentScheduleItemModel> sat = [];
  List<StudentScheduleItemModel> sun = [];
  List<StudentScheduleLessonModel> current = [];

  StudentScheduleItemBloc({required this.semester});

  int index = 0;
  PageController controller = PageController();

  int get getFirstIndex {
    if (mon.isNotEmpty) return 0;
    if (tue.isNotEmpty) return 1;
    if (wed.isNotEmpty) return 2;
    if (thu.isNotEmpty) return 3;
    if (fri.isNotEmpty) return 4;
    if (sat.isNotEmpty) return 5;
    if (sun.isNotEmpty) return 6;
    return -1;
  }

  int get getFirstPageIndex {
    return getFirstIndex >= 0 ? getFirstIndex : 0;
  }

  getSchedule() async {
    final _response = await StudentClient().getSchedule(semester.id);

    if (_response.isSuccess) {
      final all = _response.json['data'].listValue
          .map((e) => StudentScheduleItemModel(e))
          .toList();
      current = _response.json['myCurrentLessons'].listValue
          .map((e) => StudentScheduleLessonModel(e))
          .toList();
      mon = all.where((element) => element.dayId == 1).toList();
      tue = all.where((element) => element.dayId == 2).toList();
      wed = all.where((element) => element.dayId == 3).toList();
      thu = all.where((element) => element.dayId == 4).toList();
      fri = all.where((element) => element.dayId == 5).toList();
      sat = all.where((element) => element.dayId == 6).toList();
      sun = all.where((element) => element.dayId == 7).toList();

      index = getFirstIndex;
      controller = PageController(initialPage: getFirstPageIndex);

      loadingSubjc.add(false);
    } else {
      loadingSubjc.addError('Уучлаарай. Хичээлийн хуваарь авахад алдаа гарлаа');
    }
  }
}
