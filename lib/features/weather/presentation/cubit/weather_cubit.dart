import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_test_app/features/weather/domain/usecases/get_last_weather_use_case.dart';
import 'package:weather_test_app/features/weather/domain/usecases/get_weather_use_case.dart';
import 'package:weather_test_app/features/weather/presentation/cubit/weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  final GetWeatherUseCase getWeatherUseCase;
  final GetLastWeatherUseCase getLastWeatherUseCase;

  WeatherCubit(this.getWeatherUseCase, this.getLastWeatherUseCase) : super(const WeatherInitial());

  Future<void> fetchWeather(String city) async {
    if (city.trim().isEmpty) {
      emit(const WeatherError('Please enter a city name.'));
      return;
    }

    emit(const WeatherLoading());

    final result = await getWeatherUseCase.execute(city.trim());
    result.fold(
      (failure) => emit(WeatherError(failure.message)),
      (weather) => emit(WeatherLoaded(weather)),
    );
  }

  Future<void> loadCachedWeather() async {
    emit(const WeatherLoading());

    final result = await getLastWeatherUseCase.execute();
    result.fold(
      (failure) => emit(const WeatherInitial()),
      (weather) => emit(WeatherLoaded(weather)),
    );
  }
}
