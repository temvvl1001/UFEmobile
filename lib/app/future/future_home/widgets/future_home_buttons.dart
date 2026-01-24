import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class FutureHomeButton extends StatelessWidget {
  final VoidCallback onTapEnrollment;
  final VoidCallback onTapStudent;
  final VoidCallback onTap360;

  FutureHomeButton({
    required this.onTapEnrollment,
    required this.onTapStudent,
    required this.onTap360,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          Flexible(
            flex: 1,
            child: _Button(
              color1: IOColor.pinkGradiant.withOpacity(0.8),
              color2: IOColor.pink.withOpacity(0.8),
              imageColor: Color.fromRGBO(211, 60, 72, 0.4),
              title: 'Элсэлт',
              image: 'assets/icons/ic_graduate.png',
              onPressed: onTapEnrollment,
            ),
          ),
          SizedBox(width: 15),
          Flexible(
            flex: 1,
            child: _Button(
              color1: IOColor.blueGradiant.withOpacity(0.8),
              color2: IOColor.blue.withOpacity(0.8),
              imageColor: Color.fromRGBO(0, 47, 221, 0.4),
              title: 'Шинэ оюутан',
              image: 'assets/icons/ic_diplom.png',
              onPressed: onTapStudent,
            ),
          ),
          SizedBox(width: 15),
          Flexible(
            flex: 1,
            child: _Button(
              color1: IOColor.grittlyGradiant.withOpacity(0.8),
              color2: IOColor.grittly.withOpacity(0.8),
              imageColor: Color.fromRGBO(33, 41, 141, 0.4),
              title: '360',
              image: 'assets/icons/ic_360.png',
              onPressed: onTap360,
            ),
          ),
        ],
      ),
    );
  }
}

class _Button extends StatelessWidget {
  final Color color1;
  final Color color2;
  final Color imageColor;
  final String title;
  final String image;
  final VoidCallback onPressed;

  _Button({
    required this.color1,
    required this.color2,
    required this.imageColor,
    required this.title,
    required this.image,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              offset: Offset.zero,
              blurRadius: 15,
              spreadRadius: 0,
              color: Color.fromRGBO(0, 0, 0, 0.15),
            ),
          ],
          gradient: LinearGradient(
            colors: [
              color1,
              color2,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Container(
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 50,
                height: 50,
                child: Image.asset(
                  image,
                  color: imageColor,
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: IOTextStyle.subtitle1.copyWith(color: IOColor.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
