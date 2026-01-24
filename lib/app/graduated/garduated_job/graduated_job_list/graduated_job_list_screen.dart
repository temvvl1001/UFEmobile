import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ufe/app/graduated/garduated_job/graduated_job_item/graduated_job_item_screen.dart';
import 'package:ufe/app/graduated/garduated_job/graduated_job_list/graduated_job_list_bloc.dart';
import 'package:ufe/app/graduated/graduated_home/models/job_model.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/components/io_network_image.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedJobsListScreen extends IOScreen {
  static const routeName = 'GraduatedJobsListScreen';
  final GraduatedJobsListBloc bloc;

  GraduatedJobsListScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _GraduatedNewsListScreenState createState() =>
      _GraduatedNewsListScreenState();
}

class _GraduatedNewsListScreenState
    extends IOScreenState<GraduatedJobsListScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Ажлын зар',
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

  goToDetail(JobModel model) {
    Navigator.pushNamed(
      context,
      GraduatedJobItemScreen.routeName,
      arguments: model,
    );
  }
}

class _ListItem extends StatelessWidget {
  final JobModel model;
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
                fit: BoxFit.fill,
                url: model.img,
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
