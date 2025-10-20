import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/job_entity.dart';

/// واجهة مستودع الوظائف (Job Repository Interface)
/// تحدد العمليات المتاحة للوظائف
abstract class JobRepository {
  /// الحصول على قائمة الوظائف
  Future<Either<Failure, List<JobEntity>>> getJobs({
    int page = 1,
    int limit = 20,
    String? search,
    String? location,
    String? employmentType,
  });

  /// الحصول على تفاصيل وظيفة محددة
  Future<Either<Failure, JobEntity>> getJobDetails(String id);

  /// التقديم على وظيفة
  Future<Either<Failure, void>> applyToJob({
    required String jobId,
    required String cvUrl,
    String? coverLetter,
  });

  /// حفظ وظيفة (Save for later)
  Future<Either<Failure, void>> saveJob(String jobId);

  /// إلغاء حفظ وظيفة
  Future<Either<Failure, void>> unsaveJob(String jobId);

  /// الحصول على الوظائف المحفوظة
  Future<Either<Failure, List<JobEntity>>> getSavedJobs();

  /// الحصول على الوظائف التي تم التقديم عليها
  Future<Either<Failure, List<JobEntity>>> getAppliedJobs();
}
