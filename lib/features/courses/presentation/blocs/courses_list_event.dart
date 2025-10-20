import 'package:equatable/equatable.dart';

/// أحداث قائمة الكورسات
abstract class CoursesListEvent extends Equatable {
  const CoursesListEvent();

  @override
  List<Object?> get props => [];
}

/// حدث: تحميل قائمة الكورسات
class LoadCoursesRequested extends CoursesListEvent {
  const LoadCoursesRequested();
}

/// حدث: تحديث قائمة الكورسات (Pull to Refresh)
class RefreshCoursesRequested extends CoursesListEvent {
  const RefreshCoursesRequested();
}
