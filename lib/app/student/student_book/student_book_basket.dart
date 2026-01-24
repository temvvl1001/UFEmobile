import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_book/student_book_item.dart';
import 'package:ufe/app/student/student_book/student_book_model.dart';
import 'package:ufe/app/student/student_book/student_book_pay.dart';
import 'package:ufe/components/io_button.dart';
import 'package:ufe/components/io_list_separated.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentBookBasket extends StatefulWidget {
  @override
  _StudentBookBasketState createState() => _StudentBookBasketState();
}

class _StudentBookBasketState extends State<StudentBookBasket> {
  final basket = StudentBookMock.getBasket();
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Сагс',
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: IOlistViewSeparated(
                item: (index) => StudentBookItem(basket[index]),
                itemCount: basket.length,
                padding: EdgeInsets.symmetric(vertical: 20),
              ),
            ),
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Үйлчилгээний нөхцөл зөвшөөрөх',
                    style: IOTextStyle.caption1.copyWith(
                      color: IOColor.orange,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  Checkbox(
                    activeColor: IOColor.blue,
                    value: false,
                    onChanged: (enabled) {},
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                bottom: 20 + MediaQuery.of(context).padding.bottom,
              ),
              child: IOButton(
                title: 'Түрээслэх',
                type: IOButtonType.blue,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StudentBookPay(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
