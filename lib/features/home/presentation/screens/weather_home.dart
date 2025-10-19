import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frint_minya_weather_app/core/di/module.dart';
import 'package:frint_minya_weather_app/core/networking/api_constants.dart';
import 'package:frint_minya_weather_app/core/networking/api_service.dart';
import 'package:frint_minya_weather_app/core/networking/dio_config.dart';
import 'package:frint_minya_weather_app/features/home/data/datasource/remote_data_source.dart';
import 'package:frint_minya_weather_app/features/home/data/repository_impl/weather_repository_impl.dart';
import 'package:frint_minya_weather_app/features/home/domain/use_cases/get_weather_by_city_use_case.dart';
import 'package:frint_minya_weather_app/features/home/presentation/cubit/weather_cubit.dart';
import 'package:frint_minya_weather_app/features/home/presentation/cubit/weather_state.dart';

class WeatherHome extends StatefulWidget {
  const WeatherHome({super.key});

  @override
  State<WeatherHome> createState() => _WeatherHomeState();
}

class _WeatherHomeState extends State<WeatherHome> {
  final TextEditingController _cityController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Form(
                  key: _formKey,
                  child: TextFormField(
                    controller: _cityController,
                    decoration: InputDecoration(hintText: 'City Name'),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => context.read<WeatherCubit>().fetchWeather(
                    _cityController.text,
                  ),
                  child: Text('Get Weather'),
                ),
                SizedBox(height: 50),
                BlocConsumer<WeatherCubit, WeatherState>(
                  buildWhen: (previous, current) =>
                      current is WeatherLoading ||
                      current is WeatherLoaded ||
                      current is WeatherInitial,
                  builder: (context, state) {
                    if (state is WeatherLoading) {
                      print('Loading Weather...');
                      return CircularProgressIndicator();
                    } else if (state is WeatherLoaded) {
                      print('Weather Loaded: ${state.weather.description}');
                      return Column(
                        children: [
                          Image.network(
                            '${ApiConstants.imageUrl}${state.weather.icon}',
                          ),
                          SizedBox(height: 16),
                          Text(state.weather.description),
                          SizedBox(height: 8),
                          Text('Temperature: ${state.weather.temperature} °C'),
                          SizedBox(height: 8),
                          Text('Humidity: ${state.weather.location}'),
                        ],
                      );
                    } else {
                      print('Initial State');
                      return SizedBox();
                    }
                  },
                  listenWhen: (previous, current) => current is WeatherError,
                  listener: (context, state) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text((state as WeatherError).message)),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
    );
  }
}
