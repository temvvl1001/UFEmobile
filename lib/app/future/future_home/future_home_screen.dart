import 'package:flutter/material.dart';
import 'package:ufe/app/future/future_home/future_home_bloc.dart';
import 'package:ufe/app/future/future_home/models/future_program_model.dart';
import 'package:ufe/app/future/future_home/widgets/future_home_programs.dart';
import 'package:ufe/app/future/future_home/widgets/future_score.dart';
import 'package:ufe/app/future/future_home/widgets/future_home_buttons.dart';
import 'package:ufe/app/future/future_home/widgets/future_home_quiz.dart';
import 'package:ufe/app/future/future_info/future_info_bloc.dart';
import 'package:ufe/app/future/future_info/future_info_screen.dart';
import 'package:ufe/app/future/future_program/future_program_list/future_program_list_screen.dart';
import 'package:ufe/app/future/future_quiz/future_quiz_screen.dart';
import 'package:ufe/app/graduated/graduated_feedback/graduated_feedback_screen.dart';
import 'package:ufe/app/graduated/graduated_home/models/news_model.dart';
import 'package:ufe/app/graduated/graduated_home/widgets/graduated_home_news.dart';
import 'package:ufe/app/graduated/graduated_home/widgets/graduated_home_profile.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_item.dart/graduated_news_item_screen.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_list/graduated_news_list_screen.dart';
import 'package:ufe/app/login/login_main/login_main_screen.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/components/io_button_expanded.dart';
import 'package:ufe/config/io_screen.dart';
import 'package:ufe/constants/constans.dart';
import 'package:ufe/models/user_dao.dart';
import 'package:ufe/theme/io_color.dart';
import '../future_quiz/quiz_list_model.dart';

class FutureHomeScreen extends IOScreen {
  static const routeName = 'FutureHomeScreen';

  final FutureHomeBloc bloc;

  FutureHomeScreen({required this.bloc}) : super(bloc: bloc);

  @override
  _State createState() => _State();
}

class _State extends State<FutureHomeScreen>
    with SingleTickerProviderStateMixin, RouteAware {
  GlobalKey _fabKey = GlobalKey();
  final _duration = Duration(milliseconds: 500);

  Widget _buildSettingsBtn({key}) => ElevatedButton(
        key: key,
        onPressed: _onSettingsTap,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(16),
          shape: CircleBorder(),
          shadowColor: Colors.transparent,
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        child: Icon(
          Icons.settings_outlined,
          color: IOColor.iconActive,
          size: 25,
        ),
      );

  _onSettingsTap() async {
    final fabRenderBox =
        _fabKey.currentContext?.findRenderObject() as RenderBox?;
    if (fabRenderBox == null) return;
    final fabSize = fabRenderBox.size;
    final fabOffset = fabRenderBox.localToGlobal(Offset.zero);

    final _user = await UserDao().getFirst();

    Navigator.of(context)
        .push(
      PageRouteBuilder(
        transitionDuration: _duration,
        pageBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) {
          return FutureInfoScreen(
            bloc: FutureInfoBloc(user: _user),
          );
        },
        transitionsBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
          Widget child,
        ) {
          return _buildTransition(child, animation, fabSize, fabOffset);
        },
      ),
    )
        .then((value) {
      if (value) widget.bloc.getUserInfo(false);
    });
  }

  Widget _buildTransition(
    Widget page,
    Animation<double> animation,
    Size fabSize,
    Offset fabOffset,
  ) {
    if (animation.value == 1) return page;
    final easeInAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeIn,
    );
    final borderTween = BorderRadiusTween(
      begin: BorderRadius.circular(fabSize.width / 2),
      end: BorderRadius.circular(0.0),
    );
    final sizeTween = SizeTween(
      begin: fabSize,
      end: MediaQuery.of(context).size,
    );
    final offsetTween = Tween<Offset>(
      begin: fabOffset,
      end: Offset.zero,
    );

    // final easeAnimation = CurvedAnimation(
    //   parent: animation,
    //   curve: Curves.easeOut,
    // );

    final radius = borderTween.evaluate(easeInAnimation);
    final offset = offsetTween.evaluate(easeInAnimation);
    final size = sizeTween.evaluate(easeInAnimation);

    // final transitionFab = Opacity(
    //   opacity: 1 - easeAnimation.value,
    //   child: _buildSettingsBtn(),
    // );

    Widget positionedClippedChild(Widget child) => Positioned(
        width: size?.width,
        height: size?.height,
        left: offset.dx,
        top: offset.dy,
        child: ClipRRect(
          borderRadius: radius ?? BorderRadius.zero,
          child: child,
        ));

    return Stack(
      children: [
        positionedClippedChild(page),
        // positionedClippedChild(transitionFab),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    widget.bloc.getUserInfo(true);
    widget.bloc.getNews();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: IOColor.background,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                snap: true,
                floating: true,
                automaticallyImplyLeading: false,
                expandedHeight: 130,
                elevation: 4,
                shadowColor: IOColor.borderAlpha,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                leading: null,
                actions: [],
                // bottom: PreferredSize(
                //   child: GraduatedHomeProfile(),
                //   preferredSize: Size.fromHeight(70.0),
                // ),
                flexibleSpace: FlexibleSpaceBar(
                  title: GraduatedHomeProfile(
                    stream: widget.bloc.userSubj.stream,
                  ),
                  centerTitle: true,
                  background: Ink(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      color: IOColor.white,
                      // gradient: LinearGradient(
                      //   colors: [
                      //     Color.fromRGBO(0, 144, 240, 1),
                      //     Color.fromRGBO(0, 129, 214, 1),
                      //   ],
                      //   begin: Alignment.topRight,
                      //   end: Alignment.bottomLeft,
                      // ),
                    ),
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                    switch (index) {
                      case 0:
                        return FutureHomeButton(
                          onTapEnrollment: toEnrollment,
                          onTapStudent: toFutureStudent,
                          onTap360: to360,
                        );
                      case 1:
                        return FutureHomePrograms(
                          onTap: toProgramList,
                        );
                      case 2:
                        return FutureScore(
                          widget.bloc.imageSubj,
                        );
                      case 3:
                        return FutureHomeQuiz(
                          stream: widget.bloc.quizSubj.stream,
                          onTapped: toQuiz,
                        );
                      case 4:
                        return GraduatedHomeNews(
                          stream: widget.bloc.newsSubj.stream,
                          onTapped: toNewsDetail,
                          onPressedSeeAll: toNewsList,
                        );

                      default:
                        return Container();
                    }
                  },
                  childCount: 5,
                ),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              left: 0,
            ),
            child: _buildSettingsBtn(key: _fabKey),
          ),
        ),
        IOButtonExpanded(
          initialOpen: false,
          distance: 100,
          children: [
            ActionButton(
              icon: Icons.my_library_books_outlined,
              color: Colors.green,
              onPressed: toRepository,
            ),
            ActionButton(
              icon: Icons.feedback_outlined,
              color: Colors.orange,
              onPressed: toFeedBack,
            ),
            ActionButton(
              icon: Icons.help_outline,
              color: Colors.pink,
              onPressed: toCondition,
            ),
            ActionButton(
              icon: Icons.power_settings_new_outlined,
              color: Colors.red,
              onPressed: toLogout,
            ),
          ],
        ),
      ],
    );
  }

  toProgramList(FutureProgramSectionModel secion) {
    Navigator.pushNamed(
      context,
      FutureProgramListScreen.routeName,
      arguments: secion,
    );
  }

  toRepository() {
    final _model = WebViewModel(
      title: 'Бүтээлийн сан',
      url: 'http://repository.ufe.edu.mn/',
    );
    Navigator.pushNamed(
      context,
      WebViewScreen.routeName,
      arguments: _model,
    );
  }

  toFeedBack() {
    Navigator.pushNamed(
      context,
      GraduatedFeedbackScreen.routeName,
    );
  }

  toCondition() {
    final _model = WebViewModel(
      title: 'Нууцлалын бодлого',
      url: domain + '/uploads/ufe.html',
    );
    Navigator.pushNamed(
      context,
      WebViewScreen.routeName,
      arguments: _model,
    );
  }

  toLogout() {
    widget.bloc.deleteData();
    Navigator.pushNamedAndRemoveUntil(
      context,
      LoginMainScreen.routeName,
      (route) => false,
    );
  }

  toEnrollment() {
    Navigator.pushNamed(
      context,
      WebViewScreen.routeName,
      arguments: widget.bloc.enrollment,
    );
  }

  toFutureStudent() {
    Navigator.pushNamed(
      context,
      WebViewScreen.routeName,
      arguments: widget.bloc.student,
    );
  }

  to360() {
    Navigator.pushNamed(
      context,
      WebViewScreen.routeName,
      arguments: widget.bloc.streetview,
    );
  }

  toQuiz(QuizListModel model) {
    Navigator.pushNamed(
      context,
      FutureQuizScreen.routeName,
      arguments: model,
    ).then((value) {
      if (value != null) widget.bloc.getUserInfo(true);
    });
  }

  toNewsList() {
    Navigator.pushNamed(
      context,
      GraduatedNewsListScreen.routeName,
      arguments: widget.bloc.newsItem,
    );
  }

  toNewsDetail(NewsModel model) {
    Navigator.pushNamed(
      context,
      GraduatedNewsItemScreen.routeName,
      arguments: model,
    );
  }
}
