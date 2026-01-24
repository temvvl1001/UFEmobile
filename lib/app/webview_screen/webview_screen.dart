import 'package:flutter/material.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/components/io_webview.dart';

class WebViewScreen extends StatefulWidget {
  static const routeName = 'WebViewScreen';
  final WebViewModel model;

  WebViewScreen({required this.model});

  @override
  _WebViewScreenState createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: widget.model.title,
      borderRadius: 0,
      child: IOWebView(
        url: widget.model.url,
        filePath: widget.model.filePath,
      ),
    );
  }
}
