import 'package:g_json/g_json.dart';
import 'package:ufe/utils/extendtions/date.dart';

class StudentEventModel {
  String id;
  String title;
  DateTime date;

  StudentEventModel(JSON json)
      : id = json['id'].stringValue,
        title = json['title'].stringValue,
        date = Date.toDate(json['date'].stringValue);

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'date': Date.getDate('yyyy-MM-dd hh:mm:ss', date),
      };
}
