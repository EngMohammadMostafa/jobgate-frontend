import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/job_repository.dart';

/// حالة استخدام التقديم على وظيفة (Apply Job Use Case)
class ApplyJobUseCase {
  final JobRepository repository;

  ApplyJobUseCase(this.repository);

  /// تنفيذ عملية التقديم على الوظيفة
  Future<Either<Failure, void>> call({
    required String jobId,
    required String cvUrl,
    String? coverLetter,
  }) async {
    return await repository.applyToJob(
      jobId: jobId,
      cvUrl: cvUrl,
      coverLetter: coverLetter,
    );
  }
}
