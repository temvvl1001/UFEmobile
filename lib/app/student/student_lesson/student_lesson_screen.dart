import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:ufe/app/student/student_grade/student_grade_list/student_grade_list_screen.dart';
import 'package:ufe/app/student/student_lesson/student_lesson_bloc.dart';
import 'package:ufe/app/student/student_lesson/widgets/student_lesson_button.dart';
import 'package:ufe/app/student/student_payment/student_payment_screen.dart';
import 'package:ufe/app/student/student_plan/student_plan_screen.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_list/student_schedule_list_screen.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';

class StudentLessonScreen extends IOScreen {
  final StudentLessonBloc bloc;

  StudentLessonScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _StudentLessonScreenState createState() => _StudentLessonScreenState();
}

class _StudentLessonScreenState extends IOScreenState<StudentLessonScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 1,
                  child: StudentLessonButton(
                    icon: Feather.dollar_sign,
                    title: 'Төлбөр',
                    details: [
                      'Төлбөрийн түүх',
                      'Төлбөр төлөх',
                    ],
                    gradient1: IOColor.blue.withOpacity(0.8),
                    gradient2: IOColor.blueGradiant.withOpacity(0.8),
                    onTapped: gotoPayment,
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  flex: 1,
                  child: StudentLessonButton(
                    icon: Feather.award,
                    title: 'Дүн харах',
                    details: [
                      'Дүнгийн задаргаа',
                    ],
                    gradient1: IOColor.grittly.withOpacity(0.8),
                    gradient2: IOColor.grittlyGradiant.withOpacity(0.8),
                    onTapped: gotoGrade,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 1,
                  child: StudentLessonButton(
                    icon: Feather.book,
                    title: 'Хичээлийн хуваарь',
                    details: [
                      '7 хоногоор харах',
                      'Улирлаар харах',
                    ],
                    gradient1: IOColor.navy.withOpacity(0.8),
                    gradient2: IOColor.navyGradiant.withOpacity(0.8),
                    onTapped: gotoSchedule,
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  flex: 1,
                  child: StudentLessonButton(
                    icon: Feather.pen_tool,
                    title: 'Сургалтын төлөвлөгөө',
                    details: [
                      'Үзсэн хичээлүүд',
                      'Үзэх хичээлүүд',
                    ],
                    gradient1: IOColor.pink.withOpacity(0.8),
                    gradient2: IOColor.pinkGradiant.withOpacity(0.8),
                    onTapped: gotoPlan,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  gotoPayment() {
    Navigator.pushNamed(context, StudentPaymentScreen.routeName);
  }

  gotoSchedule() {
    Navigator.pushNamed(context, StudentScheduleListScreen.routeName);
  }

  gotoGrade() {
    Navigator.pushNamed(context, StudentGradeListScreen.routeName);
  }

  gotoPlan() {
    Navigator.pushNamed(context, StudentPlanScreen.routeName);
  }
}
