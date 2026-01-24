class PDFViewerModel {
  final String title;
  final String url;
  final String? filePath;

  PDFViewerModel({
    required this.title,
    required this.url,
    this.filePath,
  });
}
