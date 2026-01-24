import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class LoginOtherSocialButton extends StatelessWidget {
  final String title;
  final String icon;
  final Color color;
  final VoidCallback onPressed;

  LoginOtherSocialButton({
    required this.title,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Row(
          children: [
            Image.asset(icon),
            SizedBox(width: 20),
            Text(
              title,
              style: IOTextStyle.subtitle1.copyWith(
                color: IOColor.white,
              ),
            )
          ],
        ),
        onPressed: onPressed,
      ),
    );
  }
}
