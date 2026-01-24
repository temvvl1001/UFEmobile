import 'package:g_json/g_json.dart';

class StudentModel {
  int id = 0;
  String firstName;
  String lastName;
  String username;
  String image;
  String email;
  int userType;
  String? program;

  StudentModel.fromJson(JSON json)
      : firstName = json['firstName'].stringValue,
        lastName = json['lastName'].stringValue,
        username = json['username'].stringValue,
        email = json['email'].stringValue,
        image = json['image'].stringValue,
        userType = json['userType'].integerValue,
        id = json['id'].integerValue,
        program = json['program'].string;

  Map<String, dynamic> toJson() => {
        'firstName': firstName,
        'lastName': lastName,
        'username': username,
        'image': image,
        'email': email,
        'userType': userType,
        'id': id,
        'program': program
      };
}
