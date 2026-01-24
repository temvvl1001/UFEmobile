import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_plan/models/student_plan_model.dart';
import 'package:ufe/app/student/student_plan/widgets/student_plan_group.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentPlanSection extends StatelessWidget {
  final StudentPlanSectionModel item;
  const StudentPlanSection({required this.item});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      iconColor: IOColor.navy,
      collapsedIconColor: IOColor.navy,
      title: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: Text(
          item.coursePlanSectionSubName,
          style: IOTextStyle.title2.copyWith(
            color: IOColor.navy,
          ),
        ),
      ),
      children: item.coursePlanGroups
          .map(
            (e) => StudentPlanGroup(
              item: e,
            ),
          )
          .toList(),
    );
  }
}
