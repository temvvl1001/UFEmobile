import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentFeedback extends StatelessWidget {
  final VoidCallback onTappedRule;
  final VoidCallback onTappedFeedback;

  StudentFeedback({
    required this.onTappedRule,
    required this.onTappedFeedback,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Санал гомдол',
            style: IOTextStyle.title1,
            textAlign: TextAlign.left,
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: IOColor.backgroundSecondary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Та санал гомдлын хорооны журамтай танилцах  бол',
                        style: IOTextStyle.subtitle1.copyWith(
                          color: IOColor.textGrey,
                        ),
                      ),
                      TextSpan(
                        text: ' ЭНД ',
                        style: IOTextStyle.subtitle1.copyWith(
                          color: IOColor.orange,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            onTappedRule();
                          },
                      ),
                      TextSpan(
                        text: 'дарна уу',
                        style: IOTextStyle.subtitle1.copyWith(
                          color: IOColor.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Та санал гомдол гаргах бол',
                        style: IOTextStyle.subtitle1.copyWith(
                          color: IOColor.textGrey,
                        ),
                      ),
                      TextSpan(
                        text: ' ЭНД ',
                        style: IOTextStyle.subtitle1.copyWith(
                          color: IOColor.orange,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            onTappedFeedback();
                          },
                      ),
                      TextSpan(
                        text: 'дарна уу',
                        style: IOTextStyle.subtitle1.copyWith(
                          color: IOColor.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
