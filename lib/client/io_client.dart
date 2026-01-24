import 'package:dio/dio.dart';
import 'package:g_json/g_json.dart';
import 'package:ufe/client/io_response.dart';
import 'package:ufe/models/token_model.dart';
import 'package:ufe/shared/dio_manager.dart';

class IOClient {
  Future<IOResponse> sendGetRequest({
    required String url,
    required TokenType type,
  }) async {
    try {
      final _dio = getDio(type: type);
      Response _response = await _dio.get(url);
      return getResponse(_response);
    } on DioException catch (error, trace) {
      print("Exception occured: $error stackTrace: $trace");
      return getErrorResponse(error);
    }
  }

  Future<IOResponse> sendPostRequest({
    required String url,
    required Map<String, dynamic> data,
    required TokenType type,
  }) async {
    try {
      Response _response = await getDio(type: type).post(url, data: data);
      return getResponse(_response);
    } on DioException catch (error, trace) {
      print("Exception occured: $error stackTrace: $trace");
      return getErrorResponse(error);
    }
  }

  Future<IOResponse> sendPutRequest({
    required String url,
    required TokenType type,
    Map<String, dynamic>? data,
  }) async {
    try {
      final _dio = getDio(type: type);
      final Response _response = await _dio.put(url, data: data);

      return IOResponse(
        statusCode: _response.statusCode,
        data: _response.data != null ? JSON(_response.data) : JSON.nil,
        message: _response.data?['message'] ?? 'Амжилттай',
      );
    } on DioException catch (error) {
      final int? status = error.response?.statusCode;
      final dynamic responseData = error.response?.data;

      return IOResponse(
        statusCode: status,
        data: responseData != null ? JSON(responseData) : JSON.nil,
        message: responseData?['message'] ?? error.message,
      );
    }
  }

  Dio getDio({required TokenType type}) {
    switch (type) {
      case TokenType.student:
        return DioManager().studentDio;

      default:
        return DioManager().otherDio;
    }
  }

  IOResponse getResponse(Response serverResponse) {
    print("********** ");
    print("********** ");
    print(
        "********** request url ----------> ${serverResponse.requestOptions.uri}");
    print(
        "********** request headers ----------> ${serverResponse.requestOptions.headers}");
    print(
        "********** request data ----------> ${serverResponse.requestOptions.data}");
    print(
        "********** response status ----------> ${serverResponse.statusCode}");
    print("********** response data ----------> ${serverResponse.data}");

    final _value = IOResponse();
    _value.fromJSON(JSON(serverResponse.data));
    return _value;
  }

  IOResponse getErrorResponse(DioException error) {
    if (error.response != null) {
      print("********** ");
      print("********** ");
      print("********** ");
      print(
          "********** request url ----------> ${error.response?.requestOptions.uri}");
      print(
          "********** request headers ----------> ${error.response?.requestOptions.headers}");
      print(
          "********** request data ----------> ${error.response?.requestOptions.data}");
      print(
          "********** response status ----------> ${error.response?.statusCode}");
      print("********** response data ----------> ${error.response?.data}");
    }

    final _value = IOResponse();

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        _value.withError('Сервертэй холбогдоход алдаа гарлаа');
        break;
      case DioExceptionType.connectionError:
        _value.withError('Сервертэй холбогдоход алдаа гарлаа');
        break;
      case DioExceptionType.receiveTimeout:
        _value.withError('Хүсэл хүлээж авахад алдаа гарлаа');
        break;
      case DioExceptionType.sendTimeout:
        _value.withError('Хүсэлт илгээхэд алдаа гарлаа');
        break;
      case DioExceptionType.badResponse:
        final data = error.response?.data;
        if (data is Map<String, dynamic>) {
          _value.code = error.response?.statusCode.toString() ?? '500';
          _value.message = JSON(data)['message'].stringValue;
        } else if (data is String) {
          _value.message = data;
        }
        _value.json = JSON.nil;
        _value.data = JSON.nil;
        break;
      case DioExceptionType.cancel:
        _value.withError('Хүсэлт цуцлагдлаа');
        break;
      case DioExceptionType.unknown:
        _value.withError('Интернэт холболтоо шалгана уу');
        break;
      case DioExceptionType.badCertificate:
        _value.withError('Интернэт холболтоо шалгана уу');
        break;
    }

    return _value;
  }
}
