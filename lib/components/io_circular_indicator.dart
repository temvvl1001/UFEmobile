import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';

class IOCircularIndicator extends StatelessWidget {
  final Animation<Color> valueColor;
  final Color backgroundColor;
  final double strokeWidth;

  IOCircularIndicator({
    this.valueColor = const AlwaysStoppedAnimation(IOColor.blue),
    this.backgroundColor = Colors.transparent,
    this.strokeWidth = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        valueColor: valueColor,
        backgroundColor: backgroundColor,
        strokeWidth: strokeWidth,
      ),
    );
  }
}
