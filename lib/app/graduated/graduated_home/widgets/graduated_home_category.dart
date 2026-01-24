import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedHomeCategor extends StatelessWidget {
  final String title;
  final double padding;
  final bool hasLeading;
  final VoidCallback? onPressedSeeAll;

  GraduatedHomeCategor({
    required this.title,
    this.padding = 20,
    this.hasLeading = true,
    this.onPressedSeeAll,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22,
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: IOTextStyle.title1,
          ),
          if (hasLeading)
            GestureDetector(
              onTap: onPressedSeeAll,
              child: Text(
                'Бүгд',
                style: IOTextStyle.title1.copyWith(color: IOColor.orange),
              ),
            ),
        ],
      ),
    );
  }
}
