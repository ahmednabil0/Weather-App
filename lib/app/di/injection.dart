import 'package:get_it/get_it.dart';
import 'package:weather_test_app/app/config/environment_config.dart';
import 'package:weather_test_app/core/logging/app_logger.dart';
import 'package:weather_test_app/core/network/connectivity_service.dart';
import 'package:weather_test_app/core/network/dio_client.dart';
import 'package:weather_test_app/core/storage/preference_storage.dart';
import 'package:weather_test_app/features/weather/data/datasource/local/weather_local_datasource.dart';
import 'package:weather_test_app/features/weather/data/datasource/remote/weather_remote_datasource.dart';
import 'package:weather_test_app/features/weather/data/repository/weather_repository_impl.dart';
import 'package:weather_test_app/features/weather/domain/repositories/weather_repository.dart';
import 'package:weather_test_app/features/weather/domain/usecases/get_weather_use_case.dart';
import 'package:weather_test_app/features/weather/domain/usecases/get_last_weather_use_case.dart';
import 'package:weather_test_app/features/weather/presentation/cubit/weather_cubit.dart';

final getIt = GetIt.instance;

class Injection {
  static Future<void> initialize(EnvironmentConfig environmentConfig) async {
    getIt.registerSingleton<EnvironmentConfig>(environmentConfig);

    getIt.registerLazySingleton<AppLogger>(() => AppLogger(environmentConfig.isProduction));
    getIt.registerLazySingleton<ConnectivityService>(() => ConnectivityService());
    getIt.registerLazySingleton<PreferenceStorage>(() => PreferenceStorage());
    getIt.registerLazySingleton<DioClient>(() => DioClient(environmentConfig, getIt<AppLogger>()));

    getIt.registerLazySingleton<WeatherRemoteDatasource>(
      () => WeatherRemoteDatasourceImpl(
        dioClient: getIt<DioClient>(),
        apiKey: environmentConfig.apiKey,
      ),
    );
    getIt.registerLazySingleton<WeatherLocalDatasource>(
      () => WeatherLocalDatasourceImpl(
        preferenceStorage: getIt<PreferenceStorage>(),
      ),
    );
    getIt.registerLazySingleton<WeatherRepository>(
      () => WeatherRepositoryImpl(
        remoteDatasource: getIt<WeatherRemoteDatasource>(),
        localDatasource: getIt<WeatherLocalDatasource>(),
        connectivityService: getIt<ConnectivityService>(),
      ),
    );
    getIt.registerLazySingleton<GetWeatherUseCase>(
      () => GetWeatherUseCase(getIt<WeatherRepository>()),
    );
    getIt.registerLazySingleton<GetLastWeatherUseCase>(
      () => GetLastWeatherUseCase(getIt<WeatherRepository>()),
    );
    getIt.registerFactory<WeatherCubit>(
      () => WeatherCubit(
        getIt<GetWeatherUseCase>(),
        getIt<GetLastWeatherUseCase>(),
      ),
    );

    await getIt<PreferenceStorage>().initialize();
  }
}
