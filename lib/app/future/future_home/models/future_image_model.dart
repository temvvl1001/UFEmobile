import 'package:g_json/g_json.dart';

class FutureImageModel {
  final String backgroundImg;
  final String foregroundImg;
  final double progress;
  final bool locked;
  final String url;

  FutureImageModel(JSON json)
      : backgroundImg = json['backgroundImg'].stringValue,
        foregroundImg = json['foregroundImg'].stringValue,
        progress = json['progress'].ddoubleValue,
        locked = json['locked'].booleanValue,
        url = json['url'].stringValue;
}
