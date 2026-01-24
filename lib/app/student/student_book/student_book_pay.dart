import 'package:flutter/material.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentBookPay extends StatefulWidget {
  @override
  _StudentBookPayState createState() => _StudentBookPayState();
}

class _StudentBookPayState extends State<StudentBookPay> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Төлбөр төлөх',
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: IOColor.backgroundSecondary,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Төлбөрийн мэдээлэл',
                    textAlign: TextAlign.center,
                    style: IOTextStyle.title1,
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Бүтээгдэхүүний тоо: 2',
                    style: IOTextStyle.paragraph1,
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Нийт үнэ: 2000 ₮',
                    style: IOTextStyle.paragraph1,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: IOColor.backgroundSecondary,
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/img_bank_khaan.png',
                    width: 50,
                    height: 50,
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Text(
                      'Хаан Банк',
                      style: IOTextStyle.paragraph1,
                    ),
                  ),
                  Icon(
                    Icons.arrow_right_alt,
                    size: 20,
                    color: IOColor.iconInactive,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
