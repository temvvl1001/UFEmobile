import 'package:g_json/g_json.dart';

class IOResponse {
  int? statusCode;
  String code;
  bool success;
  String status;
  String? raw;
  String message;
  JSON data;
  JSON json;

  IOResponse({
    this.statusCode,
    this.code = '0',
    this.success = false,
    this.status = '0',
    this.raw,
    this.message = 'Алдаа',
    JSON? data,
    JSON? json,
  })  : data = data ?? JSON.nil,
        json = json ?? JSON.nil;

  bool get isSuccess {
    if (code.isNotEmpty) {
      return code.substring(0, 1) == '0';
    }
    return status.isEmpty;
  }

  void fromJSON(JSON json) {
    code = json['code'].stringValue;
    status = json['status'].stringValue;
    message = json['msg'].stringValue;
    data = json['data'];
    this.json = json;
  }

  void withError(String text) {
    code = "999";
    message = text;
    data = JSON.nil;
    json = JSON.nil;
  }
}
