import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ufe/app/graduated/graduated_feedback/graduated_feedback_bloc.dart';
import 'package:ufe/components/io_button.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_snackbar.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_font.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedFeedbackScreen extends IOScreen {
  static const routeName = 'GraduatedFeedbackScreen';
  final GraduatedFeedbackBloc bloc;

  GraduatedFeedbackScreen({required this.bloc}) : super(bloc: bloc);
  @override
  _State createState() => _State();
}

class _State extends IOScreenState<GraduatedFeedbackScreen> {
  late StreamSubscription successListener;

  @override
  void initState() {
    super.initState();

    successListener = widget.bloc.showSuccessSubjc.listen((text) {
      IOSnackBar(
        context: context,
        type: IOSnackBarType.success,
        text: text,
      ).show();

      Navigator.pop(context);
    });
  }

  @override
  void dispose() {
    successListener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Санал хүсэлт',
      child: SafeArea(
        child: StreamBuilder<bool>(
            initialData: false,
            stream: widget.bloc.loadingSubjc.stream,
            builder: (context, loadingSnap) {
              return AbsorbPointer(
                absorbing: loadingSnap.requireData,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Гарчиг',
                            style: IOTextStyle.title1,
                          ),
                          SizedBox(height: 10),
                          Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: IOColor.backgroundSecondary,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: TextField(
                              maxLines: 1,
                              keyboardType: TextInputType.text,
                              style: IOTextStyle.headline5.copyWith(
                                fontFamily: IOFont.regular,
                              ),
                              decoration: InputDecoration(
                                border: InputBorder.none,
                              ),
                              onChanged: (text) {
                                widget.bloc.titleSubj.add(text);
                              },
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Санал хүсэлт',
                            style: IOTextStyle.title1,
                          ),
                          SizedBox(height: 10),
                          Container(
                            height: 150,
                            decoration: BoxDecoration(
                              color: IOColor.backgroundSecondary,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 15),
                            child: TextField(
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                              style: IOTextStyle.headline5.copyWith(
                                fontFamily: IOFont.regular,
                              ),
                              decoration: InputDecoration(
                                border: InputBorder.none,
                              ),
                              onChanged: (text) {
                                widget.bloc.bodySubj.add(text);
                              },
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 40),
                      StreamBuilder<bool>(
                          initialData: false,
                          stream: widget.bloc.validation,
                          builder: (context, snapshot) {
                            return IOButton(
                              title: 'ИЛГЭЭХ',
                              type: IOButtonType.blue,
                              isEnabled: snapshot.requireData,
                              isLoading: loadingSnap.requireData,
                              onPressed: () {
                                FocusScope.of(context).unfocus();
                                widget.bloc.sendFeedback();
                              },
                            );
                          })
                    ],
                  ),
                ),
              );
            }),
      ),
    );
  }
}
