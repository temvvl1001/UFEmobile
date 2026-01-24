import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentGradeItemDescription extends StatelessWidget {
  final Color color;
  final String text;

  StudentGradeItemDescription({required this.color, required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(3),
              color: color,
            ),
          ),
          Text(
            text,
            style: IOTextStyle.caption1.copyWith(
              color: IOColor.textMedium,
            ),
          )
        ],
      ),
    );
  }
}
