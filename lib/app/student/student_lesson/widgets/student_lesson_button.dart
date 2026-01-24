import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_lesson/widgets/student_lesson_detail.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentLessonButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> details;
  final Color gradient1;
  final Color gradient2;
  final VoidCallback onTapped;

  StudentLessonButton({
    required this.icon,
    required this.title,
    required this.details,
    required this.gradient1,
    required this.gradient2,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                gradient2,
                gradient1,
              ],
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 7,
                child: Container(
                  padding: EdgeInsets.fromLTRB(10, 15, 10, 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: IOColor.white,
                            width: 2,
                          ),
                        ),
                        child: Icon(icon, color: IOColor.white),
                      ),
                      SizedBox(height: 10),
                      Text(
                        title,
                        style: IOTextStyle.subtitle1
                            .copyWith(color: IOColor.white),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 6,
                child: Container(
                  child: ClipRRect(
                    clipBehavior: Clip.antiAlias,
                    borderRadius: BorderRadius.circular(15),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                      child: Container(
                        decoration: BoxDecoration(
                          color: IOColor.white.withOpacity(0.1),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: details
                              .map(
                                (text) => StudentLessonDetail(
                                  color: gradient1,
                                  title: text,
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(15),
            highlightColor: IOColor.borderAlpha,
            splashColor: IOColor.borderAlpha,
            onTap: onTapped,
          ),
        )
      ],
    );
  }
}
