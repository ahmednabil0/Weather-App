import 'package:dartz/dartz.dart';
import 'package:weather_test_app/core/errors/failures.dart';
import 'package:weather_test_app/features/weather/domain/entities/weather.dart';

abstract class WeatherRepository {
  Future<Either<Failure, Weather>> getWeather(String city);
  Future<Either<Failure, Weather>> getLastWeather();
}
