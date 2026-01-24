import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import 'package:ufe/app/student/student_union/student_union_bloc.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/components/io_button_gradient.dart';
import 'package:ufe/components/io_scaffold.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/theme/io_color.dart';
import 'package:ufe/theme/io_text_style.dart';

class StudentUnionScreen extends IOScreen {
  static const routeName = 'StudentUnionScreen';
  final StudentUnionBloc bloc;

  StudentUnionScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _StudentUnionScreenState createState() => _StudentUnionScreenState();
}

class _StudentUnionScreenState extends IOScreenState<StudentUnionScreen> {
  StudentUnionBloc get _bloc {
    return widget.bloc;
  }

  goToIntro() {
    final _arg = WebViewModel(
      title: 'Танилцуулга',
      url: 'https://ufe.edu.mn/c/13',
    );
    Navigator.pushNamed(context, WebViewScreen.routeName, arguments: _arg);
  }

  goToClub(StudentUnionModel model) {
    final _arg = WebViewModel(
      title: model.shortName,
      url: model.url,
    );
    Navigator.pushNamed(context, WebViewScreen.routeName, arguments: _arg);
  }

  @override
  Widget build(BuildContext context) {
    return IOScaffold(
      title: 'Оюутны холбоо',
      child: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            IOButtonGradient(
              height: 50,
              margin: EdgeInsets.all(20),
              child: Text(
                'Танилцуулга',
                style: IOTextStyle.paragraph1.copyWith(color: IOColor.white),
              ),
              onPressed: goToIntro,
            ),
            Container(
              margin: EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Text(
                'Оюутны клуб, дугуйлан',
                style: IOTextStyle.title1,
              ),
            ),
            Expanded(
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
                              model: _bloc.listData[index],
                              onPressed: () {
                                goToClub(_bloc.listData[index]);
                              },
                            ),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 15);
                    },
                    padding: EdgeInsets.fromLTRB(20, 10, 20, 20),
                    itemCount: _bloc.listData.length),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ListItem extends StatelessWidget {
  final StudentUnionModel model;
  final VoidCallback onPressed;

  _ListItem({required this.model, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: IOColor.backgroundSecondary,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                model.name,
                overflow: TextOverflow.ellipsis,
                style: IOTextStyle.paragraph1,
              ),
            ),
            Icon(
              Icons.arrow_right_alt_outlined,
              color: IOColor.textMedium,
            )
          ],
        ),
      ),
      onTap: onPressed,
    );
  }
}
