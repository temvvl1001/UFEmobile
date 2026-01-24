import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class IOScaffold extends StatelessWidget {
  final String? title;
  final Widget? titleWidget;
  final Widget child;
  final List<Widget>? actions;
  final bool resizeBottomInset;
  final bool centerTitle;
  final double borderRadius;
  final Widget? floatButton;
  final FloatingActionButtonLocation? floatLocation;
  final Widget? bottomBar;

  IOScaffold({
    this.title,
    this.titleWidget,
    required this.child,
    this.actions,
    this.resizeBottomInset = true,
    this.centerTitle = true,
    this.borderRadius = 30,
    this.floatButton,
    this.floatLocation,
    this.bottomBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: IOColor.background,
      resizeToAvoidBottomInset: resizeBottomInset,
      appBar: AppBar(
        backgroundColor: IOColor.white,
        shadowColor: IOColor.borderAlpha,
        centerTitle: centerTitle,
        title: titleWidget ??
            Text(
              title ?? '',
              style: IOTextStyle.title1,
            ),
        actions: actions,
        iconTheme: IconThemeData(
          color: IOColor.iconActive,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(borderRadius),
            bottomRight: Radius.circular(borderRadius),
          ),
        ),
      ),
      body: child,
      floatingActionButton: floatButton,
      floatingActionButtonLocation: floatLocation,
      bottomNavigationBar: bottomBar,
    );
  }
}
