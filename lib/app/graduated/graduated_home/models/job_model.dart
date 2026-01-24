import 'package:g_json/g_json.dart';

class JobModel {
  final String title;
  final int id;
  final String img;
  final String body;

  JobModel.fromJson(JSON json)
      : id = json["id"].integerValue,
        img = json["img"].stringValue,
        title = json["title"].stringValue,
        body = json["body"].stringValue;
}
