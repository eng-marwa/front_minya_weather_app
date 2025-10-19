import 'package:dio/dio.dart';
import 'package:frint_minya_weather_app/core/networking/api_service.dart';
import 'package:frint_minya_weather_app/core/networking/dio_config.dart';
import 'package:frint_minya_weather_app/features/home/data/datasource/remote_data_source.dart';
import 'package:frint_minya_weather_app/features/home/data/repository_impl/weather_repository_impl.dart';
import 'package:frint_minya_weather_app/features/home/domain/repository/weather_repository.dart';
import 'package:frint_minya_weather_app/features/home/domain/use_cases/get_weather_by_city_use_case.dart';
import 'package:frint_minya_weather_app/features/home/presentation/cubit/weather_cubit.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;

void setupDependencies() {
  Dio dio = DioConfig.instance.getDio;
  getIt.registerLazySingleton<ApiService>(() => ApiService(dio));
  getIt.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSource(getIt()),
  );
  getIt.registerFactory<WeatherRepository>(
    () => WeatherRepositoryImpl(getIt()),
  );
  getIt.registerFactory<GetWeatherByCityUseCase>(() => GetWeatherByCityUseCase(getIt()));
  getIt.registerFactory<WeatherCubit>(() => WeatherCubit(getIt()));
}
