import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:ufe/app/student/student_home/widgets/student_news.dart';
import 'package:ufe/app/student/student_news/student_news_item/student_news_item_screen.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_bloc.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_model.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';

class StudentsNewsListScreen extends IOScreen {
  static const routeName = 'StudentsNewsListScreen';
  final StudentsNewsListBloc bloc;

  StudentsNewsListScreen({required this.bloc}) : super(bloc: bloc);

  @override
  State createState() => _State();
}

class _State extends IOScreenState<StudentsNewsListScreen> {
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
                    child: StudentNewsItem(
                      model: widget.bloc.list[index],
                      onTapped: goToDetail,
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 10);
            },
            padding: EdgeInsets.fromLTRB(
              20,
              20,
              20,
              MediaQuery.of(context).padding.bottom + 20,
            ),
            itemCount: widget.bloc.list.length),
      ),
    );
  }

  goToDetail(StudentNewsListModel model) {
    Navigator.pushNamed(
      context,
      StudentNewsItemScreen.routeName,
      arguments: model,
    );
  }
}
