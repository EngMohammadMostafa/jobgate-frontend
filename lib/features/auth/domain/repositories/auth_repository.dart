import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/auth_response_entity.dart';
import '../entities/user_entity.dart';

/// واجهة مستودع المصادقة (Auth Repository Interface)
/// تحدد العمليات المتاحة للمصادقة
abstract class AuthRepository {
  /// تسجيل الدخول
  Future<Either<Failure, AuthResponseEntity>> login({
    required String email,
    required String password,
  });

  /// تسجيل حساب جديد
  Future<Either<Failure, AuthResponseEntity>> register({
    required String email,
    required String password,
    required String name,
    required String role,
    String? phone,
  });

  /// تسجيل الخروج
  Future<Either<Failure, void>> logout();

  /// تحديث الرمز (Refresh Token)
  Future<Either<Failure, AuthResponseEntity>> refreshToken(String refreshToken);

  /// نسيت كلمة المرور
  Future<Either<Failure, void>> forgotPassword(String email);

  /// إعادة تعيين كلمة المرور
  Future<Either<Failure, void>> resetPassword({
    required String token,
    required String newPassword,
  });

  /// التحقق من البريد الإلكتروني
  Future<Either<Failure, void>> verifyEmail(String token);

  /// الحصول على المستخدم الحالي
  Future<Either<Failure, UserEntity>> getCurrentUser();

  /// التحقق من حالة تسجيل الدخول
  Future<bool> isLoggedIn();
}
