import 'package:equatable/equatable.dart';

class Weather extends Equatable {
  final String city;
  final String description;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final int pressure;
  final double windSpeed;
  final String iconCode;
  final DateTime fetchedAt;

  const Weather({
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

  @override
  List<Object?> get props => [
        city,
        description,
        temperature,
        feelsLike,
        humidity,
        pressure,
        windSpeed,
        iconCode,
        fetchedAt,
      ];
}
