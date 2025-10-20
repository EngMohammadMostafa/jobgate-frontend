import 'package:equatable/equatable.dart';

/// أحداث تفاصيل الكورس
abstract class CourseDetailsEvent extends Equatable {
  const CourseDetailsEvent();

  @override
  List<Object?> get props => [];
}

/// حدث: تحميل تفاصيل الكورس
class LoadCourseDetailsRequested extends CourseDetailsEvent {
  final String courseId;

  const LoadCourseDetailsRequested(this.courseId);

  @override
  List<Object?> get props => [courseId];
}

/// حدث: التسجيل في الكورس
class EnrollInCourseRequested extends CourseDetailsEvent {
  final String courseId;

  const EnrollInCourseRequested(this.courseId);

  @override
  List<Object?> get props => [courseId];
}
