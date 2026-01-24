import 'package:flutter/material.dart';
import 'package:ufe/app/graduated/graduated_home/models/news_model.dart';
import 'package:ufe/app/graduated/graduated_home/widgets/graduated_home_category.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_network_image.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_shadow.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedHomeNews extends StatelessWidget {
  final Stream<List<NewsModel>> stream;
  final VoidCallback onPressedSeeAll;
  final ValueChanged<NewsModel> onTapped;

  GraduatedHomeNews({
    required this.stream,
    required this.onTapped,
    required this.onPressedSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 252,
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GraduatedHomeCategor(
            title: 'Мэдээ, мэдээлэл',
            onPressedSeeAll: onPressedSeeAll,
          ),
          SizedBox(height: 10),
          Container(
            height: 180,
            child: StreamBuilder<List<NewsModel>>(
                stream: stream,
                builder: (context, snapshot) {
                  return snapshot.hasData
                      ? snapshot.data!.isNotEmpty
                          ? ListView.separated(
                              itemBuilder: (context, index) {
                                return _ListItem(
                                  item: snapshot.data![index],
                                  onTapped: () {
                                    onTapped(snapshot.data![index]);
                                  },
                                );
                              },
                              separatorBuilder: (context, index) {
                                return SizedBox(width: 10);
                              },
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              itemCount: snapshot.data!.length,
                            )
                          : IONoData()
                      : snapshot.hasError
                          ? IOServiceFail(text: snapshot.error as String)
                          : IOCircularIndicator();
                }),
          ),
        ],
      ),
    );
  }
}

class _ListItem extends StatelessWidget {
  final NewsModel item;
  final VoidCallback onTapped;

  _ListItem({required this.item, required this.onTapped});

  @override
  Widget build(BuildContext context) {
    print(item.image);
    return GestureDetector(
      onTap: onTapped,
      child: Container(
        width: 160,
        height: 180,
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        decoration: BoxDecoration(
          color: IOColor.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: IOShadow.grey,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 120,
              padding: EdgeInsets.only(bottom: 10),
              child: IONetworkImage(
                url: item.image,
              ),
            ),
            Expanded(
              child: Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.title,
                  style: IOTextStyle.caption1,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
