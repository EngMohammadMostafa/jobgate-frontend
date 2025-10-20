import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/course_repository.dart';

/// حالة استخدام: التسجيل في كورس
class EnrollCourseUseCase {
  final CourseRepository repository;

  EnrollCourseUseCase(this.repository);

  /// تنفيذ حالة الاستخدام
  /// 
  /// [id] معرف الكورس المراد التسجيل فيه
  Future<Either<Failure, void>> call(String id) async {
    return await repository.enrollInCourse(id);
  }
}
