import 'package:frint_minya_weather_app/features/home/data/model/weather_response.dart';
import 'package:frint_minya_weather_app/features/home/domain/entity/weather_entity.dart';

extension WeatherExtension on WeatherResponse {
  WeatherEntity toEntity() {
    return WeatherEntity(
      name ?? '',
      main?.temp ?? 0.0,
      weather![0].description ?? '',
      '${weather![0].icon}@2x.png',
      '${coord?.lat ?? 0.0},${coord?.lon ?? 0.0}',
    );
  }
}
