/// Base exception class for data layer
class AppException implements Exception {
  final String message;

  AppException([this.message = 'An error occurred']);

  @override
  String toString() => message;
}

/// Exception thrown when server returns 5xx error
class ServerException extends AppException {
  ServerException([super.message = 'Server error']);
}

/// Exception thrown when there's no internet connection
class NetworkException extends AppException {
  NetworkException([super.message = 'No internet connection']);
}

/// Exception thrown when cache operation fails
class CacheException extends AppException {
  CacheException([super.message = 'Cache error']);
}

/// Exception thrown when resource is not found (404)
class NotFoundException extends AppException {
  NotFoundException([super.message = 'Resource not found']);
}
