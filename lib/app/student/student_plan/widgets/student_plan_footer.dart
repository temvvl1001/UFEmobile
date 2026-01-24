import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentPlanFooter extends StatelessWidget {
  final String title;
  final double totalCredit;
  final double gpa;

  StudentPlanFooter({
    required this.title,
    required this.totalCredit,
    required this.gpa,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: IOColor.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: IOTextStyle.title2,
              ),
              SizedBox(height: 8),
              RichText(
                textAlign: TextAlign.right,
                text: TextSpan(
                  text: 'Нийт судалсан кредит: ',
                  style: IOTextStyle.paragraph2,
                  children: [
                    TextSpan(
                      text: totalCredit.toString(),
                      style: IOTextStyle.subtitle1,
                    ),
                  ],
                ),
              ),
              RichText(
                textAlign: TextAlign.right,
                text: TextSpan(
                  text: 'ҮГД: ',
                  style: IOTextStyle.paragraph2,
                  children: [
                    TextSpan(
                      text: gpa.toString(),
                      style: IOTextStyle.subtitle1,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
