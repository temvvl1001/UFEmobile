// import 'package:ufe/client/io_client.dart';
// import 'package:ufe/client/io_response.dart';
// import 'package:ufe/constants/constans.dart';
// import 'package:ufe/models/token_dao.dart';
// import 'package:ufe/models/token_model.dart';
// import 'package:dio/dio.dart';

// class StudentQRApiService extends IOClient {
//   final type = TokenType.student;

//   Future<IOResponse> getAttendanceInfo(
//     int lessonGroupId,
//     String lessonGroupDateId,
//   ) async {
//     final _token = await TokenDao().getFirst();

//     final _url = subDomain +
//         '/student/qr/attendance/info' +
//         '?socialid=${_token.socialId}' +
//         '&token=${_token.token}' +
//         '&lessonGroupId=$lessonGroupId' +
//         '&lessonGroupDateId=$lessonGroupDateId';

//     return sendGetRequest(url: _url, type: type);
//   }

//   Future<IOResponse> submitAttendance(Map<String, dynamic> data) async {
//     final _token = await TokenDao().getFirst();
//     final _data = {
//       'socialid': _token.socialId,
//       'lessonCode': data['lessonGroupCode'],
//       'date': data['date'],
//       'latitude': data['latitude'],
//       'longitude': data['longitude'],
//     };
//     final lessonGroupId = data['lessonGroupId'] ?? '';
//     final lessonGroupDateId = data['lessonGroupDateId'] ?? '';

//     final _url =
//         subDomain + '/student/qr/attendance/$lessonGroupId/$lessonGroupDateId';

//     return sendPutRequest(url: _url, data: _data, type: type);
//   }
// }
