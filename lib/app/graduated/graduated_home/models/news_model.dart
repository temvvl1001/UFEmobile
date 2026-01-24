import 'package:g_json/g_json.dart';

class NewsModel {
  final int id;
  final String title;
  final String body;
  final String image;

  NewsModel.fromJson(JSON json)
      : id = json['id'].integerValue,
        title = json['title'].stringValue,
        body = json['body'].stringValue,
        image = json['img'].stringValue;
}
