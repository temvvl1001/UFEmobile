import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class IOButtonSmall extends StatelessWidget {
  final String title;
  final double? width;
  final VoidCallback? onPressed;

  IOButtonSmall({
    required this.title,
    this.width,
    this.onPressed,
  });

  Widget get _titleWidget {
    return Text(
      title,
      style: IOTextStyle.subtitle1.copyWith(
        color: IOColor.smallBtnTitle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: IOColor.smallBtnBackground,
          shadowColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: _titleWidget,
        onPressed: onPressed,
      ),
    );
  }
}
