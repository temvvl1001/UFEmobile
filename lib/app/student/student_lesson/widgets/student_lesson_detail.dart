import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentLessonDetail extends StatelessWidget {
  final Color color;
  final String title;

  StudentLessonDetail({required this.color, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              Icons.done_all_outlined,
              color: IOColor.white,
              size: 18,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              maxLines: 2,
              style: IOTextStyle.paragraph2.copyWith(color: IOColor.white),
            ),
          ),
        ],
      ),
    );
  }
}
