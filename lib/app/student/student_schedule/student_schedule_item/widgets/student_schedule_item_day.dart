import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedule_itetm_model.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentScheduleItemDay extends StatelessWidget {
  final String title;
  final String value;
  final List<StudentScheduleItemModel> items;
  final bool isSelected;
  final VoidCallback? onTapped;

  StudentScheduleItemDay({
    required this.title,
    required this.value,
    required this.isSelected,
    required this.items,
    this.onTapped,
  });

  Color get _backgroundColor {
    return isSelected
        ? IOColor.blue
        : items.isNotEmpty
            ? IOColor.white
            : IOColor.backgroundSecondary;
  }

  Color get _foreground {
    return isSelected ? IOColor.white : IOColor.textHigh;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: IOInkwell(
        backgroundColor: _backgroundColor,
        onTapped: items.isNotEmpty ? onTapped : null,
        child: Container(
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: IOTextStyle.subtitle1.copyWith(color: _foreground),
                textAlign: TextAlign.center,
              ),
              Text(
                value,
                style: IOTextStyle.subtitle1.copyWith(color: _foreground),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
