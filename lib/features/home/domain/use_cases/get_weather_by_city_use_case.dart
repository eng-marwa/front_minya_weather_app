import 'package:frint_minya_weather_app/core/networking/api_result.dart';
import 'package:frint_minya_weather_app/features/home/domain/entity/weather_entity.dart';
import 'package:frint_minya_weather_app/features/home/domain/repository/weather_repository.dart';

class GetWeatherByCityUseCase {
  final WeatherRepository repository;

  GetWeatherByCityUseCase(this.repository);

  Future<ApiResult<WeatherEntity>> call(String cityName) {
    return repository.fetchCurrentWeather(cityName);
  }
}
