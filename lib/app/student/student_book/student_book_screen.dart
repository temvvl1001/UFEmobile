import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_book/student_book_basket.dart';
import 'package:ufe/app/student/student_book/student_book_item.dart';
import 'package:ufe/app/student/student_book/student_book_model.dart';
import 'package:ufe/components/io_list_separated.dart';
import 'package:ufe/components/io_scaffold_tabbar.dart';
import 'package:ufe/theme/io_color.dart';

class StudentBookScreen extends StatefulWidget {
  @override
  _StudentBookScreenState createState() => _StudentBookScreenState();
}

class _StudentBookScreenState extends State<StudentBookScreen> {
  final buy = StudentBookMock.getBuy();
  final all = StudentBookMock.getBook();

  @override
  Widget build(BuildContext context) {
    return IOScaffoldTabbar(
      title: 'Түрээсийн ном',
      titles: ['Түрээслэсэн', 'Түрээслэх'],
      childs: [
        IOlistViewSeparated(
          itemCount: buy.length,
          item: (index) => StudentBookItem(buy[index]),
        ),
        IOlistViewSeparated(
          itemCount: all.length,
          item: (index) => StudentBookItem(all[index]),
        ),
      ],
      actions: [
        IconButton(
          icon: Icon(
            Icons.shopping_basket_outlined,
            color: IOColor.iconActive,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => StudentBookBasket(),
              ),
            );
          },
        )
      ],
    );
  }
}
