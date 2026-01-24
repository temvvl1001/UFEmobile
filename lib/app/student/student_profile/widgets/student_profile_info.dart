import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentProfileInfo extends StatelessWidget {
  final IconData icon;
  final String title;

  StudentProfileInfo({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: IOColor.backgroundSecondary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: IOColor.blue,
              size: 20,
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Container(
              height: 40,
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: IOColor.backgroundSecondary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                title,
                style: IOTextStyle.paragraph1,
              ),
            ),
          )
        ],
      ),
    );
  }
}
