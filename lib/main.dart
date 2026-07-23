import 'package:flutter/material.dart';
import 'package:weather_test_app/app/config/environment_config.dart';
import 'package:weather_test_app/app/di/injection.dart';
import 'package:weather_test_app/app/routing/app_router.dart';
import 'package:weather_test_app/app/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final environmentConfig = EnvironmentConfig.fromDefines();
  await Injection.initialize(environmentConfig);
  runApp(WeatherApp(environmentConfig: environmentConfig));
}

class WeatherApp extends StatelessWidget {
  final EnvironmentConfig environmentConfig;

  const WeatherApp({super.key, required this.environmentConfig});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Weather Test App',
      theme: AppTheme.theme,
      routerConfig: AppRouter.router,
    );
  }
}
