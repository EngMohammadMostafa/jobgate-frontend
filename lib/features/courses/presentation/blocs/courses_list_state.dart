import 'package:equatable/equatable.dart';
import '../../domain/entities/course_entity.dart';

/// حالات قائمة الكورسات
abstract class CoursesListState extends Equatable {
  const CoursesListState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class CoursesListInitial extends CoursesListState {
  const CoursesListInitial();
}

/// حالة التحميل
class CoursesListLoading extends CoursesListState {
  const CoursesListLoading();
}

/// حالة النجاح - تم تحميل الكورسات
class CoursesListLoaded extends CoursesListState {
  final List<CourseEntity> courses;

  const CoursesListLoaded(this.courses);

  @override
  List<Object?> get props => [courses];
}

/// حالة الخطأ
class CoursesListError extends CoursesListState {
  final String message;

  const CoursesListError(this.message);

  @override
  List<Object?> get props => [message];
}
