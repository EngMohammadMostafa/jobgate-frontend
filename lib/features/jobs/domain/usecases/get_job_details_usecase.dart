import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/job_entity.dart';
import '../repositories/job_repository.dart';

/// حالة استخدام الحصول على تفاصيل وظيفة (Get Job Details Use Case)
class GetJobDetailsUseCase {
  final JobRepository repository;

  GetJobDetailsUseCase(this.repository);

  /// تنفيذ عملية الحصول على تفاصيل الوظيفة
  Future<Either<Failure, JobEntity>> call(String jobId) async {
    return await repository.getJobDetails(jobId);
  }
}
