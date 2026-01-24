import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:ufe/app/pdf_viewer_screen/pdf_viewer_model.dart';
import 'package:ufe/components/io_scaffold.dart';

class PDFViewerScreen extends StatefulWidget {
  static const routeName = 'PDFViewerScreen';
  final PDFViewerModel model;

  PDFViewerScreen({required this.model});

  @override
  _WebViewScreenState createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<PDFViewerScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: widget.model.title,
      borderRadius: 0,
      child: SfPdfViewer.network(widget.model.url),
    );
  }
}
