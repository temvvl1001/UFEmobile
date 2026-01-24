import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';

class IOInkwell extends StatelessWidget {
  final double? height;
  final Color backgroundColor;
  final Color splashColor;
  final double borderRadius;
  final Widget child;
  final double margin;
  final VoidCallback? onTapped;

  IOInkwell({
    this.height,
    this.backgroundColor = IOColor.backgroundSecondary,
    this.splashColor = IOColor.borderAlpha,
    this.borderRadius = 15,
    required this.child,
    this.margin = 0,
    this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: EdgeInsets.symmetric(vertical: margin),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Stack(
        children: [
          child,
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                highlightColor: splashColor,
                splashColor: splashColor,
                borderRadius: BorderRadius.circular(borderRadius),
                onTap: onTapped,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
