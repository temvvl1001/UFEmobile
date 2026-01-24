import 'package:flutter/material.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_model.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';
import 'package:ufe/utils/extendtions/date.dart';

class StudentNews extends StatelessWidget {
  final Stream<List<StudentNewsListModel>> stream;
  final ValueChanged<StudentNewsListModel> onTappedItem;
  final VoidCallback? onTappedAll;

  StudentNews({
    required this.stream,
    required this.onTappedItem,
    this.onTappedAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Мэдээлэл',
                style: IOTextStyle.title1,
                textAlign: TextAlign.left,
              ),
              IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.arrow_right_alt_rounded,
                  color: IOColor.orange,
                  size: 25,
                ),
                splashRadius: 30,
                splashColor: IOColor.borderAlpha,
                highlightColor: IOColor.borderAlpha,
                onPressed: onTappedAll,
              )
            ],
          ),
          StreamBuilder<List<StudentNewsListModel>>(
            stream: stream,
            builder: (context, snapshot) {
              return snapshot.hasData
                  ? snapshot.requireData.isNotEmpty
                      ? Column(
                          children: _buildItems(snapshot.requireData),
                        )
                      : IONoData()
                  : snapshot.hasError
                      ? IOServiceFail(text: snapshot.error as String)
                      : Center(child: IOCircularIndicator());
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _buildItems(List<StudentNewsListModel> items) {
    int itemLenght = items.length < 3 ? items.length : 3;
    List<Widget> list = [];
    for (int i = 0; i < itemLenght; i++) {
      list.add(SizedBox(height: 10));
      list.add(StudentNewsItem(model: items[i], onTapped: onTappedItem));
    }
    return list;
  }
}

class StudentNewsItem extends StatelessWidget {
  final StudentNewsListModel model;
  final ValueChanged<StudentNewsListModel> onTapped;

  StudentNewsItem({required this.model, required this.onTapped});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTapped(model);
      },
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: IOColor.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              model.title,
              textAlign: TextAlign.left,
              style: IOTextStyle.paragraph1,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.date_range,
                        color: IOColor.blue,
                        size: 15,
                      ),
                      SizedBox(width: 5),
                      Text(
                        Date.getDate('yyyy-MM-dd', model.insertedDate),
                        style: IOTextStyle.caption1
                            .copyWith(color: IOColor.textMedium),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.bookmark_border,
                        color: IOColor.blue,
                        size: 15,
                      ),
                      SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          model.categoryName,
                          overflow: TextOverflow.ellipsis,
                          style: IOTextStyle.caption1
                              .copyWith(color: IOColor.textMedium),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
