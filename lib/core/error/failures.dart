import 'package:equatable/equatable.dart';

/// الفشل الأساسي - جميع أنواع الفشل ترث منه
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// فشل الخادم (Server Failure)
class ServerFailure extends Failure {
  const ServerFailure([String message = 'حدث خطأ في الخادم. يرجى المحاولة لاحقاً'])
      : super(message);
}

/// فشل الاتصال (Connection Failure)
class ConnectionFailure extends Failure {
  const ConnectionFailure([String message = 'لا يوجد اتصال بالإنترنت'])
      : super(message);
}

/// فشل المصادقة (Authentication Failure)
class AuthenticationFailure extends Failure {
  const AuthenticationFailure([String message = 'فشلت عملية المصادقة'])
      : super(message);
}

/// فشل التفويض (Authorization Failure)
class AuthorizationFailure extends Failure {
  const AuthorizationFailure([String message = 'ليس لديك صلاحية للوصول'])
      : super(message);
}

/// فشل التحقق من الصحة (Validation Failure)
class ValidationFailure extends Failure {
  const ValidationFailure([String message = 'البيانات المدخلة غير صحيحة'])
      : super(message);
}

/// فشل التخزين المحلي (Cache Failure)
class CacheFailure extends Failure {
  const CacheFailure([String message = 'حدث خطأ في التخزين المحلي'])
      : super(message);
}

/// فشل غير متوقع (Unexpected Failure)
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([String message = 'حدث خطأ غير متوقع'])
      : super(message);
}

/// فشل عدم العثور (Not Found Failure)
class NotFoundFailure extends Failure {
  const NotFoundFailure([String message = 'العنصر المطلوب غير موجود'])
      : super(message);
}

/// فشل انتهاء المهلة (Timeout Failure)
class TimeoutFailure extends Failure {
  const TimeoutFailure([String message = 'انتهت مهلة الاتصال'])
      : super(message);
}
