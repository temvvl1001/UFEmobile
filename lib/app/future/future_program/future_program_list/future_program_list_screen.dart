import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ufe/app/future/future_home/models/future_program_model.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class FutureProgramListScreen extends StatelessWidget {
  static const routeName = 'FutureProgramListScreen';
  final FutureProgramSectionModel section;

  FutureProgramListScreen({
    super.key,
    required this.section,
  });

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: section.name,
      child: AnimationLimiter(
        child: ListView.separated(
          itemBuilder: (context, index) {
            final item = section.items[index];
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 375),
              child: SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(
                  child: _ListItem(
                    model: item,
                    onTapped: () {
                      final _model = WebViewModel(
                        title: item.name,
                        url: item.url,
                      );
                      Navigator.pushNamed(
                        context,
                        WebViewScreen.routeName,
                        arguments: _model,
                      );
                    },
                  ),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return SizedBox(height: 10);
          },
          padding: EdgeInsets.all(20),
          itemCount: section.items.length,
        ),
      ),
    );
  }
}

class _ListItem extends StatelessWidget {
  final FutureProgramItemModel model;
  final VoidCallback onTapped;

  _ListItem({required this.model, required this.onTapped});
  @override
  Widget build(BuildContext context) {
    return IOInkwell(
      backgroundColor: IOColor.backgroundSecondary,
      borderRadius: 15,
      onTapped: onTapped,
      child: Container(
        padding: EdgeInsets.all(15),
        child: Text(
          model.name,
          style: IOTextStyle.paragraph1,
          overflow: TextOverflow.ellipsis,
          maxLines: 3,
        ),
      ),
    );
  }
}
