import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/consultant_entity.dart';
import '../repositories/consultation_repository.dart';

/// حالة استخدام: الحصول على تفاصيل استشاري محدد
class GetConsultantDetailsUseCase {
  final ConsultationRepository repository;

  GetConsultantDetailsUseCase(this.repository);

  /// تنفيذ حالة الاستخدام
  /// 
  /// [id] معرف الاستشاري
  Future<Either<Failure, ConsultantEntity>> call(String id) async {
    return await repository.getConsultantDetails(id);
  }
}
