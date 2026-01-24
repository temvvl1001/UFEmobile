import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_font.dart';
import 'package:ufe/theme/io_text_style.dart';

enum IOAlertType { success, error, warning }

class IOAlert extends StatelessWidget {
  final IOAlertType type;
  final String text;

  IOAlert({
    required this.type,
    required this.text,
  });

  String get _title {
    switch (type) {
      case IOAlertType.success:
        return 'Амжилттай';

      case IOAlertType.error:
        return 'Амжилтгүй';

      default:
        return '';
    }
  }

  Color get _color {
    switch (type) {
      case IOAlertType.success:
        return IOColor.systemGreen;

      case IOAlertType.error:
        return IOColor.systemPink;

      default:
        return IOColor.systemPink;
    }
  }

  IconData get _icon {
    switch (type) {
      case IOAlertType.success:
        return Icons.done;

      case IOAlertType.error:
        return Icons.close_sharp;

      default:
        return Icons.close_sharp;
    }
  }

  double _textSize(String text, TextStyle style, BuildContext context) {
    final TextPainter textPainter = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: TextDirection.ltr)
      ..layout(
          minWidth: MediaQuery.of(context).size.width - 150,
          maxWidth: MediaQuery.of(context).size.width - 150);
    return textPainter.size.height;
  }

  show(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, 20 + MediaQuery.of(context).padding.bottom),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        decoration: BoxDecoration(
          color: IOColor.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_color.withOpacity(0.7), _color],
                ),
              ),
              child: Icon(
                _icon,
                color: IOColor.white,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 25,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          _title,
                          style: IOTextStyle.headline4.copyWith(color: _color),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          splashColor: IOColor.borderAlpha,
                          icon: Icon(
                            Icons.close_outlined,
                            color: IOColor.iconActive,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    text,
                    maxLines: 5,
                    style: IOTextStyle.title1.copyWith(
                      color: IOColor.textMedium,
                      fontFamily: IOFont.regular,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
