import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/job_entity.dart';
import '../repositories/job_repository.dart';

/// حالة استخدام الحصول على قائمة الوظائف (Get Jobs Use Case)
class GetJobsUseCase {
  final JobRepository repository;

  GetJobsUseCase(this.repository);

  /// تنفيذ عملية الحصول على الوظائف
  Future<Either<Failure, List<JobEntity>>> call({
    int page = 1,
    int limit = 20,
    String? search,
    String? location,
    String? employmentType,
  }) async {
    return await repository.getJobs(
      page: page,
      limit: limit,
      search: search,
      location: location,
      employmentType: employmentType,
    );
  }
}
