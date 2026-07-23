import 'package:dio/dio.dart';
import 'package:weather_test_app/core/errors/exceptions.dart';
import 'package:weather_test_app/core/network/api_constants.dart';
import 'package:weather_test_app/features/weather/data/dto/weather_dto.dart';

abstract class WeatherRemoteDatasource {
  Future<WeatherDto> fetchWeather(String city);
}

class WeatherRemoteDatasourceImpl implements WeatherRemoteDatasource {
  final dynamic dioClient;
  final String apiKey;

  WeatherRemoteDatasourceImpl({required this.dioClient, required this.apiKey});

  @override
  Future<WeatherDto> fetchWeather(String city) async {
    try {
      final response = await dioClient.get(
        ApiConstants.currentWeatherPath,
        queryParameters: {
          ApiConstants.queryCity: city,
          ApiConstants.queryApiKey: apiKey,
        },
      );

      final data = response.data as Map<String, dynamic>?;
      if (data == null) {
        throw const FormatException('Invalid weather response payload.');
      }

      if (data.containsKey('error')) {
        final error = data['error'] as Map<String, dynamic>?;
        final message = error?['message'] as String? ?? 'Invalid city name.';
        throw InvalidCityException(message);
      }

      return WeatherDto.fromJson(data);
    } on DioException catch (error) {
      final responseData = error.response?.data;
      String? errorMessage;

      if (responseData is Map<String, dynamic>) {
        final errorBody = responseData['error'];
        if (errorBody is Map<String, dynamic>) {
          errorMessage = errorBody['message'] as String?;
        }
      }

      final String message = errorMessage ?? error.message ?? 'Unable to fetch weather data.';

      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        throw const RequestTimeoutException('Request timed out.');
      }

      final lowerMessage = message.toLowerCase();
      if (error.response?.statusCode == 400 ||
          lowerMessage.contains('no matching location') ||
          lowerMessage.contains('q cannot be empty')) {
        throw InvalidCityException(message);
      }

      if (error.response?.statusCode == 401) {
        throw const UnauthorizedException('Invalid API key.');
      }

      throw NetworkException(message);
    }
  }
}
