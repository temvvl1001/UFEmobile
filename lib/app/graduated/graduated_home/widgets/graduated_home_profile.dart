import 'package:flutter/material.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/models/user_model.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedHomeProfile extends StatelessWidget {
  final Stream<UserModel> stream;

  GraduatedHomeProfile({required this.stream});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 10),
      child: StreamBuilder<UserModel>(
        stream: stream,
        builder: (context, snapshot) {
          return snapshot.hasData
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: IOColor.largeBtnBackground,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        snapshot.data!.firstName.isNotEmpty
                            ? snapshot.data!.firstName.substring(0, 1)
                            : '',
                        style: IOTextStyle.headline5.copyWith(
                          color: IOColor.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 15,
                          child: Text(
                            'Сайн уу',
                            style: IOTextStyle.title3,
                          ),
                        ),
                        Container(
                          height: 15,
                          child: Text(
                            snapshot.data!.firstName,
                            style: IOTextStyle.title3,
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              : Center(child: IOCircularIndicator());
        },
      ),
    );
  }
}
