import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_courses_usecase.dart';
import 'courses_list_event.dart';
import 'courses_list_state.dart';

/// BLoC لإدارة حالة قائمة الكورسات
class CoursesListBloc extends Bloc<CoursesListEvent, CoursesListState> {
  final GetCoursesUseCase getCoursesUseCase;

  CoursesListBloc({required this.getCoursesUseCase})
      : super(const CoursesListInitial()) {
    on<LoadCoursesRequested>(_onLoadCoursesRequested);
    on<RefreshCoursesRequested>(_onRefreshCoursesRequested);
  }

  /// معالج حدث: تحميل الكورسات
  Future<void> _onLoadCoursesRequested(
    LoadCoursesRequested event,
    Emitter<CoursesListState> emit,
  ) async {
    emit(const CoursesListLoading());

    final result = await getCoursesUseCase();

    result.fold(
      (failure) => emit(CoursesListError(failure.message)),
      (courses) => emit(CoursesListLoaded(courses)),
    );
  }

  /// معالج حدث: تحديث الكورسات
  Future<void> _onRefreshCoursesRequested(
    RefreshCoursesRequested event,
    Emitter<CoursesListState> emit,
  ) async {
    // لا نعرض Loading عند التحديث
    final result = await getCoursesUseCase();

    result.fold(
      (failure) => emit(CoursesListError(failure.message)),
      (courses) => emit(CoursesListLoaded(courses)),
    );
  }
}
