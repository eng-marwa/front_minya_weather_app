import 'package:frint_minya_weather_app/core/networking/api_result.dart';
import 'package:frint_minya_weather_app/core/utils/extensions/weather_extension.dart';
import 'package:frint_minya_weather_app/features/home/data/datasource/remote_data_source.dart';
import 'package:frint_minya_weather_app/features/home/data/model/weather_response.dart';
import 'package:frint_minya_weather_app/features/home/domain/entity/weather_entity.dart';
import 'package:frint_minya_weather_app/features/home/domain/repository/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final RemoteDataSource remoteDataSource;

  WeatherRepositoryImpl(this.remoteDataSource);

  @override
  Future<ApiResult<WeatherEntity>> fetchCurrentWeather(String city) async {
    ApiResult<WeatherResponse> result = await remoteDataSource.fetchWeather(city);
    switch (result) {
      case ApiSuccess():
        final weatherResponse = result.data;
        final weatherEntity = weatherResponse.toEntity();
        return ApiSuccess(weatherEntity);
      case ApiError():
        return ApiError(result.message);
      default:
        return Loading();
    }
  }
}
