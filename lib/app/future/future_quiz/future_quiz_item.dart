import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ufe/app/future/future_quiz/quiz_model.dart';

import '../../../components/io_button.dart';
import '../../../theme/io_color.dart';
import '../../../theme/io_text_style.dart';

class FutureQuizItem extends StatefulWidget {
  final QuizQuestionModel item;
  final VoidCallback answered;
  final VoidCallback finished;
  final VoidCallback expired;
  final int index;
  final PageController controller;

  FutureQuizItem({
    required this.item,
    required this.index,
    required this.controller,
    required this.answered,
    required this.finished,
    required this.expired,
  });

  @override
  _FutureQuizItemState createState() => _FutureQuizItemState();
}

class _FutureQuizItemState extends State<FutureQuizItem> {
  bool isValid = false;
  int id = 0;

  var duration = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      checkTimer();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkTimer();
    });
  }

  @override
  void dispose() {
    super.dispose();
    cancelTimer();
  }

  checkTimer() {
    if (widget.controller.page == widget.index) {
      startTimer();
    } else {
      cancelTimer();
    }
  }

  cancelTimer() {
    if (timer != null) {
      timer?.cancel();
    }
  }

  startTimer() {
    final sec = Duration(seconds: 1);
    cancelTimer();
    timer = Timer.periodic(sec, (timer) {
      setState(() {
        if (duration <= 0) {
          timer.cancel();
          duration = 0;
          widget.expired();
        } else {
          duration -= 1;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
            child: Column(
              children: [
                Text(
                  widget.item.title,
                  style: IOTextStyle.title1,
                ),
                SizedBox(height: 20),
                _AnswerButtons(
                  buttons: widget.item.answers,
                  tappedButton: (value) {
                    id = value;
                    setState(() {
                      isValid = true;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: LinearProgressIndicator(
                  backgroundColor: Colors.black12,
                  valueColor: AlwaysStoppedAnimation(Colors.green),
                  value: duration / 60,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: Text('$duration'),
            )
          ],
        ),
        Container(
          padding: EdgeInsets.fromLTRB(
            20,
            0,
            20,
            20 + MediaQuery.of(context).padding.bottom,
          ),
          child: IOButton(
            isEnabled: isValid,
            title: 'Дараах',
            type: IOButtonType.blue,
            onPressed: id == widget.item.rightAnswer
                ? widget.answered
                : widget.finished,
          ),
        )
      ],
    );
  }
}

class _AnswerButtons extends StatefulWidget {
  final List<QuizAnswerModel> buttons;
  final Function(int) tappedButton;
  _AnswerButtons({required this.buttons, required this.tappedButton});
  @override
  State<StatefulWidget> createState() => _AnswerButtonsState();
}

class _AnswerButtonsState extends State<_AnswerButtons> {
  int selectedId = -1;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: widget.buttons
          .map(
            (button) => _AnswerButton(
              model: button,
              isSelected: selectedId == button.id,
              onTapped: (id) {
                setState(() {
                  selectedId = id;
                  widget.tappedButton(id);
                });
              },
            ),
          )
          .toList(),
    );
  }
}

class _AnswerButton extends StatelessWidget {
  final QuizAnswerModel model;
  final bool isSelected;
  final Function(int) onTapped;

  _AnswerButton({
    required this.model,
    required this.isSelected,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        child: Text(
          model.text,
          style: IOTextStyle.paragraph1.copyWith(
            color: isSelected ? IOColor.white : IOColor.textMedium,
          ),
        ),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(15),
          backgroundColor: isSelected ? IOColor.navy : IOColor.white,
          foregroundColor: isSelected ? IOColor.white : IOColor.borderAlpha,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: () {
          onTapped(model.id);
        },
      ),
    );
  }
}
