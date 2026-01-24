import 'package:flutter/material.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

enum IOButtonType {
  blue,
  white,
}

class IOButton extends StatelessWidget {
  final String title;
  final IOButtonType type;
  final bool isEnabled;
  final bool isLoading;
  final VoidCallback? onPressed;

  IOButton({
    required this.title,
    required this.type,
    this.isEnabled = true,
    this.isLoading = false,
    this.onPressed,
  });

  Color get _foregroundColor {
    switch (type) {
      case IOButtonType.blue:
        return IOColor.white;
      case IOButtonType.white:
        return IOColor.textHigh;
    }
  }

  Color get _backgroundColor {
    switch (type) {
      case IOButtonType.blue:
        return IOColor.largeBtnBackground;
      case IOButtonType.white:
        return IOColor.white;
    }
  }

  Color get _splashColor {
    switch (type) {
      case IOButtonType.blue:
        return IOColor.white;
      case IOButtonType.white:
        return IOColor.backgroundSecondary;
    }
  }

  Widget get _titleWidget {
    return Text(
      title,
      style: IOTextStyle.subtitle1.copyWith(
        color: _foregroundColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _backgroundColor,
          elevation: 2,
          shadowColor: IOColor.borderAlpha,
          foregroundColor: _splashColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: isLoading
            ? IOCircularIndicator(
                valueColor: AlwaysStoppedAnimation(_foregroundColor),
              )
            : _titleWidget,
        onPressed: isEnabled ? onPressed : null,
      ),
    );
  }
}
