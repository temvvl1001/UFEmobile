import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_feedback/student_feedback_list/student_feedback_list_bloc.dart';
import 'package:ufe/components/io_button.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_font.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentFeedbackListScreen extends IOScreen {
  static const routeName = 'StudentFeedbackListScreen';
  final StudentFeedbackListBloc bloc;

  StudentFeedbackListScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _State createState() => _State();
}

class _State extends IOScreenState<StudentFeedbackListScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Санал гомдол',
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Гарчиг',
                  style: IOTextStyle.title1,
                ),
                SizedBox(height: 10),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: IOColor.backgroundSecondary,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: TextField(
                    maxLines: 1,
                    keyboardType: TextInputType.text,
                    style: IOTextStyle.headline5.copyWith(
                      fontFamily: IOFont.regular,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                    onChanged: (text) {},
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Санал хүсэлт',
                  style: IOTextStyle.title1,
                ),
                SizedBox(height: 10),
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: IOColor.backgroundSecondary,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: TextField(
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    style: IOTextStyle.headline5.copyWith(
                      fontFamily: IOFont.regular,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                    onChanged: (text) {},
                  ),
                )
              ],
            ),
            SizedBox(height: 40),
            IOButton(
              title: 'ИЛГЭЭХ',
              type: IOButtonType.blue,
              isEnabled: true,
              isLoading: false,
              onPressed: () {
                FocusScope.of(context).unfocus();
                // widget.bloc.sendFeedback();
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
