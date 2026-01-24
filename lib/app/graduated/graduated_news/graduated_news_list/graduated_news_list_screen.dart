import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ufe/app/graduated/graduated_home/models/news_model.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_item.dart/graduated_news_item_screen.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_list/graduated_news_list_bloc.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/components/io_network_image.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedNewsListScreen extends IOScreen {
  static const routeName = 'GraduatedNewsListScreen';
  final GraduatedNewsListBloc bloc;

  GraduatedNewsListScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _GraduatedNewsListScreenState createState() =>
      _GraduatedNewsListScreenState();
}

class _GraduatedNewsListScreenState
    extends IOScreenState<GraduatedNewsListScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Мэдээ, мэдээлэл',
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
                      model: widget.bloc.listItem[index],
                      onTapped: () {
                        goToDetail(widget.bloc.listItem[index]);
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
            itemCount: widget.bloc.listItem.length),
      ),
    );
  }

  goToDetail(NewsModel model) {
    Navigator.pushNamed(
      context,
      GraduatedNewsItemScreen.routeName,
      arguments: model,
    );
  }
}

class _ListItem extends StatelessWidget {
  final NewsModel model;
  final VoidCallback onTapped;

  _ListItem({required this.model, required this.onTapped});
  @override
  Widget build(BuildContext context) {
    return IOInkwell(
      height: 90,
      backgroundColor: IOColor.backgroundSecondary,
      borderRadius: 15,
      onTapped: onTapped,
      child: Container(
        padding: EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              child: IONetworkImage(
                fit: BoxFit.contain,
                url: model.image,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                model.title,
                style: IOTextStyle.paragraph1,
                overflow: TextOverflow.ellipsis,
                maxLines: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
