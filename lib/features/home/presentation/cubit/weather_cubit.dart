import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frint_minya_weather_app/core/networking/api_result.dart';
import 'package:frint_minya_weather_app/features/home/domain/entity/weather_entity.dart';
import 'package:frint_minya_weather_app/features/home/domain/use_cases/get_weather_by_city_use_case.dart';
import 'package:frint_minya_weather_app/features/home/presentation/cubit/weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final GetWeatherByCityUseCase _byCityUseCase;
    WeatherCubit(this._byCityUseCase):super(WeatherInitial());

    Future<void> fetchWeather(String cityName) async {
      emit(WeatherLoading());
     ApiResult<WeatherEntity> result =  await _byCityUseCase(cityName);
     switch(result){
      case ApiSuccess():
        final weatherData = result.data;
        emit(WeatherLoaded(weatherData));
        break;
      case ApiError():
        emit(WeatherError(result.message));
        break;
      default:
        emit(WeatherInitial());
     }

    }
}