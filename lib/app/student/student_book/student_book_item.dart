import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_book/student_book_model.dart';
import 'package:ufe/components/io_snackbar.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentBookItem extends StatelessWidget {
  final StudentBookModel book;

  StudentBookItem(this.book);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: IOColor.backgroundSecondary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 80,
            child: Image.asset(
              book.image,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  style: IOTextStyle.subtitle1,
                ),
                Text(
                  book.auther,
                  style: IOTextStyle.paragraph1.copyWith(
                    color: IOColor.textMedium,
                  ),
                ),
                Text('${book.price} ₮'),
              ],
            ),
          ),
          if (book.hasBasket)
            Container(
              width: 30,
              height: 30,
              margin: EdgeInsets.only(left: 10),
              decoration: BoxDecoration(
                color: IOColor.largeBtnBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.remove,
                  size: 15,
                  color: IOColor.white,
                ),
                onPressed: () {
                  IOSnackBar(
                    text: 'Сагснаас хаслаа',
                    context: context,
                    type: IOSnackBarType.success,
                  ).show();
                },
              ),
            ),
          if (!book.hasBuy && !book.hasBasket)
            Container(
              width: 30,
              height: 30,
              margin: EdgeInsets.only(left: 10),
              decoration: BoxDecoration(
                color: IOColor.largeBtnBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.shopping_basket_rounded,
                  size: 15,
                  color: IOColor.white,
                ),
                onPressed: () {
                  IOSnackBar(
                    text: 'Сагсанд орлоо',
                    context: context,
                    type: IOSnackBarType.success,
                  ).show();
                },
              ),
            ),
        ],
      ),
    );
  }
}
