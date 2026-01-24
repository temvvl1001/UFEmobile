import 'dart:convert';
import 'dart:typed_data';
import 'package:g_json/g_json.dart';

class StudentTeacherModel {
  final int id;
  final String teacherCode;
  final String departmentName;
  final String roomNumber;
  final String fullNameL;
  final String lastName;
  final String email;
  final String position;
  final String pic;
  final String picUnemlekh;

  Uint8List? get decodedPic {
    return Uri.parse(pic).data?.contentAsBytes();
  }

  Uint8List get decodedPicUnamlekh {
    return base64Decode(picUnemlekh);
  }

  StudentTeacherModel(JSON json)
      : id = json['id'].integerValue,
        teacherCode = json['teacherCode'].stringValue,
        departmentName = json['departmentName'].stringValue,
        roomNumber = json['roomNumber'].stringValue,
        fullNameL = json['fullNameL'].stringValue,
        lastName = json['lastName'].stringValue,
        email = json['email'].stringValue,
        position = json['position'].stringValue,
        pic = json['pic'].stringValue,
        picUnemlekh = json['picUnemlekh'].stringValue;
}
