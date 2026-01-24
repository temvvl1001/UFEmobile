import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_teacher/models/student_teacher_model.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentTeacherWidget extends StatelessWidget {
  final StudentTeacherModel model;

  StudentTeacherWidget({required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: IOColor.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            width: 70,
            height: 100,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: model.decodedPic != null
                  ? Image.memory(
                      model.decodedPic!,
                      fit: BoxFit.cover,
                    )
                  : Container(),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  model.fullNameL,
                  style: IOTextStyle.subtitle1,
                  textAlign: TextAlign.center,
                ),
                Text(
                  model.position,
                  textAlign: TextAlign.center,
                  style: IOTextStyle.paragraph1.copyWith(
                    color: IOColor.textMedium,
                  ),
                ),
                SizedBox(height: 10),
                _Item(
                  desc: Icons.room_outlined,
                  text: model.roomNumber,
                ),
                _Item(
                  desc: Icons.email_outlined,
                  text: model.email,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final IconData desc;
  final String text;

  _Item({required this.desc, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(
          desc,
          color: IOColor.textMedium,
          size: 20,
        ),
        SizedBox(width: 16),
        Text(text),
      ],
    );
  }
}
