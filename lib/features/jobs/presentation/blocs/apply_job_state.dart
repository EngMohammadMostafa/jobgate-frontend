part of 'apply_job_bloc.dart';

/// حالات التقديم على الوظيفة (Apply Job States)
abstract class ApplyJobState extends Equatable {
  const ApplyJobState();

  @override
  List<Object?> get props => [];
}

/// الحالة الأولية
class ApplyJobInitial extends ApplyJobState {}

/// حالة التحميل
class ApplyJobLoading extends ApplyJobState {}

/// حالة النجاح
class ApplyJobSuccess extends ApplyJobState {}

/// حالة الخطأ
class ApplyJobError extends ApplyJobState {
  final String message;

  const ApplyJobError(this.message);

  @override
  List<Object?> get props => [message];
}
