import 'package:frint_minya_weather_app/features/home/domain/entity/weather_entity.dart';

abstract class WeatherState {}
class WeatherInitial extends WeatherState {}
class WeatherLoading extends WeatherState {}
class WeatherLoaded extends WeatherState {
  final WeatherEntity weather;

  WeatherLoaded(this.weather);
}
class WeatherError extends WeatherState {
  final String message;

  WeatherError(this.message);
}