import 'package:dartz/dartz.dart';
import 'package:weather_test_app/core/errors/exceptions.dart';
import 'package:weather_test_app/core/errors/failures.dart';
import 'package:weather_test_app/core/network/connectivity_service.dart';
import 'package:weather_test_app/features/weather/data/datasource/local/weather_local_datasource.dart';
import 'package:weather_test_app/features/weather/data/datasource/remote/weather_remote_datasource.dart';
import 'package:weather_test_app/features/weather/data/dto/weather_dto.dart';
import 'package:weather_test_app/features/weather/domain/entities/weather.dart';
import 'package:weather_test_app/features/weather/domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDatasource remoteDatasource;
  final WeatherLocalDatasource localDatasource;
  final ConnectivityService connectivityService;

  WeatherRepositoryImpl({
    required this.remoteDatasource,
    required this.localDatasource,
    required this.connectivityService,
  });

  @override
  Future<Either<Failure, Weather>> getWeather(String city) async {
    try {
      final hasNetwork = await connectivityService.hasNetwork;
      if (hasNetwork) {
        try {
          final WeatherDto weatherDto = await remoteDatasource.fetchWeather(city);
          await localDatasource.cacheWeather(city, weatherDto);
          return Right(weatherDto.toEntity());
        } on NetworkException catch (_) {
          final WeatherDto cachedWeather = await localDatasource.getCachedWeather(city);
          return Right(cachedWeather.toEntity());
        } on RequestTimeoutException catch (_) {
          final WeatherDto cachedWeather = await localDatasource.getCachedWeather(city);
          return Right(cachedWeather.toEntity());
        }
      }

      final WeatherDto cachedWeather = await localDatasource.getCachedWeather(city);
      return Right(cachedWeather.toEntity());
    } on InvalidCityException catch (error) {
      return Left(InvalidCityFailure(error.message));
    } on NetworkException catch (error) {
      return Left(NetworkFailure(error.message));
    } on CacheException catch (error) {
      return Left(CacheFailure(error.message));
    } on UnauthorizedException catch (error) {
      return Left(UnauthorizedFailure(error.message));
    } on RequestTimeoutException catch (error) {
      return Left(TimeoutFailure(error.message));
    } on AppException catch (error) {
      return Left(UnknownFailure(error.message));
    } on FormatException catch (error) {
      return Left(UnknownFailure(error.message));
    } catch (error) {
      return const Left(UnknownFailure('Failed to fetch weather data.'));
    }
  }

  @override
  Future<Either<Failure, Weather>> getLastWeather() async {
    try {
      final WeatherDto cachedWeather = await localDatasource.getLastWeather();
      return Right(cachedWeather.toEntity());
    } on CacheException catch (error) {
      return Left(CacheFailure(error.message));
    } on AppException catch (error) {
      return Left(UnknownFailure(error.message));
    } catch (error) {
      return const Left(UnknownFailure('Failed to load cached weather data.'));
    }
  }
}
