import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<Either<Failure, ProfileEntity>> call({
    required String name,
    String? phone,
    String? avatar,
  }) async {
    return await repository.updateProfile(
      name: name,
      phone: phone,
      avatar: avatar,
    );
  }
}
