import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ufe/app/forgot/forgot_bloc.dart';
import 'package:ufe/components/io_alert.dart';
import 'package:ufe/components/io_button.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_textfield.dart';
import 'package:ufe/config/io_screen.dart';

class ForgotScreen extends IOScreen {
  static const routeName = "ForgotScreen";

  final ForgotBloc bloc;

  ForgotScreen({required this.bloc}) : super(bloc: bloc);

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends IOScreenState<ForgotScreen> {
  late StreamSubscription successListener;

  @override
  void initState() {
    super.initState();
    successListener = widget.bloc.showSuccessSubjc.listen((value) {
      Navigator.of(context).pop();
      IOAlert(type: IOAlertType.success, text: value).show(context);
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
      title: 'Нууц үг сэргээх',
      child: StreamBuilder<bool>(
          initialData: false,
          stream: widget.bloc.loadingSubjc.stream,
          builder: (context, loadingSnap) {
            return AbsorbPointer(
              absorbing: loadingSnap.requireData,
              child: SafeArea(
                  bottom: true,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: constraints.maxHeight,
                            minHeight: constraints.maxHeight,
                          ),
                          child: Container(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                IOTextField(
                                  placeholder: 'Оюутны код',
                                  prefixIcon: Icons.account_circle_outlined,
                                  type: IOTextFieldType.text,
                                  isValid: true,
                                  onChanged: (text) {
                                    widget.bloc.username = text;
                                  },
                                ),
                                IOButton(
                                  title: 'Солих',
                                  type: IOButtonType.blue,
                                  isLoading: loadingSnap.requireData,
                                  onPressed: widget.bloc.login,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  )),
            );
          }),
    );
  }
}
