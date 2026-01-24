import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:ufe/app/graduated/garduated_job/graduated_job_item/graduated_job_item_bloc.dart';
import 'package:ufe/app/graduated/graduated_home/models/job_model.dart';
import 'package:ufe/components/io_network_image.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedJobItemScreen extends IOScreen {
  static const routeName = 'GraduatedJobItemScreen';
  final GraduatedJobItemBloc bloc;

  GraduatedJobItemScreen({required this.bloc}) : super(bloc: bloc);
  @override
  _State createState() => _State();
}

class _State extends IOScreenState<GraduatedJobItemScreen> {
  JobModel get _item {
    return widget.bloc.model;
  }

  @override
  Widget build(BuildContext context) {
    final _bottomPadding = MediaQuery.of(context).padding.bottom;

    return IOScaffold(
      title: 'Ажлын зар',
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 20, 20, _bottomPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _item.title,
              style: IOTextStyle.headline4,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            Container(
              height: 150,
              child: IONetworkImage(
                url: _item.img,
              ),
            ),
            SizedBox(height: 40),
            HtmlWidget(
              _item.body,
              textStyle: IOTextStyle.paragraph1.copyWith(height: 2),
            ),
          ],
        ),
      ),
    );
  }
}
