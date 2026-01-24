import 'package:g_json/g_json.dart';
import 'package:ufe/utils/extendtions/date.dart';

class StudentNewsListModel {
  int id;
  String title;
  String abst;
  String body;
  String departmentName;
  bool isJob;
  String categoryName;
  DateTime insertedDate;
  DateTime jobRegisterDate;

  StudentNewsListModel(JSON json)
      : id = json['id'].integerValue,
        title = json['title'].stringValue,
        abst = json['abstract'].stringValue,
        body = json['body'].stringValue,
        departmentName = json['departmentName'].stringValue,
        isJob = json['isJob'].booleanValue,
        categoryName = json['categoryName'].stringValue,
        insertedDate = json['insertedDate']['date'].stringValue.isNotEmpty
            ? Date.format.parse(json['insertedDate']['date'].stringValue)
            : DateTime.now(),
        jobRegisterDate = json['jobRegisterDate']['date'].stringValue.isNotEmpty
            ? Date.format.parse(json['jobRegisterDate']['date'].stringValue)
            : DateTime.now();
}

class StudentNewsFileModel {
  final String fileName;
  final bool isPic;

  StudentNewsFileModel(JSON json)
      : fileName = json['fileName'].stringValue,
        isPic = json['isPic'].booleanValue;
}
