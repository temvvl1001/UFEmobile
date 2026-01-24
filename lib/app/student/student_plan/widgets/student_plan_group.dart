import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_plan/models/student_plan_model.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentPlanGroup extends StatelessWidget {
  final StudentPlanGroupModel item;
  const StudentPlanGroup({required this.item});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      iconColor: IOColor.pink,
      collapsedIconColor: IOColor.pink,
      title: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                item.coursePlanGroupName,
                style: IOTextStyle.title3.copyWith(
                  color: IOColor.pink,
                ),
              ),
            ),
          ),
          Text(
            '${item.collectedCredits}/${item.minimumCredit}',
            style: IOTextStyle.paragraph2,
          ),
        ],
      ),
      children: item.coursePlanLessons
          .map(
            (e) => Container(
              color: e.point == null
                  ? Colors.white
                  : e.point! >= 60
                      ? Colors.greenAccent
                      : Colors.redAccent,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        e.lessonCode,
                        style: IOTextStyle.paragraph2,
                        textAlign: TextAlign.left,
                      ),
                    ),
                    Expanded(
                      flex: 8,
                      child: Text(
                        e.lessonName,
                        style: IOTextStyle.paragraph2,
                        textAlign: TextAlign.left,
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        e.credit.toString(),
                        style: IOTextStyle.paragraph2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        e.point == null ? '-' : e.point.toString(),
                        style: IOTextStyle.paragraph2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
