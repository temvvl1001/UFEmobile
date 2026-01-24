import 'package:g_json/g_json.dart';

class UserModel {
  String firstName = '';
  String lastName = '';
  String imgUrl = '';
  String email = '';
  String phonenumber = '';
  String regNo = '';
  String gender = '';
  String occupation = '';
  String endDate = '';
  int point = 0;
  String birthdate = '';
  String organizationName = '';
  String butNo = '';
  bool isTogsogch = false;

  UserModel.fromJson(JSON json)
      : firstName = json['firtsname'].stringValue,
        lastName = json['lastname'].stringValue,
        imgUrl = json['imgUrl'].stringValue,
        email = json['email'].stringValue,
        phonenumber = json['phonenumber'].stringValue,
        regNo = json['regNo'].stringValue,
        gender = json['gender'].stringValue,
        occupation = json['occupation'].stringValue,
        endDate = json['endDate'].stringValue,
        point = json['point'].integerValue,
        birthdate = json['birthdate'].stringValue,
        organizationName = json['organizationName'].stringValue,
        butNo = json['but'].stringValue,
        isTogsogch = json['isTogsogch'].booleanValue;

  Map<String, dynamic> toJson() => {
        'firtsname': firstName,
        'lastname': lastName,
        'imgUrl': imgUrl,
        'email': email,
        'phonenumber': phonenumber,
        'regNo': regNo,
        'gender': gender,
        'occupation': occupation,
        'endDate': endDate,
        'point': point,
        'birthdate': birthdate,
        'organizationName': organizationName,
        'but': butNo,
        'isTogsogch': isTogsogch,
      };
}
