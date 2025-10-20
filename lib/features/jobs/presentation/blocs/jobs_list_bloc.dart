import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/job_entity.dart';
import '../../domain/usecases/get_jobs_usecase.dart';

part 'jobs_list_event.dart';
part 'jobs_list_state.dart';

/// BLoC لقائمة الوظائف (Jobs List BLoC)
class JobsListBloc extends Bloc<JobsListEvent, JobsListState> {
  final GetJobsUseCase getJobsUseCase;

  JobsListBloc({required this.getJobsUseCase}) : super(JobsListInitial()) {
    on<LoadJobsRequested>(_onLoadJobsRequested);
    on<RefreshJobsRequested>(_onRefreshJobsRequested);
    on<FilterJobsRequested>(_onFilterJobsRequested);
    on<SearchJobsRequested>(_onSearchJobsRequested);
  }

  /// معالجة طلب تحميل الوظائف
  Future<void> _onLoadJobsRequested(
    LoadJobsRequested event,
    Emitter<JobsListState> emit,
  ) async {
    emit(JobsListLoading());

    final result = await getJobsUseCase(
      page: event.page,
      limit: event.limit,
    );

    result.fold(
      (failure) => emit(JobsListError(failure.message)),
      (jobs) => emit(JobsListLoaded(jobs)),
    );
  }

  /// معالجة طلب تحديث الوظائف
  Future<void> _onRefreshJobsRequested(
    RefreshJobsRequested event,
    Emitter<JobsListState> emit,
  ) async {
    // لا نعرض loading عند التحديث
    final result = await getJobsUseCase(page: 1, limit: 20);

    result.fold(
      (failure) => emit(JobsListError(failure.message)),
      (jobs) => emit(JobsListLoaded(jobs)),
    );
  }

  /// معالجة طلب فلترة الوظائف
  Future<void> _onFilterJobsRequested(
    FilterJobsRequested event,
    Emitter<JobsListState> emit,
  ) async {
    emit(JobsListLoading());

    final result = await getJobsUseCase(
      location: event.location,
      employmentType: event.employmentType,
    );

    result.fold(
      (failure) => emit(JobsListError(failure.message)),
      (jobs) => emit(JobsListLoaded(jobs)),
    );
  }

  /// معالجة طلب البحث في الوظائف
  Future<void> _onSearchJobsRequested(
    SearchJobsRequested event,
    Emitter<JobsListState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(const LoadJobsRequested());
      return;
    }

    emit(JobsListLoading());

    final result = await getJobsUseCase(search: event.query);

    result.fold(
      (failure) => emit(JobsListError(failure.message)),
      (jobs) => emit(JobsListLoaded(jobs)),
    );
  }
}
