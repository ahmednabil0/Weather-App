import 'package:go_router/go_router.dart';
import 'package:weather_test_app/features/weather/presentation/pages/weather_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: WeatherPage.routePath,
    routes: <GoRoute>[
      GoRoute(
        name: WeatherPage.routeName,
        path: WeatherPage.routePath,
        builder: (context, state) => const WeatherPage(),
      ),
    ],
    errorBuilder: (context, state) => const WeatherPage(),
  );
}
