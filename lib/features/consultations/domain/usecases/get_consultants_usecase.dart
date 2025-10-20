import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/consultant_entity.dart';
import '../repositories/consultation_repository.dart';

/// حالة استخدام: الحصول على قائمة الاستشاريين
class GetConsultantsUseCase {
  final ConsultationRepository repository;

  GetConsultantsUseCase(this.repository);

  /// تنفيذ حالة الاستخدام
  Future<Either<Failure, List<ConsultantEntity>>> call() async {
    return await repository.getConsultants();
  }
}
