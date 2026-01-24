import 'package:dio/dio.dart';
import 'package:ufe/models/token_dao.dart';
import 'package:ufe/models/token_model.dart';

class DioManager {
  static final DioManager _singleton = DioManager._internal();

  final otherDio = Dio();
  final studentDio = Dio();

  factory DioManager() {
    return _singleton;
  }

  DioManager._internal() {
    otherDio.options.connectTimeout = const Duration(seconds: 60);
    otherDio.options.receiveTimeout = const Duration(seconds: 60);
    otherDio.options.headers['Content-Type'] =
        'application/x-www-form-urlencoded';

    studentDio.options.connectTimeout = const Duration(seconds: 60);
    studentDio.options.receiveTimeout = const Duration(seconds: 60);
    studentDio.options.headers['Content-Type'] = 'application/json';

    addIntercept();
  }

  Future<TokenModel> get _tokenModel async {
    return await TokenDao().getFirst();
  }

  Future<String> get _token async {
    final _model = await _tokenModel;
    return _model.token;
  }

  addIntercept() async {
    studentDio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.headers['authorization'] = 'Bearer ${await _token}';
          return handler.next(options);
        },
      ),
    );
  }
}
