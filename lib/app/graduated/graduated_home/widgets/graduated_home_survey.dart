import 'package:flutter/material.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_list_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_model.dart';
import 'package:ufe/app/graduated/graduated_home/widgets/graduated_home_category.dart';
import 'package:ufe/components/io_button_small.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_font.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedHomeSurvye extends StatelessWidget {
  final Stream<SurveyModel> stream;
  final ValueChanged<SurveyListModel> onPressedItem;
  final VoidCallback onPressedSeeAll;

  GraduatedHomeSurvye({
    required this.stream,
    required this.onPressedItem,
    required this.onPressedSeeAll,
  });

  List<Widget> buildlist(SurveyModel survey) {
    int itemLenght = survey.list.length < 3 ? survey.list.length : 3;
    List<Widget> _list = [];
    for (var i = 0; i < itemLenght; i++) {
      _list.add(SizedBox(height: 10));
      _list.add(
        _ListItem(
          number: '${i + 1}',
          title: survey.list[i].name,
          onPressed: () {
            onPressedItem(survey.list[i]);
          },
        ),
      );
    }
    return _list;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GraduatedHomeCategor(
            title: 'Судалгаа',
            padding: 0,
            onPressedSeeAll: onPressedSeeAll,
          ),
          StreamBuilder<SurveyModel>(
              stream: stream,
              builder: (context, snapshot) {
                return snapshot.hasData
                    ? snapshot.data!.list.isNotEmpty
                        ? Column(
                            children: buildlist(snapshot.data!),
                          )
                        : IONoData()
                    : snapshot.hasError
                        ? IOServiceFail()
                        : IOCircularIndicator();
              })
        ],
      ),
    );
  }
}

class _ListItem extends StatelessWidget {
  final String number;
  final String title;
  final VoidCallback onPressed;

  _ListItem({
    required this.number,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: IOColor.green,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              number,
              style: IOTextStyle.subtitle1.copyWith(
                color: IOColor.white,
                fontFamily: IOFont.bold,
              ),
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: IOTextStyle.paragraph1,
            ),
          ),
          SizedBox(width: 15),
          IOButtonSmall(
            title: 'бөглөх',
            width: 70,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }
}
