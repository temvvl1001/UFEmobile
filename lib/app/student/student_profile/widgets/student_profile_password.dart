import 'package:flutter/material.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentProfilePassword extends StatelessWidget {
  final VoidCallback? onTapped;

  StudentProfilePassword({this.onTapped});

  @override
  Widget build(BuildContext context) {
    return IOInkwell(
      onTapped: onTapped,
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(color: IOColor.white, width: 1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.login_outlined,
                color: IOColor.white,
              ),
            ),
            Text(
              'Гарах',
              style: IOTextStyle.title1.copyWith(color: IOColor.white),
            ),
            Icon(
              Icons.arrow_right_alt,
              color: IOColor.white,
            )
          ],
        ),
      ),
    );
  }
}
