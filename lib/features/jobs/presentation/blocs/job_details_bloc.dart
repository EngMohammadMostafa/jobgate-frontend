import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/job_entity.dart';
import '../../domain/usecases/get_job_details_usecase.dart';

part 'job_details_event.dart';
part 'job_details_state.dart';

/// BLoC لتفاصيل الوظيفة (Job Details BLoC)
class JobDetailsBloc extends Bloc<JobDetailsEvent, JobDetailsState> {
  final GetJobDetailsUseCase getJobDetailsUseCase;

  JobDetailsBloc({required this.getJobDetailsUseCase})
      : super(JobDetailsInitial()) {
    on<LoadJobDetailsRequested>(_onLoadJobDetailsRequested);
  }

  /// معالجة طلب تحميل تفاصيل الوظيفة
  Future<void> _onLoadJobDetailsRequested(
    LoadJobDetailsRequested event,
    Emitter<JobDetailsState> emit,
  ) async {
    emit(JobDetailsLoading());

    final result = await getJobDetailsUseCase(event.jobId);

    result.fold(
      (failure) => emit(JobDetailsError(failure.message)),
      (job) => emit(JobDetailsLoaded(job)),
    );
  }
}
