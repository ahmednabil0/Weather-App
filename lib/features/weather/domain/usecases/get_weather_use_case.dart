import 'package:dartz/dartz.dart';
import 'package:weather_test_app/core/errors/failures.dart';
import 'package:weather_test_app/features/weather/domain/entities/weather.dart';
import 'package:weather_test_app/features/weather/domain/repositories/weather_repository.dart';

class GetWeatherUseCase {
  final WeatherRepository repository;

  GetWeatherUseCase(this.repository);

  Future<Either<Failure, Weather>> execute(String city) {
    return repository.getWeather(city);
  }
}
