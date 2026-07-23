import 'package:weather_test_app/features/weather/domain/entities/weather.dart';

class WeatherDto {
  final String city;
  final String description;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final String iconCode;
  final DateTime fetchedAt;

  WeatherDto({
    required this.city,
    required this.description,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.pressure,
    required this.windSpeed,
    required this.iconCode,
    required this.fetchedAt,
  });

  factory WeatherDto.fromJson(Map<String, dynamic> json) {
    final location = json['location'] as Map<String, dynamic>?;
    final current = json['current'] as Map<String, dynamic>?;
    final condition = current?['condition'] as Map<String, dynamic>?;

    return WeatherDto(
      city: location?['name'] as String? ?? '',
      description: condition?['text'] as String? ?? 'Unknown',
      temperature: _toDouble(current?['temp_c']),
      feelsLike: _toDouble(current?['feelslike_c']),
      humidity: (current?['humidity'] as num?)?.toInt() ?? 0,
      pressure: (current?['pressure_mb'] as num?)?.toInt() ?? 0,
      windSpeed: _toDouble(current?['wind_kph']),
      iconCode: condition?['icon'] as String? ?? '',
      fetchedAt: DateTime.tryParse(json['cached_at'] as String? ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location': {
        'name': city,
      },
      'current': {
        'temp_c': temperature,
        'feelslike_c': feelsLike,
        'humidity': humidity,
        'pressure_mb': pressure,
        'wind_kph': windSpeed,
        'condition': {
          'text': description,
          'icon': iconCode,
        },
      },
      'cached_at': fetchedAt.toIso8601String(),
    };
  }

  Weather toEntity() {
    return Weather(
      city: city,
      description: description,
      temperature: temperature,
      feelsLike: feelsLike,
      humidity: humidity,
      pressure: pressure,
      windSpeed: windSpeed,
      iconCode: iconCode,
      fetchedAt: fetchedAt,
    );
  }
}

double _toDouble(dynamic value) {
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is num) return value.toDouble();
  if (value is String) {
    return double.tryParse(value) ?? 0.0;
  }
  return 0.0;
}
