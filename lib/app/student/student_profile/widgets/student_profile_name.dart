import 'package:flutter/material.dart';
import 'package:ufe/models/student_model.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_font.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentProfileName extends StatelessWidget {
  final StudentModel student;

  StudentProfileName({required this.student});
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: IOColor.textMedium,
                width: 1,
              ),
            ),
            child: Text(
              'Э',
              style: IOTextStyle.headline2.copyWith(
                color: IOColor.textMedium,
                fontFamily: IOFont.semibold,
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            '${student.firstName} ${student.lastName} ',
            style: IOTextStyle.headline5,
          ),
          SizedBox(height: 10),
          Text(
            'Оюутан',
            style: IOTextStyle.paragraph1.copyWith(
              color: IOColor.textMedium,
            ),
          )
        ],
      ),
    );
  }
}
