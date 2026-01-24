import 'package:flutter/material.dart';

class IOServiceFail extends StatelessWidget {
  final String? text;
  final double size;

  IOServiceFail({this.text, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        'assets/images/img_service_fail.png',
        width: size,
        height: size,
      ),
    );
  }
}
