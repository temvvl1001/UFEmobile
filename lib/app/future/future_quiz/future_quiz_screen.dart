import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ufe/app/future/future_quiz/future_quiz_bloc.dart';
import 'package:ufe/app/future/future_quiz/future_quiz_item.dart';
import '../../../components/io_circular_indicator.dart';
import '../../../components/io_scaffold.dart';
import '../../../components/io_service_fail.dart';
import '../../../components/io_snackbar.dart';
import '../../../config/io_screen.dart';
import '../../../theme/io_color.dart';
import '../../../theme/io_text_style.dart';

class FutureQuizScreen extends IOScreen {
  static const routeName = '/FutureQuizScreen';
  final FutureQuizBloc bloc;

  FutureQuizScreen({required this.bloc}) : super(bloc: bloc);
  @override
  _FutureQuizScreenState createState() => _FutureQuizScreenState();
}

class _FutureQuizScreenState extends IOScreenState<FutureQuizScreen> {
  final pageController = PageController();
  late StreamSubscription nextListener;
  late StreamSubscription successListener;

  @override
  void initState() {
    super.initState();
    nextListener = widget.bloc.nextSubjc.listen((value) {
      pageController.animateToPage(
        value,
        duration: Duration(milliseconds: 270),
        curve: Curves.easeIn,
      );
    });
    successListener = widget.bloc.showSuccessSubjc.listen((value) {
      Navigator.pop(context, true);
      IOSnackBar(
        context: context,
        type: IOSnackBarType.success,
        text: value,
      ).show();
    });
    widget.bloc.getQuestions();
  }

  @override
  void dispose() {
    nextListener.cancel();
    successListener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      initialData: false,
      stream: widget.bloc.loadingSubjc.stream,
      builder: (context, loadingSnap) {
        return IOScaffold(
          title: widget.bloc.item.name,
          actions: [
            StreamBuilder<int>(
                initialData: 0,
                stream: widget.bloc.nextSubjc.stream,
                builder: (context, snapshot) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    alignment: Alignment.center,
                    child: Text(
                      '${snapshot.requireData + 1}/${widget.bloc.quiz.questions.length}',
                      style:
                          IOTextStyle.paragraph2.copyWith(color: IOColor.blue),
                    ),
                  );
                }),
          ],
          child: loadingSnap.hasError
              ? IOServiceFail(text: loadingSnap.error as String)
              : loadingSnap.requireData
                  ? IOCircularIndicator()
                  : PageView(
                      controller: pageController,
                      scrollDirection: Axis.horizontal,
                      physics: NeverScrollableScrollPhysics(),
                      children: _buildList(),
                    ),
        );
      },
    );
  }

  _buildList() {
    List<Widget> _list = [];
    final _questions = widget.bloc.quiz.questions;
    for (int indx = 0; indx < _questions.length; indx++) {
      _list.add(
        FutureQuizItem(
          item: _questions[indx],
          index: indx,
          controller: pageController,
          answered: () {
            widget.bloc.next(indx);
          },
          finished: () {
            widget.bloc.finish(indx);
          },
          expired: () {
            widget.bloc.finish(indx);
          },
        ),
      );
    }
    return _list;
  }
}
