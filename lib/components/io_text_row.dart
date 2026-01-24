import 'package:flutter/material.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class IOTextRow extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  IOTextRow({required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return IOInkwell(
      onTapped: onTap,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: IOColor.backgroundSecondary,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: IOTextStyle.paragraph1,
            ),
            Icon(
              Icons.arrow_right_alt_outlined,
              color: IOColor.textMedium,
            )
          ],
        ),
      ),
    );
  }
}
