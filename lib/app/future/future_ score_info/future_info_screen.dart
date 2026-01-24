import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:ufe/app/future/future_home/models/future_image_model.dart';
import 'package:ufe/components/io_network_image.dart';

import '../../../components/io_webview.dart';
import '../../../theme/io_color.dart';

class FutureScoreScreen extends StatelessWidget {
  static const routeName = 'FutureScoreScreen';
  final FutureImageModel model;

  FutureScoreScreen({required this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Hero(
            tag: model.backgroundImg,
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: NetworkImage(model.backgroundImg),
                    fit: BoxFit.cover),
              ),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: 100,
                      height: 100,
                      child: CircularProgressIndicator(
                        strokeWidth: 5,
                        backgroundColor: IOColor.background,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          IOColor.pink,
                        ),
                        value: model.progress / 100,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: IOColor.white,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: IONetworkImage(
                          url: model.foregroundImg,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  if (model.locked)
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Icon(
                          SimpleLineIcons.lock,
                          size: 30,
                          color: IOColor.white,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: IOWebView(
              url: model.url,
            ),
          ),
        ],
      ),
    );
  }
}
