import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentGradeItemDetail extends StatelessWidget {
  final String title;
  final String? date;
  final String grade;
  final String point;

  StudentGradeItemDetail({
    required this.title,
    this.date,
    required this.grade,
    required this.point,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: IOTextStyle.paragraph1,
                ),
                if (date != null)
                  Text(
                    date!,
                    style: IOTextStyle.paragraph2
                        .copyWith(color: IOColor.textMedium),
                  )
              ],
            ),
          ),
          Container(
            width: 70,
            alignment: Alignment.center,
            child: Text(
              point,
              style: IOTextStyle.paragraph1.copyWith(
                color: IOColor.green,
              ),
            ),
          ),
          Container(
            width: 70,
            alignment: Alignment.center,
            child: Text(
              grade,
              style: IOTextStyle.paragraph1.copyWith(
                color: IOColor.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
