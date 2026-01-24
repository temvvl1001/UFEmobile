import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_list_model.dart';
import 'package:ufe/app/graduated/graduated_survey/graduated_survey_item/graduated_survey_item_screen.dart';
import 'package:ufe/app/graduated/graduated_survey/graduated_survey_list/graduated_survey_list_bloc.dart';
import 'package:ufe/components/io_inkwell.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class GraduatedSurveyListScreen extends IOScreen {
  static const routeName = 'GraduatedSurveyListScreen';
  final GraduatedSurveyListBloc bloc;

  GraduatedSurveyListScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _GraduatedSurveyListScreenState createState() =>
      _GraduatedSurveyListScreenState();
}

class _GraduatedSurveyListScreenState
    extends IOScreenState<GraduatedSurveyListScreen> {
  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Судалгаа',
      child: AnimationLimiter(
        child: ListView.separated(
            itemBuilder: (context, index) {
              return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 375),
                child: SlideAnimation(
                  verticalOffset: 50.0,
                  child: FadeInAnimation(
                    child: index == 0
                        ? _Description(
                            text: widget.bloc.model.intention,
                          )
                        : _ListItem(
                            model: widget.bloc.list[index - 1],
                            onTapped: () {
                              goToDetail(widget.bloc.list[index - 1]);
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
            itemCount: widget.bloc.list.length + 1),
      ),
    );
  }

  goToDetail(SurveyListModel model) {
    Navigator.pushNamed(
      context,
      GraduatedSurveyItemScreen.routeName,
      arguments: model,
    );
  }
}

class _Description extends StatelessWidget {
  final String text;

  _Description({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: IOColor.pinkLight,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        text,
        style: IOTextStyle.paragraph1.copyWith(color: IOColor.pink),
      ),
    );
  }
}

class _ListItem extends StatelessWidget {
  final SurveyListModel model;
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
        alignment: Alignment.centerLeft,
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
