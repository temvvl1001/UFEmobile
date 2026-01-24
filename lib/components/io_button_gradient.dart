import 'package:flutter/material.dart';

class IOButtonGradient extends StatelessWidget {
  final double height;
  final EdgeInsetsGeometry margin;
  final Widget child;
  final VoidCallback? onPressed;

  IOButtonGradient({
    required this.child,
    required this.height,
    this.margin = EdgeInsets.zero,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      margin: margin,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              height: height,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: <Color>[
                    Color.fromRGBO(230, 135, 141, 1),
                    Color.fromRGBO(233, 175, 203, 1),
                    Color.fromRGBO(193, 157, 219, 1),
                    Color.fromRGBO(146, 148, 234, 1),
                    Color.fromRGBO(99, 131, 236, 1),
                  ],
                ),
              ),
              child: child,
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: onPressed,
            ),
          )
        ],
      ),
    );
  }
}
