import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class IOlistViewSeparated extends StatelessWidget {
  final int itemCount;
  final double separatorHeight;
  final Widget Function(int) item;
  final EdgeInsetsGeometry padding;

  IOlistViewSeparated({
    required this.item,
    this.separatorHeight = 10,
    required this.itemCount,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: ListView.separated(
        itemBuilder: (context, index) {
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 375),
            child: SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: item(index),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: separatorHeight);
        },
        padding: padding,
        itemCount: itemCount,
      ),
    );
  }
}
