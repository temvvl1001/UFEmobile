import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:ufe/components/io_circular_indicator.dart';

class IOWebView extends StatefulWidget {
  final String url;
  final String filePath;
  final String data;

  IOWebView({
    this.url = '',
    this.filePath = '',
    this.data = '',
  });

  @override
  _IOWebViewState createState() => _IOWebViewState();
}

class _IOWebViewState extends State<IOWebView>
    with AutomaticKeepAliveClientMixin<IOWebView> {
  bool _loading = true;

  double progress = 0;
  late InAppWebViewController webViewController;
  InAppWebViewGroupOptions options = InAppWebViewGroupOptions(
      crossPlatform: InAppWebViewOptions(
        useShouldOverrideUrlLoading: true,
        mediaPlaybackRequiresUserGesture: false,
      ),
      android: AndroidInAppWebViewOptions(
        useHybridComposition: true,
      ),
      ios: IOSInAppWebViewOptions(
        allowsInlineMediaPlayback: true,
      ));

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Stack(children: [
      InAppWebView(
        initialOptions: options,
        onWebViewCreated: (controller) {
          webViewController = controller;
          if (widget.filePath.isNotEmpty) {
            controller.loadFile(assetFilePath: widget.filePath);
          } else if (widget.url.isNotEmpty) {
            controller.loadUrl(
              urlRequest: URLRequest(url: WebUri(widget.url)),
            );
          } else if (widget.data.isNotEmpty) {
            controller.loadData(data: widget.data);
          }
        },
        onLoadStart: (controller, url) {
          setState(() {
            _loading = true;
          });
        },
        androidOnPermissionRequest: (controller, origin, resources) async {
          return PermissionRequestResponse(
              resources: resources,
              action: PermissionRequestResponseAction.GRANT);
        },
        shouldOverrideUrlLoading: (controller, navigationAction) async {
          return NavigationActionPolicy.ALLOW;
        },
        onLoadStop: (controller, url) async {
          setState(() {
            _loading = false;
          });
        },
        onLoadError: (controller, url, code, message) {
          setState(() {
            _loading = false;
          });
        },
        onConsoleMessage: (controller, consoleMessage) {
          print(consoleMessage);
        },
      ),
      _loading ? Center(child: IOCircularIndicator()) : Container(),
    ]);
  }
}
