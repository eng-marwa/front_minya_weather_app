import 'package:dio/dio.dart';
import 'package:frint_minya_weather_app/core/networking/api_constants.dart';

class DioConfig {
  DioConfig._();

  static final DioConfig instance = DioConfig._();

  final Dio getDio = Dio()
    ..options.baseUrl = ApiConstants.baseUrl
    ..options.connectTimeout = const Duration(seconds: 10)
    ..options.receiveTimeout = const Duration(seconds: 10)
    ..options.queryParameters = {'appid': ApiConstants.apiKey}
    ..options.headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    }
    ..interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true, error: true),
    );
}
