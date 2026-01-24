import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_shadow.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentItemButtons extends StatelessWidget {
  final VoidCallback? tappedLibrary;
  final VoidCallback? tappedStudentsUnion;
  final VoidCallback? tappedTeachersInfo;

  StudentItemButtons({
    this.tappedLibrary,
    this.tappedStudentsUnion,
    this.tappedTeachersInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 1,
            child: _Button(
              icon: Icons.book_outlined,
              title: 'Номын сан',
              onPressed: tappedLibrary,
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            flex: 1,
            child: _Button(
              icon: Icons.local_library_outlined,
              title: 'Оюутны холбоо',
              onPressed: tappedStudentsUnion,
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            flex: 1,
            child: _Button(
              icon: Icons.location_history_outlined,
              title: 'Багш нарын мэдээлэл',
              onPressed: tappedTeachersInfo,
            ),
          ),
        ],
      ),
    );
  }
}

class _Button extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onPressed;

  _Button({
    required this.icon,
    required this.title,
    this.onPressed,
  });

  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              decoration: BoxDecoration(
                color: IOColor.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: IOShadow.grey,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    icon,
                    color: IOColor.iconActive,
                    size: 30,
                  ),
                  Text(
                    title,
                    style: IOTextStyle.paragraph1,
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              splashColor: IOColor.borderAlpha,
              borderRadius: BorderRadius.circular(10),
              onTap: onPressed,
            ),
          )
        ],
      ),
    );
  }
}
