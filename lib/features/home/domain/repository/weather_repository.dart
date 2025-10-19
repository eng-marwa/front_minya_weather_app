import 'package:frint_minya_weather_app/core/networking/api_result.dart';
import 'package:frint_minya_weather_app/features/home/domain/entity/weather_entity.dart';
abstract  class WeatherRepository {
  Future<ApiResult<WeatherEntity>> fetchCurrentWeather(String city);
}