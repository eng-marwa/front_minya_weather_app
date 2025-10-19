import 'package:dio/dio.dart';
import 'package:frint_minya_weather_app/core/networking/api_constants.dart';
import 'package:frint_minya_weather_app/core/networking/api_result.dart';
import 'package:frint_minya_weather_app/features/home/data/model/weather_response.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

  Future<ApiResult<WeatherResponse>> fetchWeather(String city) async {
    try {
      Response response = await _dio.get(
        ApiConstants.weatherEndpoint,
        queryParameters: {'q': city},
      );
      if (response.statusCode == 200) {
        return ApiSuccess(WeatherResponse.fromJson(response.data));
      } else {
        return ApiError(response.statusMessage ?? "failed to fetch data");
      }
    } on DioException catch (e) {
      return ApiError(e.response?.statusMessage ?? "failed to fetch data");
    } catch (e) {
      return ApiError(e.toString());
    }
  }
}
