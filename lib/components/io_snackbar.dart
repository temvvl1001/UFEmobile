import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

enum IOSnackBarType { success, error }

class IOSnackBar extends SnackBar {
  final String text;
  final BuildContext context;
  final IOSnackBarType type;

  IOSnackBar({
    required this.text,
    required this.context,
    required this.type,
  }) : super(
          backgroundColor:
              type == IOSnackBarType.success ? IOColor.green : IOColor.pink,
          content: Text(
            text,
            style: IOTextStyle.title1.copyWith(color: IOColor.white),
          ),
          action: SnackBarAction(
            label: 'Хаах',
            textColor: IOColor.white,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        );

  show() {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(this);
  }
}
