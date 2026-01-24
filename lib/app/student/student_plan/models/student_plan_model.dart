import 'package:g_json/g_json.dart';

class StudentPlanMainSectionModel {
  final int id;
  final String coursePlanSectionMainName;
  final List<StudentPlanSectionModel> coursePlanSections;

  StudentPlanMainSectionModel(JSON json)
      : id = json['id'].integerValue,
        coursePlanSectionMainName =
            json['coursePlanSectionMainName'].stringValue,
        coursePlanSections = json['coursePlanSections']
            .listValue
            .map((e) => StudentPlanSectionModel(e))
            .toList();
}

class StudentPlanSectionModel {
  final String coursePlanSectionSubName;
  final List<StudentPlanGroupModel> coursePlanGroups;

  StudentPlanSectionModel(JSON json)
      : coursePlanSectionSubName = json['coursePlanSectionSubName'].stringValue,
        coursePlanGroups = json['coursePlanGroups']
            .listValue
            .map((e) => StudentPlanGroupModel(e))
            .toList();
}

class StudentPlanGroupModel {
  final String coursePlanGroupName;
  final int minimumCredit;
  final int collectedCredits;
  final int choicedCredits;
  final List<StudentLessonModel> coursePlanLessons;

  StudentPlanGroupModel(JSON json)
      : coursePlanGroupName = json['coursePlanGroupName'].stringValue,
        minimumCredit = json['minimumCredit'].integerValue,
        collectedCredits = json['collectedCredits'].integerValue,
        choicedCredits = json['choicedCredits'].integerValue,
        coursePlanLessons = json['coursePlanLessons']
            .listValue
            .map((e) => StudentLessonModel(e))
            .toList();
}

class StudentLessonModel {
  final int lessonId;
  final String lessonCode;
  final String lessonName;
  final int credit;
  final int? point;

  StudentLessonModel(JSON json)
      : lessonId = json['lesson']['lessonId'].integerValue,
        lessonCode = json['lesson']['lessonCode'].stringValue,
        lessonName = json['lesson']['lessonName'].stringValue,
        credit = json['lesson']['credit'].integerValue,
        point = json.exist('calcStudentGradesCompleteds')
            ? json['calcStudentGradesCompleteds']
                .listValue
                .first['eronhiiDun']
                .integerValue
            : null;
}
