import 'package:ufe/client/io_client.dart';
import 'package:ufe/client/io_response.dart';
import 'package:ufe/constants/constans.dart';
import 'package:ufe/models/token_model.dart';

class StudentClient extends IOClient {
  final type = TokenType.student;

  Future<IOResponse> login({
    required String username,
    required String password,
  }) {
    final _data = {
      'username': username,
      'password': password,
    };
    final _url = subDomain + '/authentication_token';
    return sendPostRequest(url: _url, data: _data, type: type);
  }

  Future<IOResponse> forgot({
    required String username,
  }) {
    final _data = {'username': username};
    final _url = subDomain + '/reset-password';
    return sendPostRequest(url: _url, data: _data, type: type);
  }

  Future<IOResponse> getUserInfo() async {
    final _url = subDomain + '/user/my-info';

    try {
      final response = await sendGetRequest(url: _url, type: type);
      print("✅ SUCCESS - API Response: ${response.json}");
      return response;
    } catch (e) {
      print("❌ ERROR: $e");
      rethrow;
    }
  }

  Future<dynamic> get() {
    final _url = subDomain + '/user/my-info';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getNewsCategory() {
    final _url = subDomain + '/news/list/page';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getNewsDetail(int id) {
    final _url = subDomain + '/news/read/$id';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getTeacherDepartment() {
    final _url = subDomain + '/department/all';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getTeacherList(int id, int page) {
    final _url = subDomain + '/teacher/department/$id/page/$page';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getPayment() {
    final _url = subDomain + '/student-payment/history';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getPaymentRemaining() {
    final _url = subDomain + '/student-payment/current-payment';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getGradeList() {
    final _url = subDomain + '/my-lesson/list';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getGradeDetail(String id) {
    final _url = subDomain + '/student-grade/$id';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getSemister() {
    final _url = subDomain + '/semester/available';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getSchedule(int id) {
    final _url = subDomain + '/lesson-schedule/my-schedule/$id/0';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getPlan() {
    final _url = subDomain + '/course-plan/list';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getAttendanceInfo(
    int lessonGroupId,
    String lessonGroupDateId,
  ) {
    final _url =
        subDomain + '/student/qr/attendance/$lessonGroupId/$lessonGroupDateId';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> putAttendanceInfo(
      int lessonGroupId, String lessonGroupDateId) {
    final _url =
        subDomain + '/student/qr/attendance/$lessonGroupId/$lessonGroupDateId';
    return sendPutRequest(url: _url, type: type);
  }
}
