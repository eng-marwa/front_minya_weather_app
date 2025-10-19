import 'package:frint_minya_weather_app/core/networking/api_result.dart';
import 'package:frint_minya_weather_app/core/networking/api_service.dart';
import 'package:frint_minya_weather_app/features/home/data/model/weather_response.dart';

class RemoteDataSource {
  final ApiService _apiService;

  RemoteDataSource(this._apiService);

  Future<ApiResult<WeatherResponse>> fetchWeather(String city) async {
    return await _apiService.fetchWeather(city);
  }
}
