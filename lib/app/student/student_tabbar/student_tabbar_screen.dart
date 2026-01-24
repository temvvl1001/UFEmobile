import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:ufe/app/student/student_event/student_event_bloc.dart';
import 'package:ufe/app/student/student_event/student_event_screen.dart';
import 'package:ufe/app/student/student_home/student_home_bloc.dart';
import 'package:ufe/app/student/student_home/student_home_screen.dart';
import 'package:ufe/app/student/student_lesson/student_lesson_bloc.dart';
import 'package:ufe/app/student/student_lesson/student_lesson_screen.dart';
import 'package:ufe/app/student/student_notification/student_notification_screen.dart';
import 'package:ufe/app/student/student_profile/student_profile_bloc.dart';
import 'package:ufe/app/student/student_profile/student_profile_screen.dart';
import 'package:ufe/app/student/student_qr/student_qr_screen.dart';
import 'package:ufe/app/student/student_qr/student_qr_action_screen.dart';
import 'package:ufe/app/student/student_tabbar/widgets/student_tabbar_floar.dart';
import 'package:ufe/app/student/student_tabbar/widgets/student_tabbar_item.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/constants/constans.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/models/student_dao.dart';

class StudentTabbarScreen extends StatefulWidget {
  static const routeName = "StudentHomeScreen";

  @override
  _StudentHomeScreenState createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentTabbarScreen> {
  int _currentIndex = 0;
  bool _isITSBProgram = false;

  final _items = [
    StudentHomeScreen(
      bloc: StudentHomeBloc(),
    ),
    StudentEventScreen(
      bloc: StudentEventBloc(),
    ),
    QRScannerScreen(),
    StudentLessonScreen(
      bloc: StudentLessonBloc(),
    ),
    StudentProfileScreen(
      bloc: StudentProfileBloc(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _checkStudentProgram();
  }

  Future<void> _checkStudentProgram() async {
    try {
      final student = await StudentDao().getFirst();
      print("===== Student data: $student =====");
      print("===== Student program: ${student?.program} =====");

      if (student != null && student.program != null) {
        setState(() {
          _isITSBProgram = student.program!.toLowerCase().trim() == 'итсб';
        });
        print("===== Is ITSB: $_isITSBProgram =====");
      }
    } catch (e) {
      print("===== Error checking program: $e =====");
    }
  }

  _onTapped(int index) {
    if (index == 2 && !_isITSBProgram) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'QR код уншигч зөвхөн ИТСБ хөтөлбөрийн оюутнуудад зориулагдсан'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _currentIndex = index;
    });
  }

  _toCondition() {
    final _model = WebViewModel(
      title: 'Нууцлалын бодлого',
      url: domain + '/uploads/ufe.html',
    );
    Navigator.pushNamed(
      context,
      WebViewScreen.routeName,
      arguments: _model,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Оюутан',
      actions: [
        IconButton(
          splashRadius: 30,
          icon: Icon(
            Icons.help_outline,
            color: IOColor.iconActive,
          ),
          onPressed: _toCondition,
        ),
        IconButton(
          splashRadius: 30,
          icon: Icon(
            Icons.notifications_none_outlined,
            color: IOColor.iconActive,
          ),
          onPressed: gotoNotification,
        ),
      ],
      floatLocation: FloatingActionButtonLocation.centerDocked,
      floatButton: _isITSBProgram
          ? StudentTabbarFloat(onTapped: () {
              _onTapped(2);
            })
          : null,
      bottomBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            StudentTabbarItem(
              icon: Feather.home,
              index: 0,
              currentIndex: _currentIndex,
              onPressed: _onTapped,
            ),
            StudentTabbarItem(
              icon: Feather.calendar,
              index: 1,
              currentIndex: _currentIndex,
              onPressed: _onTapped,
            ),
            SizedBox(width: 40),
            StudentTabbarItem(
              icon: Feather.book_open,
              index: 3,
              currentIndex: _currentIndex,
              onPressed: _onTapped,
            ),
            StudentTabbarItem(
              icon: Feather.user,
              index: 4,
              currentIndex: _currentIndex,
              onPressed: _onTapped,
            ),
          ],
        ),
      ),
      child: _items[_currentIndex],
    );
  }

  gotoNotification() {
    Navigator.pushNamed(context, StudentNotificationScreen.routeName);
  }
}
