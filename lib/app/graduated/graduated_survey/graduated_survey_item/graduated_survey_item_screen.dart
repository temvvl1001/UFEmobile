import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_question_model.dart';
import 'package:ufe/app/graduated/graduated_survey/graduated_survey_item/garduated_survey_item_bloc.dart';
import 'package:ufe/components/io_alert.dart';
import 'package:ufe/components/io_button.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_textfield.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedSurveyItemScreen extends IOScreen {
  static const routeName = 'GraduatedSurveyItemScreen';

  final GraduatedSurveyItemBloc bloc;

  GraduatedSurveyItemScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _State createState() => _State();
}

class _State extends IOScreenState<GraduatedSurveyItemScreen> {
  final pageController = PageController();

  late StreamSubscription succesListener;

  int currentIndex = 1;

  List<SurveyQuestionModel> get _questions {
    return widget.bloc.questions;
  }

  @override
  void initState() {
    super.initState();
    succesListener = widget.bloc.successSubj.listen((value) {
      Navigator.pop(context);
      IOAlert(text: value, type: IOAlertType.success).show(context);
    });
    widget.bloc.getDetail();
  }

  @override
  void dispose() {
    succesListener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: widget.bloc.model.name,
      child: StreamBuilder<bool>(
        initialData: false,
        stream: widget.bloc.loadingSubjc.stream,
        builder: (context, loadingSnap) {
          return loadingSnap.requireData
              ? Center(child: IOCircularIndicator())
              : PageView(
                  controller: pageController,
                  scrollDirection: Axis.horizontal,
                  physics: NeverScrollableScrollPhysics(),
                  children: _buildChild(),
                );
        },
      ),
    );
  }

  _buildChild() {
    List<_PageItemView> items = [];
    for (int index = 0; index < _questions.length; index++) {
      items.add(
        _PageItemView(
          model: _questions[index],
          nextWithButton: (id) {
            widget.bloc.addButtonAnswer(_questions[index].id, id);
            _buttonAction(index);
          },
          nextWithField: (text) {
            widget.bloc.addTextAnswer(_questions[index].id, text);
            _buttonAction(index);
          },
        ),
      );
    }
    return items;
  }

  _buttonAction(int index) {
    index == _questions.length - 1
        ? widget.bloc.sendSurvey()
        : pageController.animateToPage(
            index + 1,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeIn,
          );
  }
}

class _PageItemView extends StatefulWidget {
  final SurveyQuestionModel model;
  final ValueChanged<String> nextWithField;
  final ValueChanged<int> nextWithButton;

  _PageItemView({
    required this.model,
    required this.nextWithField,
    required this.nextWithButton,
  });

  @override
  __PageItemViewState createState() => __PageItemViewState();
}

class __PageItemViewState extends State<_PageItemView> {
  bool isValid = false;

  String text = '';

  int id = 0;

  @override
  Widget build(BuildContext context) {
    print(widget.model.type);
    return SafeArea(
      child: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      widget.model.name,
                      style: IOTextStyle.headline3,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 40),
                    widget.model.type == 'text'
                        ? IOTextField(
                            placeholder: 'Хариулах',
                            type: IOTextFieldType.text,
                            isValid: true,
                            onChanged: (value) {
                              text = value;
                              setState(() {
                                isValid = text.isNotEmpty;
                              });
                            },
                          )
                        : _AnswerButtons(
                            buttons: widget.model.answers,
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
            SizedBox(height: 20),
            IOButton(
              title: 'ҮРГЭЛЖЛҮҮЛЭХ',
              isEnabled: isValid,
              type: IOButtonType.blue,
              onPressed: () {
                FocusScope.of(context).unfocus();
                widget.model.type == 'text'
                    ? widget.nextWithField(text)
                    : widget.nextWithButton(id);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AnswerButtons extends StatefulWidget {
  final List<SurveyAnswerModel> buttons;
  final Function(int) tappedButton;
  _AnswerButtons({
    required this.buttons,
    required this.tappedButton,
  });
  @override
  State<StatefulWidget> createState() => _AnswerButtonsState();
}

class _AnswerButtonsState extends State<_AnswerButtons> {
  int selectedId = 0;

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
  final SurveyAnswerModel model;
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
      height: 70,
      padding: EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        child: Text(
          model.name,
          style: IOTextStyle.paragraph1.copyWith(
            color: isSelected ? IOColor.white : IOColor.textMedium,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? IOColor.pink : IOColor.white,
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
