import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ufe/app/graduated/graduated_home/models/job_model.dart';
import 'package:ufe/app/graduated/graduated_home/widgets/graduated_home_category.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_network_image.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_shadow.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedHomeJob extends StatelessWidget {
  final Stream<List<JobModel>> stream;
  final Function(JobModel) onItappedItem;
  final VoidCallback onPressedSeeAll;

  GraduatedHomeJob({
    required this.stream,
    required this.onItappedItem,
    required this.onPressedSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 192,
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GraduatedHomeCategor(
            title: 'Ажлын зар',
            onPressedSeeAll: onPressedSeeAll,
          ),
          SizedBox(height: 10),
          Container(
            height: 120,
            child: StreamBuilder<List<JobModel>>(
                stream: stream,
                builder: (context, snapshot) {
                  return snapshot.hasData
                      ? snapshot.data!.isNotEmpty
                          ? ListView.separated(
                              itemBuilder: (context, index) {
                                return _ListItem(
                                  item: snapshot.data![index],
                                  onTapped: () {
                                    onItappedItem(snapshot.data![index]);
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
                          ? IOServiceFail()
                          : IOCircularIndicator();
                }),
          ),
        ],
      ),
    );
  }
}

class _ListItem extends StatelessWidget {
  final JobModel item;
  final VoidCallback onTapped;

  _ListItem({required this.item, required this.onTapped});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapped,
      child: Container(
        width: 120,
        height: 120,
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
              height: 63,
              child: IONetworkImage(url: item.img),
            ),
            SizedBox(height: 10),
            Flexible(
                child: Text(
              item.title,
              style: IOTextStyle.caption1,
              overflow: TextOverflow.ellipsis,
            )),
          ],
        ),
      ),
    );
  }
}
