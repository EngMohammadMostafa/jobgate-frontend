import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/course_entity.dart';

/// واجهة مستودع الكورسات - Domain Layer
abstract class CourseRepository {
  /// الحصول على قائمة الكورسات
  Future<Either<Failure, List<CourseEntity>>> getCourses();

  /// الحصول على تفاصيل كورس محدد
  Future<Either<Failure, CourseEntity>> getCourseDetails(String id);

  /// التسجيل في كورس
  Future<Either<Failure, void>> enrollInCourse(String id);
}
