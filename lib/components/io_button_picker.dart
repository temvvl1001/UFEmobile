import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_font.dart';
import 'package:ufe/theme/io_text_style.dart';

class IOButtonPicker extends StatelessWidget {
  final String? icon;
  final String title;
  final String value;
  final bool floating;
  final VoidCallback onPressed;

  IOButtonPicker({
    this.icon,
    required this.title,
    required this.value,
    this.floating = true,
    required this.onPressed,
  });

  Widget get _prefixIcon {
    return Container(
      width: 35.0,
      padding: EdgeInsets.fromLTRB(0, 15, 15, 15),
      child: Image.asset(
        icon!,
        fit: BoxFit.contain,
        color: IOColor.textHigh,
      ),
    );
  }

  Widget get _suffixIcon {
    return Container(
      width: 35.0,
      padding: EdgeInsets.fromLTRB(15, 15, 0, 15),
      child: Image.asset(
        'assets/icons/ic_arrow_down.png',
        fit: BoxFit.contain,
      ),
    );
  }

  Widget get _body {
    return Expanded(
      child: value.isEmpty
          ? Text(
              title,
              style: IOTextStyle.headline5.copyWith(
                  fontFamily: IOFont.regular, color: IOColor.textMedium),
            )
          : floating
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: IOTextStyle.paragraph2.copyWith(
                        color: IOColor.textMedium,
                      ),
                    ),
                    Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      style: IOTextStyle.paragraph1,
                    ),
                  ],
                )
              : Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: IOTextStyle.paragraph1,
                ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 54,
        padding: EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          color: IOColor.backgroundSecondary,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            if (icon != null) _prefixIcon,
            _body,
            _suffixIcon,
          ],
        ),
      ),
    );
  }
}
