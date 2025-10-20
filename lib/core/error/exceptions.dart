/// الاستثناء الأساسي - جميع الاستثناءات ترث منه
class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException(this.message, [this.statusCode]);

  @override
  String toString() => 'AppException: $message (Status Code: $statusCode)';
}

/// استثناء الخادم (Server Exception)
class ServerException extends AppException {
  const ServerException([String message = 'Server error occurred', int? statusCode])
      : super(message, statusCode);
}

/// استثناء الاتصال (Connection Exception)
class ConnectionException extends AppException {
  const ConnectionException([String message = 'No internet connection'])
      : super(message);
}

/// استثناء المصادقة (Authentication Exception)
class AuthenticationException extends AppException {
  const AuthenticationException([String message = 'Authentication failed', int? statusCode])
      : super(message, statusCode);
}

/// استثناء التفويض (Authorization Exception)
class AuthorizationException extends AppException {
  const AuthorizationException([String message = 'Access denied', int? statusCode])
      : super(message, statusCode);
}

/// استثناء التحقق من الصحة (Validation Exception)
class ValidationException extends AppException {
  const ValidationException([String message = 'Validation failed', int? statusCode])
      : super(message, statusCode);
}

/// استثناء التخزين المحلي (Cache Exception)
class CacheException extends AppException {
  const CacheException([String message = 'Cache error occurred'])
      : super(message);
}

/// استثناء عدم العثور (Not Found Exception)
class NotFoundException extends AppException {
  const NotFoundException([String message = 'Resource not found', int? statusCode = 404])
      : super(message, statusCode);
}

/// استثناء انتهاء المهلة (Timeout Exception)
class TimeoutException extends AppException {
  const TimeoutException([String message = 'Request timeout'])
      : super(message);
}
