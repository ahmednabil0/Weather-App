abstract class AppException implements Exception {
  final String message;

  const AppException(this.message);
}

class ServerException extends AppException {
  const ServerException([super.message = 'Server returned an error.']);
}

class RequestTimeoutException extends AppException {
  const RequestTimeoutException([super.message = 'Request timed out.']);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized access.']);
}

class CacheException extends AppException {
  const CacheException([super.message = 'Unable to load cached data.']);
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'No network connection available.']);
}

class InvalidCityException extends AppException {
  const InvalidCityException([super.message = 'City name is invalid.']);
}

class UnknownException extends AppException {
  const UnknownException([super.message = 'An unknown exception occurred.']);
}
