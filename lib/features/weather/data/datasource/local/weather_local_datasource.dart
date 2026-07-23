import 'package:weather_test_app/core/errors/exceptions.dart';
import 'package:weather_test_app/core/storage/preference_storage.dart';
import 'package:weather_test_app/features/weather/data/dto/weather_dto.dart';

abstract class WeatherLocalDatasource {
  Future<void> cacheWeather(String city, WeatherDto weatherDto);

  Future<WeatherDto> getLastWeather();

  Future<WeatherDto> getCachedWeather(String city);
}

class WeatherLocalDatasourceImpl implements WeatherLocalDatasource {
  final PreferenceStorage preferenceStorage;

  WeatherLocalDatasourceImpl({required this.preferenceStorage});

  @override
  Future<void> cacheWeather(String city, WeatherDto weatherDto) {
    return preferenceStorage.saveCachedWeather(city, weatherDto.toJson());
  }

  @override
  Future<WeatherDto> getLastWeather() async {
    final data = preferenceStorage.getLastCachedWeather();
    if (data == null) {
      throw const CacheException('No cached weather data available.');
    }
    return WeatherDto.fromJson(data);
  }

  @override
  Future<WeatherDto> getCachedWeather(String city) async {
    final data = preferenceStorage.getCachedWeather(city);
    if (data == null) {
      throw const CacheException('No cached weather available for this city.');
    }
    return WeatherDto.fromJson(data);
  }
}
