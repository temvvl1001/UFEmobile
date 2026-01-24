import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/student_schedule_item_bloc.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_item/widgets/student_schedule_item_day.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentScheduleItemDays extends StatelessWidget {
  final StudentScheduleItemBloc bloc;
  final int selectedIndex;
  final ValueChanged<int> onTapped;

  StudentScheduleItemDays({
    required this.bloc,
    required this.selectedIndex,
    required this.onTapped,
  });

  DateTime get current {
    return DateTime.now();
  }

  DateTime get firstOfWeek {
    return current.subtract(Duration(days: current.weekday - 1));
  }

  @override
  Widget build(BuildContext context) {
    print('dafadsfdasf');
    print(firstOfWeek.toString());
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StudentScheduleItemDay(
                  title: 'Да',
                  value: firstOfWeek.day.toString(),
                  isSelected: selectedIndex == 0,
                  items: bloc.mon,
                  onTapped: () {
                    onTapped(0);
                  },
                ),
                SizedBox(width: 5),
                StudentScheduleItemDay(
                  title: 'Мя',
                  value: firstOfWeek.add(Duration(days: 1)).day.toString(),
                  isSelected: selectedIndex == 1,
                  items: bloc.tue,
                  onTapped: () {
                    onTapped(1);
                  },
                ),
                SizedBox(width: 5),
                StudentScheduleItemDay(
                  title: 'Лх',
                  value: firstOfWeek.add(Duration(days: 2)).day.toString(),
                  isSelected: selectedIndex == 2,
                  items: bloc.wed,
                  onTapped: () {
                    onTapped(2);
                  },
                ),
                SizedBox(width: 5),
                StudentScheduleItemDay(
                  title: 'Пү',
                  value: firstOfWeek.add(Duration(days: 3)).day.toString(),
                  isSelected: selectedIndex == 3,
                  items: bloc.thu,
                  onTapped: () {
                    onTapped(3);
                  },
                ),
                SizedBox(width: 5),
                StudentScheduleItemDay(
                  title: 'Ба',
                  value: firstOfWeek.add(Duration(days: 4)).day.toString(),
                  isSelected: selectedIndex == 4,
                  items: bloc.fri,
                  onTapped: () {
                    onTapped(4);
                  },
                ),
                SizedBox(width: 5),
                StudentScheduleItemDay(
                  title: 'Бя',
                  value: firstOfWeek.add(Duration(days: 5)).day.toString(),
                  isSelected: selectedIndex == 5,
                  items: bloc.sat,
                  onTapped: () {
                    onTapped(5);
                  },
                ),
                SizedBox(width: 5),
                StudentScheduleItemDay(
                  title: 'Ня',
                  value: firstOfWeek.add(Duration(days: 6)).day.toString(),
                  isSelected: selectedIndex == 6,
                  items: bloc.sun,
                  onTapped: () {
                    onTapped(6);
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Хичээлүүд',
            style: IOTextStyle.title2,
          ),
        ],
      ),
    );
  }
}
