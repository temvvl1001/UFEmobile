import 'package:flutter/material.dart';
import 'package:ufe/app/forgot/forgot_bloc.dart';
import 'package:ufe/app/forgot/forgot_screen.dart';
import 'package:ufe/app/future/future_%20score_info/future_info_screen.dart';
import 'package:ufe/app/future/future_home/future_home_bloc.dart';
import 'package:ufe/app/future/future_home/future_home_screen.dart';
import 'package:ufe/app/future/future_home/models/future_image_model.dart';
import 'package:ufe/app/future/future_home/models/future_program_model.dart';
import 'package:ufe/app/future/future_info/future_info_bloc.dart';
import 'package:ufe/app/future/future_info/future_info_screen.dart';
import 'package:ufe/app/future/future_quiz/future_quiz_bloc.dart';
import 'package:ufe/app/future/future_quiz/future_quiz_screen.dart';
import 'package:ufe/app/graduated/garduated_job/graduated_job_item/graduated_job_item_bloc.dart';
import 'package:ufe/app/graduated/garduated_job/graduated_job_item/graduated_job_item_screen.dart';
import 'package:ufe/app/graduated/garduated_job/graduated_job_list/graduated_job_list_bloc.dart';
import 'package:ufe/app/graduated/garduated_job/graduated_job_list/graduated_job_list_screen.dart';
import 'package:ufe/app/graduated/graduated_feedback/graduated_feedback_bloc.dart';
import 'package:ufe/app/graduated/graduated_feedback/graduated_feedback_screen.dart';
import 'package:ufe/app/graduated/graduated_home/graduated_home_bloc.dart';
import 'package:ufe/app/graduated/graduated_home/graduated_home_screen.dart';
import 'package:ufe/app/graduated/graduated_home/models/job_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/news_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_list_model.dart';
import 'package:ufe/app/graduated/graduated_home/models/survey_model.dart';
import 'package:ufe/app/graduated/graduated_info/graduated_info_bloc.dart';
import 'package:ufe/app/graduated/graduated_info/graduated_info_screen.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_item.dart/graduated_news_item_bloc.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_item.dart/graduated_news_item_screen.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_list/graduated_news_list_bloc.dart';
import 'package:ufe/app/graduated/graduated_news/graduated_news_list/graduated_news_list_screen.dart';
import 'package:ufe/app/future/future_program/future_program_list/future_program_list_screen.dart';
import 'package:ufe/app/graduated/graduated_survey/graduated_survey_item/garduated_survey_item_bloc.dart';
import 'package:ufe/app/graduated/graduated_survey/graduated_survey_item/graduated_survey_item_screen.dart';
import 'package:ufe/app/graduated/graduated_survey/graduated_survey_list/graduated_survey_list_bloc.dart';
import 'package:ufe/app/graduated/graduated_survey/graduated_survey_list/graduated_survey_list_screen.dart';
import 'package:ufe/app/login/login_main/login_main_bloc.dart';
import 'package:ufe/app/login/login_main/login_main_screen.dart';
import 'package:ufe/app/login/login_other/login_other_bloc.dart';
import 'package:ufe/app/login/login_other/login_other_screen.dart';
import 'package:ufe/app/login/login_student/login_student_bloc.dart';
import 'package:ufe/app/login/login_student/login_student_screen.dart';
import 'package:ufe/app/pdf_viewer_screen/pdf_viewer_model.dart';
import 'package:ufe/app/pdf_viewer_screen/pdf_viewer_screen.dart';
import 'package:ufe/app/splash/splash_screen.dart';
import 'package:ufe/app/student/student_feedback/student_feedback_detail/student_feedback_detail_bloc.dart';
import 'package:ufe/app/student/student_feedback/student_feedback_detail/student_feedback_detail_screen.dart';
import 'package:ufe/app/student/student_feedback/student_feedback_list/student_feedback_list_bloc.dart';
import 'package:ufe/app/student/student_feedback/student_feedback_list/student_feedback_list_screen.dart';
import 'package:ufe/app/student/student_grade/student_grade_item/student_grade_item_bloc.dart';
import 'package:ufe/app/student/student_grade/student_grade_item/student_grade_item_screen.dart';
import 'package:ufe/app/student/student_grade/student_grade_list/student_grade_list_bloc.dart';
import 'package:ufe/app/student/student_grade/student_grade_list/student_grade_list_model.dart';
import 'package:ufe/app/student/student_grade/student_grade_list/student_grade_list_screen.dart';
import 'package:ufe/app/student/student_library/student_library_screen.dart';
import 'package:ufe/app/student/student_news/student_news_item/student_news_item_bloc.dart';
import 'package:ufe/app/student/student_news/student_news_item/student_news_item_screen.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_bloc.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_model.dart';
import 'package:ufe/app/student/student_news/student_news_list/student_news_list_screen.dart';
import 'package:ufe/app/student/student_notification/student_notification_bloc.dart';
import 'package:ufe/app/student/student_notification/student_notification_screen.dart';
import 'package:ufe/app/student/student_payment/student_payment_bloc.dart';
import 'package:ufe/app/student/student_payment/student_payment_screen.dart';
import 'package:ufe/app/student/student_plan/student_plan_bloc.dart';
import 'package:ufe/app/student/student_plan/student_plan_screen.dart';
import 'package:ufe/app/student/student_rules/student_rules_bloc.dart';
import 'package:ufe/app/student/student_rules/student_rules_screen.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_list/student_schedule_list_bloc.dart';
import 'package:ufe/app/student/student_schedule/student_schedule_list/student_schedule_list_screen.dart';
import 'package:ufe/app/student/student_tabbar/student_tabbar_screen.dart';
import 'package:ufe/app/student/student_teacher/student_teacher_bloc.dart';
import 'package:ufe/app/student/student_teacher/student_teacher_screen.dart';
import 'package:ufe/app/student/student_union/student_union_bloc.dart';
import 'package:ufe/app/student/student_union/student_union_screen.dart';
import 'package:ufe/app/webview_screen/webview_model.dart';
import 'package:ufe/app/webview_screen/webview_screen.dart';
import 'package:ufe/models/token_model.dart';
import 'package:ufe/models/user_model.dart';

import '../app/future/future_quiz/quiz_list_model.dart';

class IORoute {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case SplashScreen.routeName:
        return MaterialPageRoute(
          builder: (context) => SplashScreen(),
        );
      case LoginMainScreen.routeName:
        final _bloc = LoginMainBloc();
        return fade(LoginMainScreen(bloc: _bloc));

      case LoginStudentScreen.routeName:
        final _bloc = LoginStudentBloc();
        return MaterialPageRoute(
          builder: (context) => LoginStudentScreen(bloc: _bloc),
        );
      case LoginOtherScreen.routeName:
        final _type = settings.arguments as TokenType;
        final _bloc = LoginOtherBloc(type: _type);
        return MaterialPageRoute(
          builder: (context) => LoginOtherScreen(bloc: _bloc),
        );
      case ForgotScreen.routeName:
        final _bloc = ForgotBloc();
        return MaterialPageRoute(
          builder: (context) => ForgotScreen(bloc: _bloc),
        );

      case StudentTabbarScreen.routeName:
        return fade(StudentTabbarScreen());

      case FutureProgramListScreen.routeName:
        final _item = settings.arguments as FutureProgramSectionModel;
        return MaterialPageRoute(
          builder: (context) => FutureProgramListScreen(section: _item),
        );

      case GraduatedHomeScreen.routeName:
        final _bloc = GraduatedHomeBloc();
        return fade(GraduatedHomeScreen(bloc: _bloc));

      case GraduatedNewsListScreen.routeName:
        final _item = settings.arguments as List<NewsModel>;
        final _bloc = GraduatedNewsListBloc(listItem: _item);
        return MaterialPageRoute(
          builder: (context) => GraduatedNewsListScreen(bloc: _bloc),
        );

      case GraduatedNewsItemScreen.routeName:
        final _item = settings.arguments as NewsModel;
        final _bloc = GraduatedNewsItemBloc(model: _item);
        return MaterialPageRoute(
          builder: (context) => GraduatedNewsItemScreen(bloc: _bloc),
        );

      case GraduatedJobsListScreen.routeName:
        final _item = settings.arguments as List<JobModel>;
        final _bloc = GraduatedJobsListBloc(listItem: _item);
        return MaterialPageRoute(
          builder: (context) => GraduatedJobsListScreen(bloc: _bloc),
        );

      case GraduatedJobItemScreen.routeName:
        final _item = settings.arguments as JobModel;
        final _bloc = GraduatedJobItemBloc(model: _item);
        return MaterialPageRoute(
          builder: (context) => GraduatedJobItemScreen(bloc: _bloc),
        );

      case GraduatedSurveyListScreen.routeName:
        final _item = settings.arguments as SurveyModel;
        final _bloc = GraduatedSurveyListBloc(model: _item);
        return MaterialPageRoute(
          builder: (context) => GraduatedSurveyListScreen(bloc: _bloc),
        );

      case GraduatedSurveyItemScreen.routeName:
        final _item = settings.arguments as SurveyListModel;
        final _bloc = GraduatedSurveyItemBloc(model: _item);
        return MaterialPageRoute(
          builder: (context) => GraduatedSurveyItemScreen(bloc: _bloc),
        );

      case GraduatedFeedbackScreen.routeName:
        final _bloc = GraduatedFeedbackBloc();
        return MaterialPageRoute(
          builder: (context) => GraduatedFeedbackScreen(bloc: _bloc),
        );

      case StudentLibraryScreen.routeName:
        return MaterialPageRoute(
          builder: (context) => StudentLibraryScreen(),
        );

      case StudentUnionScreen.routeName:
        final _bloc = StudentUnionBloc();
        return MaterialPageRoute(
          builder: (context) => StudentUnionScreen(bloc: _bloc),
        );

      case StudentRulesScreen.routeName:
        final _bloc = StudentRulesBloc();
        return MaterialPageRoute(
          builder: (context) => StudentRulesScreen(bloc: _bloc),
        );

      case StudentsNewsListScreen.routeName:
        final _list = settings.arguments as List<StudentNewsListModel>;
        final _bloc = StudentsNewsListBloc(list: _list);
        return MaterialPageRoute(
          builder: (context) => StudentsNewsListScreen(bloc: _bloc),
        );

      case StudentNewsItemScreen.routeName:
        final _model = settings.arguments as StudentNewsListModel;
        final _bloc = StudentNewsItemBloc(model: _model);
        return MaterialPageRoute(
          builder: (context) => StudentNewsItemScreen(bloc: _bloc),
        );

      case StudentTeacherScreen.routeName:
        final _bloc = StudentTeacherBloc();
        return MaterialPageRoute(
          builder: (context) => StudentTeacherScreen(bloc: _bloc),
        );

      case StudentPaymentScreen.routeName:
        final _bloc = StudentPaymentBloc();
        return MaterialPageRoute(
          builder: (context) => StudentPaymentScreen(bloc: _bloc),
        );

      case StudentGradeListScreen.routeName:
        final _bloc = StudentGradeListBloc();
        return MaterialPageRoute(
          builder: (context) => StudentGradeListScreen(bloc: _bloc),
        );

      case StudentGradeItemScreen.routeName:
        final _item = settings.arguments as StudentGradeListModel;
        final _bloc = StudentGradeIttemBloc(item: _item);
        return MaterialPageRoute(
          builder: (context) => StudentGradeItemScreen(bloc: _bloc),
        );

      case StudentScheduleListScreen.routeName:
        final _bloc = StudentScheduleListBloc();
        return MaterialPageRoute(
          builder: (context) => StudentScheduleListScreen(bloc: _bloc),
        );

      case StudentPlanScreen.routeName:
        final _bloc = StudentPlanBloc();
        return MaterialPageRoute(
          builder: (context) => StudentPlanScreen(bloc: _bloc),
        );

      case StudentNotificationScreen.routeName:
        final _bloc = StudentNotificationBloc();
        return MaterialPageRoute(
          builder: (context) => StudentNotificationScreen(bloc: _bloc),
        );

      case StudentFeedbackListScreen.routeName:
        final _bloc = StudentFeedbackListBloc();
        return MaterialPageRoute(
          builder: (context) => StudentFeedbackListScreen(bloc: _bloc),
        );

      case StudentFeedbackDetailScreen.routeName:
        final _bloc = StudentFeedbackDetailBloc();
        return MaterialPageRoute(
          builder: (context) => StudentFeedbackDetailScreen(bloc: _bloc),
        );

      case GraduatedInfoScreen.routeName:
        final _model = settings.arguments as UserModel;
        final _bloc = GraduatedInfoBloc(user: _model);
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            return GraduatedInfoScreen(bloc: _bloc);
          },
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final tween = Tween(begin: 0.0, end: 1.0);
            final animate = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            );
            return ScaleTransition(
              alignment: Alignment.topRight,
              scale: tween.animate(animate),
              child: child,
            );
          },
        );

      case FutureHomeScreen.routeName:
        final _bloc = FutureHomeBloc();
        return fade(FutureHomeScreen(bloc: _bloc));

      case FutureQuizScreen.routeName:
        final _item = settings.arguments as QuizListModel;
        final _bloc = FutureQuizBloc(item: _item);
        return MaterialPageRoute(
          builder: (context) => FutureQuizScreen(bloc: _bloc),
        );

      case FutureScoreScreen.routeName:
        final _model = settings.arguments as FutureImageModel;
        return MaterialPageRoute(
          builder: (context) => FutureScoreScreen(model: _model),
        );

      case FutureInfoScreen.routeName:
        final _bloc = settings.arguments as FutureInfoBloc;
        return MaterialPageRoute(
          builder: (context) => FutureInfoScreen(bloc: _bloc),
        );

      case WebViewScreen.routeName:
        final _model = settings.arguments as WebViewModel;
        return MaterialPageRoute(
          builder: (context) => WebViewScreen(model: _model),
        );

      case PDFViewerScreen.routeName:
        final _model = settings.arguments as PDFViewerModel;
        return MaterialPageRoute(
          builder: (context) => PDFViewerScreen(model: _model),
        );

      default:
        return null;
    }
  }

  static PageRouteBuilder pageBuilder(Widget screen) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return screen;
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween(begin: Offset(1, 0), end: Offset(0, 0));
        final animate = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );
        return SlideTransition(
          position: tween.animate(animate),
          child: child,
        );
      },
    );
  }

  static PageRouteBuilder fade(Widget screen) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return screen;
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween<double>(begin: 0, end: 1);
        final animate = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );
        return FadeTransition(
          opacity: tween.animate(animate),
          child: child,
        );
      },
    );
  }
}
