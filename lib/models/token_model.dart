import 'package:g_json/g_json.dart';

enum TokenType {
  student,
  graduated,
  newStudent,
  none,
}

class TokenModel {
  String token = '';
  String socialId = '';
  TokenType type = TokenType.none;

  TokenModel({
    this.socialId = '',
    this.token = '',
    this.type = TokenType.none,
  });

  factory TokenModel.fromJson(JSON json) {
    final _token = json['token'].stringValue;
    final _social = json['socialId'].stringValue;
    TokenType _type = TokenType.none;
    switch (json['type'].stringValue) {
      case 'student':
        _type = TokenType.student;
        break;
      case 'graduated':
        _type = TokenType.graduated;
        break;
      case 'newStudent':
        _type = TokenType.newStudent;
        break;
    }

    return TokenModel(token: _token, socialId: _social, type: _type);
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'socialId': socialId,
        'type': typeString,
      };

  String get typeValue {
    switch (type) {
      case TokenType.graduated:
        return 'төгсөгч';
      case TokenType.newStudent:
        return 'элсэгч';
      case TokenType.student:
        return 'оюутан';
      default:
        return '';
    }
  }

  String get typeCode {
    switch (type) {
      case TokenType.graduated:
        return '1';
      case TokenType.newStudent:
        return '0';
      default:
        return '-1';
    }
  }

  String get typeString {
    switch (type) {
      case TokenType.graduated:
        return 'graduated';
      case TokenType.newStudent:
        return 'newStudent';
      case TokenType.student:
        return 'student';
      default:
        return 'none';
    }
  }
}
