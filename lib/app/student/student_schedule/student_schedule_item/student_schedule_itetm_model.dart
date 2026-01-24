import 'package:g_json/g_json.dart';

class StudentScheduleItemModel {
  final String id;
  final int dayId;
  final String lessonGroupCode;
  final String startTime;
  final String finishTime;
  final String lessonCode;
  final String lessonName;
  final String fullNameL;
  final String buildingNameAbb;
  final String roomNumber;

  StudentScheduleItemModel(JSON json)
      : id = json['id'].stringValue,
        dayId = json['dayId'].integerValue,
        lessonGroupCode = json['lessonGroupCode'].stringValue,
        startTime = json['startTime'].stringValue,
        finishTime = json['finishTime'].stringValue,
        lessonCode = json['lessonCode'].stringValue,
        lessonName = json['lessonName'].stringValue,
        fullNameL = json['fullNameL'].stringValue,
        buildingNameAbb = json['buildingNameAbb'].stringValue,
        roomNumber = json['roomNumber'].stringValue;
}
