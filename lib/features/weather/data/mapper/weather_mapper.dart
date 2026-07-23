import 'package:weather_test_app/features/weather/data/dto/weather_dto.dart';
import 'package:weather_test_app/features/weather/domain/entities/weather.dart';

class WeatherMapper {
  WeatherMapper._();

  static Weather fromDto(WeatherDto dto) {
    return dto.toEntity();
  }
}
