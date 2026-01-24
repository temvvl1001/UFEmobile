import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:ufe/app/graduated/graduated_home/models/news_model.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_item.dart/graduated_news_item_bloc.dart';
import 'package:ufe/components/io_network_image.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_text_style.dart';
import '../../../pdf_viewer_screen/pdf_viewer_model.dart';
import '../../../pdf_viewer_screen/pdf_viewer_screen.dart';
import '../../../webview_screen/webview_model.dart';
import '../../../webview_screen/webview_screen.dart';

class GraduatedNewsItemScreen extends IOScreen {
  static const routeName = 'GraduatedNewsItemScreen';
  final GraduatedNewsItemBloc bloc;

  GraduatedNewsItemScreen({required this.bloc}) : super(bloc: bloc);
  @override
  _State createState() => _State();
}

class _State extends IOScreenState<GraduatedNewsItemScreen> {
  NewsModel get _item {
    return widget.bloc.model;
  }

  @override
  Widget build(BuildContext context) {
    final _bottomPadding = MediaQuery.of(context).padding.bottom;
    print(_item.body);
    return IOScaffold(
      title: 'Мэдээ, мэдээлэл',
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
                url: _item.image,
              ),
            ),
            SizedBox(height: 40),
            HtmlWidget(
              _item.body,
              textStyle: IOTextStyle.paragraph1.copyWith(height: 2),
              customStylesBuilder: (element) {
                debugPrint(element.localName);
                if (element.localName == 'p') {
                  return {'background-color': 'transparent'};
                }
                return null;
              },
              onTapUrl: (url) {
                if (url.endsWith('pdf')) {
                  final arg = PDFViewerModel(url: url, title: 'Линк');
                  Navigator.pushNamed(
                    context,
                    PDFViewerScreen.routeName,
                    arguments: arg,
                  );
                } else {
                  final arg = WebViewModel(url: url, title: 'Линк');
                  Navigator.pushNamed(
                    context,
                    WebViewScreen.routeName,
                    arguments: arg,
                  );
                }
                return true;
              },
            ),
          ],
        ),
      ),
    );
  }
}
