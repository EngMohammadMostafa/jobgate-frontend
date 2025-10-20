import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/usecases/apply_job_usecase.dart';

part 'apply_job_event.dart';
part 'apply_job_state.dart';

/// BLoC للتقديم على الوظيفة (Apply Job BLoC)
class ApplyJobBloc extends Bloc<ApplyJobEvent, ApplyJobState> {
  final ApplyJobUseCase applyJobUseCase;

  ApplyJobBloc({required this.applyJobUseCase}) : super(ApplyJobInitial()) {
    on<SubmitApplicationRequested>(_onSubmitApplicationRequested);
    on<ResetApplyJobState>(_onResetApplyJobState);
  }

  /// معالجة طلب تقديم الطلب
  Future<void> _onSubmitApplicationRequested(
    SubmitApplicationRequested event,
    Emitter<ApplyJobState> emit,
  ) async {
    emit(ApplyJobLoading());

    final result = await applyJobUseCase(
      jobId: event.jobId,
      cvUrl: event.cvUrl,
      coverLetter: event.coverLetter,
    );

    result.fold(
      (failure) => emit(ApplyJobError(failure.message)),
      (_) => emit(ApplyJobSuccess()),
    );
  }

  /// إعادة تعيين الحالة
  void _onResetApplyJobState(
    ResetApplyJobState event,
    Emitter<ApplyJobState> emit,
  ) {
    emit(ApplyJobInitial());
  }
}
