import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:ufe/app/future/future_quiz/quiz_list_model.dart';
import 'package:ufe/app/graduated/graduated_home/widgets/graduated_home_category.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/components/io_network_image.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_shadow.dart';
import 'package:ufe/theme/io_text_style.dart';

class FutureHomeQuiz extends StatelessWidget {
  final Stream<Map<List<QuizListModel>, int>> stream;
  final ValueChanged<QuizListModel> onTapped;

  FutureHomeQuiz({
    required this.stream,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GraduatedHomeCategor(
            title: 'Асуулт хариултын уралдаан',
            hasLeading: false,
          ),
          SizedBox(height: 10),
          Container(
            height: 210,
            child: StreamBuilder<Map<List<QuizListModel>, int>>(
                stream: stream,
                builder: (context, snapshot) {
                  return snapshot.hasData
                      ? snapshot.data!.isNotEmpty
                          ? ListView.separated(
                              itemBuilder: (context, index) {
                                return _ListItem(
                                  item: snapshot.data!.keys.first[index],
                                  point: snapshot.data!.values.first,
                                  onTapped: () {
                                    onTapped(snapshot.data!.keys.first[index]);
                                  },
                                );
                              },
                              separatorBuilder: (context, index) {
                                return SizedBox(width: 10);
                              },
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              itemCount: snapshot.data!.keys.first.length,
                            )
                          : IONoData()
                      : snapshot.hasError
                          ? IOServiceFail(text: snapshot.error.toString())
                          : IOCircularIndicator();
                }),
          ),
        ],
      ),
    );
  }
}

class _ListItem extends StatelessWidget {
  final QuizListModel item;
  final VoidCallback onTapped;
  final int point;

  _ListItem({
    required this.item,
    required this.point,
    required this.onTapped,
  });

  String get _state {
    switch (item.step) {
      case "1":
        return 'II шат';
      case "2":
        return 'III шат';
      case "3":
        return 'IV шат';
      case "4":
        return 'V шат';
      default:
        return '';
    }
  }

  bool get _isLocked {
    switch (item.step) {
      case '1':
        return false;
      case '2':
        return point < 25;
      case '3':
        return point < 55;
      case '4':
        return point < 80;
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IOInkwell(
          onTapped: onTapped,
          child: Container(
            width: 180,
            height: 210,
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
                  height: 20,
                  alignment: Alignment.center,
                  child: Text(
                    item.description,
                    style:
                        IOTextStyle.subtitle1.copyWith(color: IOColor.orange),
                  ),
                ),
                SizedBox(height: 5),
                Container(
                  height: 120,
                  padding: EdgeInsets.only(bottom: 10),
                  child: IONetworkImage(
                    url: item.img,
                  ),
                ),
                Expanded(
                  child: Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      item.name,
                      style: IOTextStyle.caption1,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (item.locked)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                SimpleLineIcons.lock,
                size: 40,
                color: IOColor.white,
              ),
            ),
          )
      ],
    );
  }
}
