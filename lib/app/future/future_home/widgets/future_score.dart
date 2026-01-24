import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:ufe/app/future/future_%20score_info/future_info_screen.dart';
import 'package:ufe/app/future/future_home/models/future_image_model.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_no_data.dart';
import 'package:ufe/components/io_service_fail.dart';

import '../../../../components/io_network_image.dart';
import '../../../../theme/io_color.dart';
import '../../../../theme/io_shadow.dart';
import '../../../../theme/io_text_style.dart';

class FutureScore extends StatelessWidget {
  final Stream<Map<List<FutureImageModel>, int>> stream;

  FutureScore(this.stream);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Map<List<FutureImageModel>, int>>(
        stream: stream,
        builder: (context, snapshot) {
          return snapshot.hasData
              ? snapshot.data!.isNotEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            SizedBox(width: 20),
                            Text(
                              'Нийт оноо:',
                              style: IOTextStyle.title1,
                            ),
                            SizedBox(width: 10),
                            Text(
                              '${snapshot.data!.values.first}',
                              style: IOTextStyle.title1
                                  .copyWith(color: IOColor.orange),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        AspectRatio(
                          aspectRatio: 2,
                          child: CarouselSlider(
                            items: snapshot.data!.keys.first
                                .map(
                                  (e) => Hero(
                                    tag: e.backgroundImg,
                                    child: Container(
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: IOShadow.grey,
                                        image: DecorationImage(
                                          image: NetworkImage(e.backgroundImg),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child: GestureDetector(
                                        onTap: () {
                                          gotoInfo(context, e);
                                        },
                                        child: Stack(
                                          children: [
                                            SizedBox(
                                              width: 100,
                                              height: 100,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 5,
                                                backgroundColor:
                                                    IOColor.background,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(
                                                  IOColor.pink,
                                                ),
                                                value: e.progress / 100,
                                              ),
                                            ),
                                            Container(
                                              width: 100,
                                              height: 100,
                                              decoration: BoxDecoration(
                                                color: IOColor.white,
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                              ),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                                child: IONetworkImage(
                                                  url: e.foregroundImg,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            if (e.locked)
                                              Container(
                                                width: 100,
                                                height: 100,
                                                decoration: BoxDecoration(
                                                  color: Colors.black
                                                      .withOpacity(0.2),
                                                  borderRadius:
                                                      BorderRadius.circular(50),
                                                ),
                                                child: Icon(
                                                  SimpleLineIcons.lock,
                                                  size: 30,
                                                  color: IOColor.white,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                            options: CarouselOptions(
                              enableInfiniteScroll: false,
                              viewportFraction: 0.7,
                              // aspectRatio: 5,
                              enlargeCenterPage: true,
                            ),
                          ),
                        ),
                      ],
                    )
                  : IONoData()
              : snapshot.hasError
                  ? IOServiceFail(text: snapshot.error.toString())
                  : IOCircularIndicator();
        });
  }

  gotoInfo(BuildContext context, FutureImageModel model) {
    Navigator.pushNamed(
      context,
      FutureScoreScreen.routeName,
      arguments: model,
    );
  }
}
