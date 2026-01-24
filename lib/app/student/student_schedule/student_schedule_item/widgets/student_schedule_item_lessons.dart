import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedule_itetm_model.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedult_lesson_model.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentScheduleItemLessons extends StatelessWidget {
  final List<StudentScheduleItemModel> items;
  final List<StudentScheduleLessonModel> current;

  StudentScheduleItemLessons({
    required this.items,
    required this.current,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        return _Item(
          model: items[index],
          current: current,
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(height: 10);
      },
      padding: EdgeInsets.all(20),
      itemCount: items.length,
    );
  }
}

class _Item extends StatelessWidget {
  final StudentScheduleItemModel model;
  final List<StudentScheduleLessonModel> current;

  String get name {
    final list = current
        .where((element) => element.lessonCode == model.lessonCode)
        .toList();
    return list.isEmpty ? '' : list.first.lessonName;
  }

  _Item({required this.model, required this.current});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: IOColor.backgroundSecondary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: model.lessonCode,
                  style: IOTextStyle.title2,
                ),
                TextSpan(
                  text: ' - ',
                  style: IOTextStyle.paragraph1,
                ),
                TextSpan(
                  text: name,
                  style: IOTextStyle.paragraph1,
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: model.fullNameL,
                  style: IOTextStyle.title2,
                ),
                TextSpan(
                  text: ' - ',
                  style: IOTextStyle.paragraph1,
                ),
                TextSpan(
                  text: 'БАГШ',
                  style: IOTextStyle.paragraph1,
                ),
              ],
            ),
          ),
          Container(
            height: 1,
            margin: EdgeInsets.symmetric(vertical: 10),
            color: IOColor.white,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Detail(
                title: 'Эхлэх цаг',
                value: model.startTime,
              ),
              _Detail(
                title: 'Өрөө',
                value: model.roomNumber,
              ),
              _Detail(
                title: 'Дуусах цаг',
                value: model.finishTime,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  final String title;
  final String value;

  _Detail({required this.title, required this.value});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: IOTextStyle.caption1.copyWith(
            color: IOColor.textMedium,
          ),
        ),
        Text(
          value,
          style: IOTextStyle.paragraph1,
        )
      ],
    );
  }
}
