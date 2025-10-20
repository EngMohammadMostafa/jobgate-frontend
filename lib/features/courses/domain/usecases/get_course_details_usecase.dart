import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/course_entity.dart';
import '../repositories/course_repository.dart';

/// حالة استخدام: الحصول على تفاصيل كورس محدد
class GetCourseDetailsUseCase {
  final CourseRepository repository;

  GetCourseDetailsUseCase(this.repository);

  /// تنفيذ حالة الاستخدام
  /// 
  /// [id] معرف الكورس
  Future<Either<Failure, CourseEntity>> call(String id) async {
    return await repository.getCourseDetails(id);
  }
}
