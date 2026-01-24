import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:ufe/app/student/student_news/student_news_item/student_news_item_bloc.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/components/io_circular_indicator.dart';
import 'package:ufe/components/io_network_image.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_service_fail.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';
import 'package:ufe/utils/extendtions/date.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../pdf_viewer_screen/pdf_viewer_model.dart';
import '../../../pdf_viewer_screen/pdf_viewer_screen.dart';

class StudentNewsItemScreen extends IOScreen {
  static const routeName = 'StudentNewsItemScreen';
  final StudentNewsItemBloc bloc;

  StudentNewsItemScreen({required this.bloc}) : super(bloc: bloc);
  @override
  _State createState() => _State();
}

class _State extends IOScreenState<StudentNewsItemScreen> {
  @override
  void initState() {
    super.initState();
    widget.bloc.getNewsDetail();
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Мэдээ мэдээлэл',
      child: StreamBuilder<bool>(
        stream: widget.bloc.loadingSubjc,
        builder: (context, snapshot) {
          return snapshot.hasData
              ? SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    20,
                    20,
                    20 + MediaQuery.of(context).padding.bottom,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        widget.bloc.main.title,
                        style: IOTextStyle.headline5,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 40),
                      HtmlWidget(
                        widget.bloc.main.body,
                        textStyle: IOTextStyle.paragraph1,
                      ),
                      SizedBox(height: 20),
                      ..._buildItems(),
                      SizedBox(height: 20),
                      Text(
                        Date.getDate(
                            'yyyy-MM-dd', widget.bloc.main.insertedDate),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 10),
                      Text(
                        widget.bloc.main.departmentName,
                        textAlign: TextAlign.right,
                      )
                    ],
                  ),
                )
              : snapshot.hasError
                  ? IOServiceFail()
                  : Center(
                      child: IOCircularIndicator(),
                    );
        },
      ),
    );
  }

  List<Widget> _buildItems() {
    List<Widget> list = [];
    for (final item in widget.bloc.fileList) {
      list.add(SizedBox(height: 20));
      item.isPic
          ? list.add(IONetworkImage(
              url: item.fileName,
            ))
          : list.add(
              InkWell(
                splashColor: IOColor.borderAlpha,
                highlightColor: IOColor.borderAlpha,
                child: Text(
                  item.fileName,
                  style: IOTextStyle.caption1.copyWith(color: IOColor.orange),
                ),
                onTap: () {
                  if (item.fileName.endsWith('pdf')) {
                    final arg =
                        PDFViewerModel(url: item.fileName, title: 'Линк');
                    Navigator.pushNamed(
                      context,
                      PDFViewerScreen.routeName,
                      arguments: arg,
                    );
                  } else {
                    final arg = WebViewModel(url: item.fileName, title: 'Линк');
                    Navigator.pushNamed(
                      context,
                      WebViewScreen.routeName,
                      arguments: arg,
                    );
                  }
                },
              ),
            );
    }
    return list;
  }
}
