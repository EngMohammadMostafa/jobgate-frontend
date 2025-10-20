import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

/// حالة استخدام تسجيل الخروج (Logout Use Case)
class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  /// تنفيذ عملية تسجيل الخروج
  Future<Either<Failure, void>> call() async {
    return await repository.logout();
  }
}
