import 'package:ufe/client/io_client.dart';
import 'package:ufe/client/io_response.dart';
import 'package:ufe/constants/constans.dart';
import 'package:ufe/models/token_dao.dart';
import 'package:ufe/models/token_model.dart';
import 'package:ufe/models/user_model.dart';

class ConsumerClient extends IOClient {
  final type = TokenType.graduated;

  Future<IOResponse> setToken(Map<String, dynamic> data) {
    final _url = domain + '/api/member/set-token';
    return sendPostRequest(url: _url, data: data, type: type);
  }

  Future<IOResponse> register(Map<String, dynamic> data) {
    final _url = domain + "/api/member/reg-user";
    return sendPostRequest(url: _url, data: data, type: type);
  }

  Future<IOResponse> getNews({
    required int page,
    required int pageSize,
    bool isElsegch = false,
  }) {
    final _url = domain +
        '/api/news?page=$page&pagesize=$pageSize' +
        (isElsegch ? '&type=elsegch' : '');
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getUser() async {
    final _token = await TokenDao().getFirst();
    final _data = {
      'socialid': _token.socialId,
      'token': _token.token,
      'isTogsogch': _token.typeCode,
    };
    final _url = domain + '/api/member/get-info';
    return sendPostRequest(url: _url, data: _data, type: type);
  }

  Future<IOResponse> registerUser(UserModel user) async {
    final _token = await TokenDao().getFirst();
    final _data = {
      'socialid': _token.socialId,
      'token': _token.token,
      'isTogsogch': _token.typeCode,
      'lastname': user.lastName,
      'firstname': user.firstName,
      'gender': user.gender,
      'birthDate': user.birthdate,
      'regNo': user.regNo,
      'phonenumber': user.phonenumber,
      'email': user.email,
      'occupation': user.occupation,
    };
    if (_token.type == TokenType.graduated) {
      _data['endDate'] = user.endDate;
      _data['orgName'] = user.organizationName;
    } else {
      _data['but'] = user.butNo;
    }
    final _url = domain + '/api/member/reg-user';
    return sendPostRequest(url: _url, data: _data, type: type);
  }

  Future<IOResponse> getBanner() {
    final _url = domain + '/api/banner';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getJobs() {
    final _url = domain + '/api/job?page=1&pagesize=15';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getSurveyList() {
    final _url = domain + '/api/sudalgaa/get-list?type=togsogch';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> getSurveyDetail(int id) {
    final _url = domain + '/api/sudalgaa/get-question-list?sudalgaaId=$id';
    return sendGetRequest(url: _url, type: type);
  }

  Future<IOResponse> sendSurvey(Map<String, dynamic> data) {
    final _url = domain + '/api/sudalgaa/check';
    return sendPostRequest(url: _url, data: data, type: type);
  }

  Future<IOResponse> sendFeedback({
    required String title,
    required String body,
  }) async {
    final _token = await TokenDao().getFirst();
    final _data = {
      'socialId': _token.socialId,
      'title': title,
      'body': body,
      'type': _token.typeValue,
    };
    final _url = domain + '/api/feedback/insert';
    return sendPostRequest(url: _url, data: _data, type: type);
  }

  Future<IOResponse> getImageList() async {
    final _token = await TokenDao().getFirst();
    final _data = {
      'socialid': _token.socialId,
      'token': _token.token,
      'isTogsogch': _token.typeCode,
    };
    final _url = domain + '/api/getBanner';
    return sendPostRequest(url: _url, data: _data, type: type);
  }

  Future<IOResponse> getQuizeList() async {
    final _token = await TokenDao().getFirst();
    final _data = {
      'socialid': _token.socialId,
      'token': _token.token,
      'isTogsogch': _token.typeCode,
    };
    final _url = domain + '/api/quiz/type';
    return sendPostRequest(url: _url, data: _data, type: type);
  }

  Future<IOResponse> getQuizDetail(int id) async {
    final _token = await TokenDao().getFirst();
    final _data = {
      'socialid': _token.socialId,
      'token': _token.token,
      'isTogsogch': _token.typeCode,
      'typeId': id,
    };
    final _url = domain + '/api/quiz/detail';
    return sendPostRequest(url: _url, data: _data, type: type);
  }

  Future<IOResponse> checkQuiz(String id, String percent) async {
    final _token = await TokenDao().getFirst();
    final _data = {
      'socialid': _token.socialId,
      'token': _token.token,
      'isTogsogch': _token.typeCode,
      'quizTypeId': id,
      'percent': percent,
    };
    final _url = domain + '/api/quiz/check';
    return sendPostRequest(url: _url, data: _data, type: type);
  }
}
