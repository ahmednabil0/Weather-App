import 'package:dio/dio.dart';
import 'package:weather_test_app/app/config/environment_config.dart';
import 'package:weather_test_app/core/logging/app_logger.dart';

class DioClient {
  final Dio _dio;

  DioClient(EnvironmentConfig environmentConfig, AppLogger appLogger)
      : _dio = Dio(
          BaseOptions(
            baseUrl: environmentConfig.baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            sendTimeout: const Duration(seconds: 10),
          ),
        ) {
    _dio.interceptors.addAll([
      _RequestInterceptor(appLogger),
      _ResponseInterceptor(appLogger),
      _ErrorInterceptor(appLogger),
    ]);
  }

  Future<Response<T>> get<T>(String path, {Map<String, dynamic>? queryParameters}) {
    return _dio.get<T>(path, queryParameters: queryParameters);
  }
}

class _RequestInterceptor extends Interceptor {
  final AppLogger appLogger;

  _RequestInterceptor(this.appLogger);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    appLogger.debug('REQUEST: ${options.method} ${options.uri}');
    appLogger.debug('Headers: ${options.headers}');
    appLogger.debug('Query: ${options.queryParameters}');
    handler.next(options);
  }
}

class _ResponseInterceptor extends Interceptor {
  final AppLogger appLogger;

  _ResponseInterceptor(this.appLogger);

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    appLogger.debug('RESPONSE: ${response.statusCode} ${response.realUri}');
    handler.next(response);
  }
}

class _ErrorInterceptor extends Interceptor {
  final AppLogger appLogger;

  _ErrorInterceptor(this.appLogger);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    appLogger.error('DIO ERROR: ${err.type} ${err.requestOptions.uri} ${err.message}');
    handler.next(err);
  }
}
