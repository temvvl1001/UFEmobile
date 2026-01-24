import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ufe/components/io_alert.dart';
import 'package:ufe/config/io_bloc.dart';

abstract class IOScreen extends StatefulWidget {
  final IOBloc bloc;

  IOScreen({required this.bloc});

  @override
  State createState() => IOScreenState();
}

class IOScreenState<T extends IOScreen> extends State<T> {
  late StreamSubscription errorListener;

  @override
  void initState() {
    super.initState();
    errorListener = widget.bloc.showErrorSubjc.listen((value) {
      IOAlert(type: IOAlertType.error, text: value).show(context);
    });
  }

  @override
  void dispose() {
    widget.bloc.dispose();
    errorListener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
