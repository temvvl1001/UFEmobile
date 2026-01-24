import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class IOScaffoldTabbar extends StatelessWidget {
  final String title;
  final List<Widget> childs;
  final List<String> titles;
  final List<Widget>? actions;
  final bool resizeBottomInset;
  final bool centerTitle;
  final bool scrollable;
  final double borderRadius;
  final Widget? floatButton;
  final FloatingActionButtonLocation? floatLocation;

  IOScaffoldTabbar({
    required this.title,
    required this.childs,
    required this.titles,
    this.actions,
    this.resizeBottomInset = true,
    this.centerTitle = true,
    this.scrollable = false,
    this.borderRadius = 30,
    this.floatButton,
    this.floatLocation,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: childs.length,
      child: Scaffold(
        backgroundColor: IOColor.background,
        resizeToAvoidBottomInset: resizeBottomInset,
        appBar: AppBar(
          backgroundColor: IOColor.white,
          shadowColor: IOColor.borderAlpha,
          centerTitle: centerTitle,
          title: Text(
            title,
            style: IOTextStyle.title1,
          ),
          actions: actions,
          iconTheme: IconThemeData(
            color: IOColor.iconInactive,
          ),
          bottom: TabBar(
            isScrollable: scrollable,
            // indicatorPadding: EdgeInsets.symmetric(horizontal: 40),
            indicatorSize: TabBarIndicatorSize.label,
            indicatorColor: IOColor.blue,
            labelColor: IOColor.textHigh,
            labelStyle: IOTextStyle.paragraph1,
            unselectedLabelColor: IOColor.textMedium,
            unselectedLabelStyle: IOTextStyle.paragraph1,
            overlayColor: MaterialStateProperty.all(Colors.transparent),
            tabs: titles
                .map(
                  (text) => Tab(
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
                .toList(),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(borderRadius),
              bottomRight: Radius.circular(borderRadius),
            ),
          ),
        ),
        body: TabBarView(
            physics: NeverScrollableScrollPhysics(), children: childs),
        floatingActionButton: floatButton,
        floatingActionButtonLocation: floatLocation,
      ),
    );
  }
}
