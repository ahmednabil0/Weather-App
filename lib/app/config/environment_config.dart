enum AppEnvironment { development, staging, production }

class EnvironmentConfig {
  final AppEnvironment environment;
  final String baseUrl;
  final String apiKey;

  EnvironmentConfig({
    required this.environment,
    required this.baseUrl,
    required this.apiKey,
  });

  bool get isProduction => environment == AppEnvironment.production;
  bool get isStaging => environment == AppEnvironment.staging;
  bool get isDevelopment => environment == AppEnvironment.development;

  static EnvironmentConfig fromDefines() {
    const environmentName = String.fromEnvironment('ENV', defaultValue: 'development');
    const apiKey = String.fromEnvironment(
      'WEATHER_API_KEY',
      defaultValue: '6f27a7b9512c4882a45162444252101',
    );
    const baseUrl = String.fromEnvironment(
      'BASE_URL',
      defaultValue: 'https://api.weatherapi.com/v1',
    );

    final environment = switch (environmentName.toLowerCase()) {
      'production' => AppEnvironment.production,
      'staging' => AppEnvironment.staging,
      _ => AppEnvironment.development,
    };

    return EnvironmentConfig(
      environment: environment,
      baseUrl: baseUrl,
      apiKey: apiKey,
    );
  }
}
