import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_shadow.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentRule extends StatelessWidget {
  final VoidCallback? onTapped;

  StudentRule({this.onTapped});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapped,
      child: Container(
        height: 71,
        child: Stack(
          children: [
            Positioned(
              top: 6,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                height: 65,
                padding: EdgeInsets.fromLTRB(15, 0, 112, 0),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: IOShadow.grey,
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: <Color>[
                      Color.fromRGBO(230, 135, 141, 1),
                      Color.fromRGBO(233, 175, 203, 1),
                      Color.fromRGBO(193, 157, 219, 1),
                      Color.fromRGBO(146, 148, 234, 1),
                      Color.fromRGBO(99, 131, 236, 1),
                    ],
                  ),
                ),
                child: Text(
                  'Дүрэм журам гарын авлага',
                  style: IOTextStyle.headline5.copyWith(color: IOColor.white),
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 15,
              child: Container(
                width: 82,
                height: 71,
                child: Image.asset('assets/images/img_book.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
