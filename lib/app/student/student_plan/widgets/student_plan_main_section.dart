import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_plan/models/student_plan_model.dart';
import 'package:ufe/app/student/student_plan/widgets/student_plan_section.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentPlanMainSection extends StatelessWidget {
  final StudentPlanMainSectionModel item;
  const StudentPlanMainSection({required this.item});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      iconColor: IOColor.textHigh,
      collapsedIconColor: IOColor.textHigh,
      title: Text(
        item.coursePlanSectionMainName,
        style: IOTextStyle.title1,
      ),
      children: item.coursePlanSections
          .map((e) => StudentPlanSection(
                item: e,
              ))
          .toList(),
    );
  }
}
