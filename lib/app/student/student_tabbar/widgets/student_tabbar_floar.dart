import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';

class StudentTabbarFloat extends StatelessWidget {
  final VoidCallback? onTapped;

  StudentTabbarFloat({this.onTapped});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              clipBehavior: Clip.antiAlias,
              borderRadius: BorderRadius.circular(35),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: IOColor.largeBtnBackground.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(35),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: IOColor.largeBtnBackground,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(
                Icons.qr_code_outlined,
                color: IOColor.white,
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 50,
              height: 50,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(25),
                  onTap: onTapped,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
