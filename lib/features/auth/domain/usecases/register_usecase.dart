import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/auth_response_entity.dart';
import '../repositories/auth_repository.dart';

/// حالة استخدام التسجيل (Register Use Case)
class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  /// تنفيذ عملية التسجيل
  Future<Either<Failure, AuthResponseEntity>> call({
    required String email,
    required String password,
    required String name,
    required String role,
    String? phone,
  }) async {
    return await repository.register(
      email: email,
      password: password,
      name: name,
      role: role,
      phone: phone,
    );
  }
}
