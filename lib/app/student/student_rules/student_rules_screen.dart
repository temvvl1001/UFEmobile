import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ufe/app/pdf_viewer_screen/pdf_viewer_model.dart';
import 'package:ufe/app/pdf_viewer_screen/pdf_viewer_screen.dart';
import 'package:ufe/app/student/student_rules/student_rules_bloc.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentRulesScreen extends IOScreen {
  static const routeName = 'StudentRulesScreen';
  final StudentRulesBloc bloc;

  StudentRulesScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _StudentRulesScreenState createState() => _StudentRulesScreenState();
}

class _StudentRulesScreenState extends IOScreenState<StudentRulesScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Дүрэм, журам гарын авлага',
      child: AnimationLimiter(
        child: ListView.separated(
          itemBuilder: (context, index) {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 375),
              child: SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(
                  child: _ListItem(
                    model: widget.bloc.items[index],
                    onTappedFile: goToFile,
                    onTappedPDF: goToPDF,
                  ),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return SizedBox(height: 10);
          },
          padding: EdgeInsets.all(20),
          itemCount: widget.bloc.items.length,
        ),
      ),
    );
  }

  goToFile(StudentRuleModel model) {
    final _model = WebViewModel(
      title: model.title,
      filePath: model.fileName,
    );
    Navigator.pushNamed(context, WebViewScreen.routeName, arguments: _model);
  }

  goToPDF(StudentRuleChildModel model) {
    final _model = PDFViewerModel(title: model.title, url: model.pdfUrl);
    Navigator.pushNamed(context, PDFViewerScreen.routeName, arguments: _model);
  }
}

class _ListItem extends StatefulWidget {
  final StudentRuleModel model;
  final Function(StudentRuleModel) onTappedFile;
  final Function(StudentRuleChildModel) onTappedPDF;

  _ListItem({
    required this.model,
    required this.onTappedFile,
    required this.onTappedPDF,
  });

  @override
  __ListItemState createState() => __ListItemState();
}

class __ListItemState extends State<_ListItem> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: _buildItems(),
    );
  }

  IconData get _icon {
    return widget.model.isExpandable
        ? widget.model.isExpanded
            ? Icons.expand_less_outlined
            : Icons.expand_more_outlined
        : Icons.chevron_right_outlined;
  }

  List<Widget> _buildItems() {
    return [
      IOInkwell(
        height: 70,
        backgroundColor: IOColor.backgroundSecondary,
        borderRadius: 15,
        onTapped: () {
          if (widget.model.isExpandable) {
            setState(() {
              widget.model.isExpanded = !widget.model.isExpanded;
            });
          } else {
            widget.onTappedFile(widget.model);
          }
        },
        child: Container(
          padding: EdgeInsets.all(15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  widget.model.title,
                  style: IOTextStyle.paragraph1,
                  overflow: TextOverflow.fade,
                  maxLines: 10,
                ),
              ),
              SizedBox(width: 5),
              Icon(
                _icon,
                size: 25,
                color: IOColor.orange,
              ),
            ],
          ),
        ),
      ),
      if (widget.model.isExpandable)
        if (widget.model.isExpanded)
          ...widget.model.child!
              .map(
                (item) => IOInkwell(
                  height: 70,
                  margin: 5,
                  backgroundColor: IOColor.white,
                  borderRadius: 15,
                  onTapped: () {
                    widget.onTappedPDF(item);
                  },
                  child: Container(
                    padding: EdgeInsets.all(15),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      item.title,
                      style: IOTextStyle.paragraph2,
                      overflow: TextOverflow.fade,
                      softWrap: true,
                      maxLines: 10,
                    ),
                  ),
                ),
              )
              .toList(),
    ];
  }
}
