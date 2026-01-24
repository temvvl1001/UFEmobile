import 'package:flutter/material.dart';

class IONoData extends StatelessWidget {
  final double size;

  IONoData({this.size = 100});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        'assets/images/img_no_data.png',
        width: size,
        height: size,
      ),
    );
  }
}
