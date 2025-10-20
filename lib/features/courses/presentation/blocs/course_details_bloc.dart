import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobgatev1/features/courses/domain/entities/course_entity.dart';
import '../../domain/usecases/enroll_course_usecase.dart';
import '../../domain/usecases/get_course_details_usecase.dart';
import 'course_details_event.dart';
import 'course_details_state.dart';

/// BLoC لإدارة حالة تفاصيل الكورس
class CourseDetailsBloc extends Bloc<CourseDetailsEvent, CourseDetailsState> {
  final GetCourseDetailsUseCase getCourseDetailsUseCase;
  final EnrollCourseUseCase enrollCourseUseCase;

  CourseDetailsBloc({
    required this.getCourseDetailsUseCase,
    required this.enrollCourseUseCase,
  }) : super(const CourseDetailsInitial()) {
    on<LoadCourseDetailsRequested>(_onLoadCourseDetailsRequested);
    on<EnrollInCourseRequested>(_onEnrollInCourseRequested);
  }

  /// معالج حدث: تحميل تفاصيل الكورس
  Future<void> _onLoadCourseDetailsRequested(
    LoadCourseDetailsRequested event,
    Emitter<CourseDetailsState> emit,
  ) async {
    emit(const CourseDetailsLoading());

    final result = await getCourseDetailsUseCase(event.courseId);

    result.fold(
      (failure) => emit(CourseDetailsError(failure.message)),
      (course) => emit(CourseDetailsLoaded(course)),
    );
  }

  /// معالج حدث: التسجيل في الكورس
  Future<void> _onEnrollInCourseRequested(
    EnrollInCourseRequested event,
    Emitter<CourseDetailsState> emit,
  ) async {
    // الحصول على الكورس الحالي من الحالة
    if (state is CourseDetailsLoaded) {
      final currentCourse = (state as CourseDetailsLoaded).course;
      emit(CourseEnrolling(currentCourse));

      final result = await enrollCourseUseCase(event.courseId);

      result.fold(
        (failure) => emit(CourseDetailsError(failure.message)),
        (_) {
          // تحديث حالة الكورس بعد التسجيل
          final updatedCourse = CourseEntity(
            id: currentCourse.id,
            title: currentCourse.title,
            description: currentCourse.description,
            level: currentCourse.level,
            duration: currentCourse.duration,
            price: currentCourse.price,
            imageUrl: currentCourse.imageUrl,
            isEnrolled: true,
          );
          emit(CourseEnrolled(updatedCourse));
        },
      );
    }
  }
}
