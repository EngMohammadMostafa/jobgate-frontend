import 'package:equatable/equatable.dart';
import '../../domain/entities/course_entity.dart';

/// حالات تفاصيل الكورس
abstract class CourseDetailsState extends Equatable {
  const CourseDetailsState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class CourseDetailsInitial extends CourseDetailsState {
  const CourseDetailsInitial();
}

/// حالة التحميل
class CourseDetailsLoading extends CourseDetailsState {
  const CourseDetailsLoading();
}

/// حالة النجاح - تم تحميل التفاصيل
class CourseDetailsLoaded extends CourseDetailsState {
  final CourseEntity course;

  const CourseDetailsLoaded(this.course);

  @override
  List<Object?> get props => [course];
}

/// حالة التسجيل في الكورس
class CourseEnrolling extends CourseDetailsState {
  final CourseEntity course;

  const CourseEnrolling(this.course);

  @override
  List<Object?> get props => [course];
}

/// حالة نجاح التسجيل
class CourseEnrolled extends CourseDetailsState {
  final CourseEntity course;

  const CourseEnrolled(this.course);

  @override
  List<Object?> get props => [course];
}

/// حالة الخطأ
class CourseDetailsError extends CourseDetailsState {
  final String message;

  const CourseDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
