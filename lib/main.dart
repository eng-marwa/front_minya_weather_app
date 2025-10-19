import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frint_minya_weather_app/core/di/module.dart';
import 'package:frint_minya_weather_app/core/networking/api_service.dart';
import 'package:frint_minya_weather_app/core/networking/dio_config.dart';
import 'package:frint_minya_weather_app/features/home/data/datasource/remote_data_source.dart';
import 'package:frint_minya_weather_app/features/home/data/repository_impl/weather_repository_impl.dart';
import 'package:frint_minya_weather_app/features/home/domain/repository/weather_repository.dart';
import 'package:frint_minya_weather_app/features/home/domain/use_cases/get_weather_by_city_use_case.dart';
import 'package:frint_minya_weather_app/features/home/presentation/cubit/weather_cubit.dart';
import 'package:frint_minya_weather_app/features/home/presentation/screens/weather_home.dart';

void main() {
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home:  BlocProvider<WeatherCubit>(
        create: (context) =>getIt()..fetchWeather('Cairo'),
        child: WeatherHome()),
    );
  }
}
